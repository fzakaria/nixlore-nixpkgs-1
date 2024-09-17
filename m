From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] release-unfree: init
Date: Tue, 17 Sep 2024 12:35:01 +0000
Message-ID: <342529.patch.86249579ef3e@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529/commits/86249579ef3e464f12bea8edc544901492743699
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the NixOS project's current policies, there is a whole set of
nixpkgs packages whose code is currently untested by the main
hydra.nixos.org.

At <https://github.com/nix-community/infra/pull/1406> we started testing
those packages, so we can get feedback on what breaks.

The motivation to adding this file to nixpkgs instead of maintaining
<https://github.com/numtide/nixpkgs-unfree> is that it makes it easier
to keep it in sync with the rest of the nixpkgs code base.
---
 pkgs/top-level/release-unfree.nix | 106 ++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/top-level/release-unfree.nix

diff --git a/pkgs/top-level/release-unfree.nix b/pkgs/top-level/release-unfree.nix
new file mode 100644
index 000000000000..5a8d70e5b192
--- /dev/null
+++ b/pkgs/top-level/release-unfree.nix
@@ -0,0 +1,106 @@
+/*
+    NixOS unstable packages
+
+    This release file is currently not tested on hydra.nixos.org
+    because it requires unfree software, but it is tested by
+    <https://hydra.nix-community.org/jobset/nixpkgs/unfree>.
+
+    Cf. https://github.com/nix-community/infra/pull/1406
+
+    Test for example like this:
+
+        $ hydra-eval-jobs pkgs/top-level/release-unfree.nix -I .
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
+        attrPath = "${prefix}.${name}";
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
+  isUnfree = pkg: lib.lists.any (l: !(l.free or true)) (lib.lists.toList (pkg.meta.license or [ ]));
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
+    && (isSource pkg)
+    && (canSubstituteSrc pkg)
+    && (
+      if full then
+        true
+      else
+        # By default we also filter for these things
+        (isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath)
+    );
+
+  packages = packagesWith "" cond pkgs;
+
+  jobs = mapTestOn packages;
+in
+jobs
