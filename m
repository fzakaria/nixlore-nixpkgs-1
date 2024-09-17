From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! release-unfree: init
Date: Tue, 17 Sep 2024 12:35:05 +0000
Message-ID: <342529.patch.457b45a64bf9@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529/commits/457b45a64bf9b91e52ddcdfc4ccba458452e5475
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../release-unfree-redistributable.nix        | 121 ++++++++++++++++++
 pkgs/top-level/release-unfree.nix             | 116 -----------------
 2 files changed, 121 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/top-level/release-unfree-redistributable.nix
 delete mode 100644 pkgs/top-level/release-unfree.nix

diff --git a/pkgs/top-level/release-unfree-redistributable.nix b/pkgs/top-level/release-unfree-redistributable.nix
new file mode 100644
index 000000000000..b57cd88fe6ad
--- /dev/null
+++ b/pkgs/top-level/release-unfree-redistributable.nix
@@ -0,0 +1,121 @@
+/*
+  Nixpkgs unfree+redistributable packages.
+
+  NOTE: This file is used by the sister nix-community project.
+
+  The official Hydra instance only builds and provides binary caches for free
+  packages (as in OSI-approved).
+
+  Some unfree packages such as MongoDB, ZeroTier, ... take a while to be
+  built. While their license is not free, they allow redistribution of
+  build artefacts.
+
+  The sister project nix-community will build and distribute those packages
+  for a subset of the channels to <https://nix-community.cachix.org>.
+
+  See also:
+
+  * <https://hydra.nix-community.org/jobset/nixpkgs/unfree-redistributable>
+  * <https://github.com/nix-community/infra/pull/1406>
+
+  Test for example like this:
+
+    $ hydra-eval-jobs pkgs/top-level/release-unfree-redistributable.nix -I .
+*/
+
+{
+  # The platforms for which we build Nixpkgs.
+  supportedSystems ? [
+    "x86_64-linux"
+    "aarch64-linux"
+  ],
+  # Attributes passed to nixpkgs.
+  nixpkgsArgs ? {
+    config = {
+      allowAliases = false;
+      allowUnfree = true;
+      cudaSupport = true;
+      inHydra = true;
+    };
+  },
+  # We only build the full package set on infrequently releasing channels.
+  full ? false,
+}:
+
+let
+  release-lib = import ./release-lib.nix {
+    inherit supportedSystems nixpkgsArgs;
+  };
+
+  inherit (release-lib)
+    lib
+    mapTestOn
+    pkgs
+    ;
+
+  # similar to release-lib.packagePlatforms, but also includes some condition for which package to pick
+  packagesWith =
+    prefix: cond:
+    lib.mapAttrs (
+      name: value:
+      let
+        attrPath = if prefix == "" then name else "${prefix}.${name}";
+        res = builtins.tryEval (
+          if lib.isDerivation value then
+            lib.optionals (cond attrPath value) (
+              # logic copied from release-lib packagePlatforms
+              value.meta.hydraPlatforms
+                or (lib.subtractLists (value.meta.badPlatforms or [ ]) (value.meta.platforms or [ "x86_64-linux" ]))
+            )
+          else if
+            value.recurseForDerivations or false
+            || value.recurseForRelease or false
+            || value.__recurseIntoDerivationForReleaseJobs or false
+          then
+            # Recurse
+            packagesWith attrPath cond value
+          else
+            [ ]
+        );
+      in
+      lib.optionals res.success res.value
+    );
+
+  # Unfree is any license not OSI-approved.
+  isUnfree = pkg: lib.lists.any (l: !(l.free or true)) (lib.lists.toList (pkg.meta.license or [ ]));
+
+  # Whenever the license allows re-distribution of the binaries
+  isRedistributable = pkg: lib.lists.any (l: l.redistributable or false) (lib.lists.toList (pkg.meta.license or [ ]));
+
+  isSource =
+    pkg: !lib.lists.any (x: !(x.isSource)) (lib.lists.toList (pkg.meta.sourceProvenance or [ ]));
+
+  isNotLinuxKernel =
+    attrPath: !(lib.hasPrefix "linuxKernel" attrPath || lib.hasPrefix "linuxPackages" attrPath);
+
+  # This is handled by release-cuda.nix
+  isNotCudaPackage = attrPath: !(lib.hasPrefix "cuda" attrPath);
+
+  canSubstituteSrc =
+    pkg:
+    # requireFile don't allow using substituters and are therefor skipped
+    pkg.src.allowSubstitutes or true;
+
+  cond =
+    attrPath: pkg:
+    (isUnfree pkg)
+    && (isRedistributable pkg)
+    && (isSource pkg)
+    && (canSubstituteSrc pkg)
+    && (
+      full
+      ||
+        # We only build these heavy packages on releases
+        ((isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath))
+    );
+
+  packages = packagesWith "" cond pkgs;
+
+  jobs = mapTestOn packages;
+in
+jobs
diff --git a/pkgs/top-level/release-unfree.nix b/pkgs/top-level/release-unfree.nix
deleted file mode 100644
index f060d9e33806..000000000000
--- a/pkgs/top-level/release-unfree.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-/*
-    Nixpkgs unfree+redistributable packages.
-
-    This release file MUST NOT be used by <https://hydra.nixos.org>. Please
-    check with your lawyers before using this file.
-
-    This file is used by the sister nix-community project. Our intent is to
-    test all the code paths of nixpkgs. To contact us, send an email to
-    <admin@nix-community.org>
-
-    See also:
-
-    * <https://hydra.nix-community.org/jobset/nixpkgs/unfree>
-    * <https://github.com/nix-community/infra/pull/1406>
-
-    Test for example like this:
-
-        $ hydra-eval-jobs pkgs/top-level/release-unfree.nix -I .
-*/
-
-{
-  # The platforms for which we build Nixpkgs.
-  supportedSystems ? [
-    "x86_64-linux"
-    "aarch64-linux"
-  ],
-  # Attributes passed to nixpkgs.
-  nixpkgsArgs ? {
-    config = {
-      allowAliases = false;
-      allowUnfree = true;
-      cudaSupport = true;
-      inHydra = true;
-    };
-  },
-  # We only build the full package set on infrequently releasing channels.
-  full ? false,
-}:
-
-let
-  release-lib = import ./release-lib.nix {
-    inherit supportedSystems nixpkgsArgs;
-  };
-
-  inherit (release-lib)
-    lib
-    mapTestOn
-    pkgs
-    ;
-
-  # similar to release-lib.packagePlatforms, but also includes some condition for which package to pick
-  packagesWith =
-    prefix: cond:
-    lib.mapAttrs (
-      name: value:
-      let
-        attrPath = if prefix == "" then name else "${prefix}.${name}";
-        res = builtins.tryEval (
-          if lib.isDerivation value then
-            lib.optionals (cond attrPath value) (
-              # logic copied from release-lib packagePlatforms
-              value.meta.hydraPlatforms
-                or (lib.subtractLists (value.meta.badPlatforms or [ ]) (value.meta.platforms or [ "x86_64-linux" ]))
-            )
-          else if
-            value.recurseForDerivations or false
-            || value.recurseForRelease or false
-            || value.__recurseIntoDerivationForReleaseJobs or false
-          then
-            # Recurse
-            packagesWith attrPath cond value
-          else
-            [ ]
-        );
-      in
-      lib.optionals res.success res.value
-    );
-
-  # Unfree is any license not OSI-approved.
-  isUnfree = pkg: lib.lists.any (l: !(l.free or true)) (lib.lists.toList (pkg.meta.license or [ ]));
-
-  # Whenever the license allows re-distribution of the binaries
-  isRedistributable = pkg: lib.lists.any (l: l.redistributable or false) (lib.lists.toList (pkg.meta.license or [ ]));
-
-  isSource =
-    pkg: !lib.lists.any (x: !(x.isSource)) (lib.lists.toList (pkg.meta.sourceProvenance or [ ]));
-
-  isNotLinuxKernel =
-    attrPath: !(lib.hasPrefix "linuxKernel" attrPath || lib.hasPrefix "linuxPackages" attrPath);
-
-  # This is handled by release-cuda.nix
-  isNotCudaPackage = attrPath: !(lib.hasPrefix "cuda" attrPath);
-
-  canSubstituteSrc =
-    pkg:
-    # requireFile don't allow using substituters and are therefor skipped
-    pkg.src.allowSubstitutes or true;
-
-  cond =
-    attrPath: pkg:
-    (isUnfree pkg)
-    && (isRedistributable pkg)
-    && (isSource pkg)
-    && (canSubstituteSrc pkg)
-    && (
-      full
-      ||
-        # We only build these heavy packages on releases
-        ((isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath))
-    );
-
-  packages = packagesWith "" cond pkgs;
-
-  jobs = mapTestOn packages;
-in
-jobs
