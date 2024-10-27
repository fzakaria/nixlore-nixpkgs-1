From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] buildNimPackage: move into /pkgs/build-support, tidy OWNERS
Date: Sun, 27 Oct 2024 21:28:10 +0000
Message-ID: <351756.patch.173147e2de55@nixpkgs.nixlore.dev>
In-Reply-To: <351756@nixpkgs.nixlore.dev>
References: <351756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351756/commits/173147e2de5593c8c0e880628ffc1d29c01bd4d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml                           |   6 +-
 ci/OWNERS                                     |   4 +-
 pkgs/build-support/build-nim-package.nix      | 136 ++++++++++++++++++
 .../compilers/nim/build-nim-package.nix       | 136 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 143 insertions(+), 141 deletions(-)
 create mode 100644 pkgs/build-support/build-nim-package.nix
 delete mode 100644 pkgs/development/compilers/nim/build-nim-package.nix

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 1d70faf6423b..2a22d38cff16 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -217,9 +217,9 @@
     - changed-files:
       - any-glob-to-any-file:
         - doc/languages-frameworks/nim.section.md
-        - pkgs/development/compilers/nim/*
-        - pkgs/development/nim-packages/**/*
-        - pkgs/top-level/nim-packages.nix
+        - pkgs/build-support/build-nim-package.nix
+        - pkgs/by-name/ni/nim*
+        - pkgs/top-level/nim-overrides.nix
 
 "6.topic: nodejs":
   - any:
diff --git a/ci/OWNERS b/ci/OWNERS
index e906b3281f30..cf2e1a86d36f 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -339,7 +339,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/by-name/ne/nemo-*        @mkg20001
 
 # nim
-/pkgs/development/compilers/nim   @ehmry
+/doc/languages-frameworks/nim.section.md  @ehmry
+/pkgs/build-support/build-nim-package.nix @ehmry
+/pkgs/top-level/nim-overrides.nix         @ehmry
 
 # terraform providers
 /pkgs/applications/networking/cluster/terraform-providers @zowoq
diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
new file mode 100644
index 000000000000..2bff3bf8cc85
--- /dev/null
+++ b/pkgs/build-support/build-nim-package.nix
@@ -0,0 +1,136 @@
+{ lib
+, buildPackages
+, callPackage
+, stdenv
+, nim1
+, nim2
+, nim_builder
+, defaultNimVersion ? 2
+, nimOverrides
+, buildNimPackage
+}:
+
+let
+  baseAttrs = {
+    strictDeps = true;
+    enableParallelBuilding = true;
+    doCheck = true;
+    configurePhase = ''
+      runHook preConfigure
+      export NIX_NIM_BUILD_INPUTS=''${pkgsHostTarget[@]} $NIX_NIM_BUILD_INPUTS
+      nim_builder --phase:configure
+      runHook postConfigure
+    '';
+    buildPhase = ''
+      runHook preBuild
+      nim_builder --phase:build
+      runHook postBuild
+    '';
+    checkPhase = ''
+      runHook preCheck
+      nim_builder --phase:check
+      runHook postCheck
+    '';
+    installPhase = ''
+      runHook preInstall
+      nim_builder --phase:install
+      runHook postInstall
+    '';
+    meta = { inherit (nim2.meta) maintainers platforms; };
+  };
+
+  fodFromLockEntry =
+    let
+      methods = {
+        fetchzip = { url, sha256, ... }:
+          buildPackages.fetchzip {
+            name = "source";
+            inherit url sha256;
+          };
+        git = { fetchSubmodules, leaveDotGit, rev, sha256, url, ... }:
+          buildPackages.fetchgit {
+            inherit fetchSubmodules leaveDotGit rev sha256 url;
+          };
+      };
+    in
+    attrs@{ method, ... }:
+    let fod = methods.${method} attrs;
+    in ''--path:"${fod.outPath}/${attrs.srcDir}"'';
+
+  asFunc = x: if builtins.isFunction x then x else (_: x);
+
+in
+buildNimPackageArgs:
+let
+  composition = finalAttrs:
+    let
+      postPkg = baseAttrs
+        // (asFunc ((asFunc buildNimPackageArgs) finalAttrs)) baseAttrs;
+
+      lockAttrs =
+        lib.attrsets.optionalAttrs (builtins.hasAttr "lockFile" postPkg)
+          (builtins.fromJSON (builtins.readFile postPkg.lockFile));
+
+      lockDepends = lockAttrs.depends or [ ];
+
+      lockFileNimFlags = map fodFromLockEntry lockDepends;
+
+      postNimOverrides = builtins.foldl' (
+        prevAttrs:
+        { packages, ... }@lockAttrs:
+        builtins.foldl' (
+          prevAttrs: name:
+          if (builtins.hasAttr name nimOverrides) then
+            (prevAttrs // (nimOverrides.${name} lockAttrs prevAttrs))
+          else
+            prevAttrs
+        ) prevAttrs packages
+      ) postPkg lockDepends;
+
+      finalOverride =
+        { depsBuildBuild ? [ ]
+        , nativeBuildInputs ? [ ]
+        , nimFlags ? [ ]
+        , requiredNimVersion ? defaultNimVersion
+        , passthru ? { }
+        , ...
+        }:
+        (if requiredNimVersion == 1 then {
+          depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
+          nativeBuildInputs = [ nim1 ] ++ nativeBuildInputs;
+        } else if requiredNimVersion == 2 then {
+          depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
+          nativeBuildInputs = [ nim2 ] ++ nativeBuildInputs;
+        } else
+          throw
+            "requiredNimVersion ${toString requiredNimVersion} is not valid") // {
+          nimFlags = lockFileNimFlags ++ nimFlags;
+          passthru = passthru // {
+            # allow overriding the result of buildNimPackageArgs before this composition is applied
+            # this allows overriding the lockFile for packages built using buildNimPackage
+            # this is adapted from mkDerivationExtensible in stdenv.mkDerivation
+            overrideNimAttrs = f0:
+              let
+                f = self: super:
+                  let x = f0 super;
+                  in
+                    if builtins.isFunction x
+                    then f0 self super
+                    else x;
+              in
+              buildNimPackage
+                (self:
+                  let super = (asFunc ((asFunc buildNimPackageArgs) self)) baseAttrs;
+                  in
+                    super // (if builtins.isFunction f0 || f0?__functor then f self super else f0));
+          };
+        };
+
+      attrs = postNimOverrides // finalOverride postNimOverrides;
+    in
+    lib.trivial.warnIf (builtins.hasAttr "nimBinOnly" attrs)
+      "the nimBinOnly attribute is deprecated for buildNimPackage"
+      attrs;
+
+in
+stdenv.mkDerivation composition
diff --git a/pkgs/development/compilers/nim/build-nim-package.nix b/pkgs/development/compilers/nim/build-nim-package.nix
deleted file mode 100644
index 2bff3bf8cc85..000000000000
--- a/pkgs/development/compilers/nim/build-nim-package.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{ lib
-, buildPackages
-, callPackage
-, stdenv
-, nim1
-, nim2
-, nim_builder
-, defaultNimVersion ? 2
-, nimOverrides
-, buildNimPackage
-}:
-
-let
-  baseAttrs = {
-    strictDeps = true;
-    enableParallelBuilding = true;
-    doCheck = true;
-    configurePhase = ''
-      runHook preConfigure
-      export NIX_NIM_BUILD_INPUTS=''${pkgsHostTarget[@]} $NIX_NIM_BUILD_INPUTS
-      nim_builder --phase:configure
-      runHook postConfigure
-    '';
-    buildPhase = ''
-      runHook preBuild
-      nim_builder --phase:build
-      runHook postBuild
-    '';
-    checkPhase = ''
-      runHook preCheck
-      nim_builder --phase:check
-      runHook postCheck
-    '';
-    installPhase = ''
-      runHook preInstall
-      nim_builder --phase:install
-      runHook postInstall
-    '';
-    meta = { inherit (nim2.meta) maintainers platforms; };
-  };
-
-  fodFromLockEntry =
-    let
-      methods = {
-        fetchzip = { url, sha256, ... }:
-          buildPackages.fetchzip {
-            name = "source";
-            inherit url sha256;
-          };
-        git = { fetchSubmodules, leaveDotGit, rev, sha256, url, ... }:
-          buildPackages.fetchgit {
-            inherit fetchSubmodules leaveDotGit rev sha256 url;
-          };
-      };
-    in
-    attrs@{ method, ... }:
-    let fod = methods.${method} attrs;
-    in ''--path:"${fod.outPath}/${attrs.srcDir}"'';
-
-  asFunc = x: if builtins.isFunction x then x else (_: x);
-
-in
-buildNimPackageArgs:
-let
-  composition = finalAttrs:
-    let
-      postPkg = baseAttrs
-        // (asFunc ((asFunc buildNimPackageArgs) finalAttrs)) baseAttrs;
-
-      lockAttrs =
-        lib.attrsets.optionalAttrs (builtins.hasAttr "lockFile" postPkg)
-          (builtins.fromJSON (builtins.readFile postPkg.lockFile));
-
-      lockDepends = lockAttrs.depends or [ ];
-
-      lockFileNimFlags = map fodFromLockEntry lockDepends;
-
-      postNimOverrides = builtins.foldl' (
-        prevAttrs:
-        { packages, ... }@lockAttrs:
-        builtins.foldl' (
-          prevAttrs: name:
-          if (builtins.hasAttr name nimOverrides) then
-            (prevAttrs // (nimOverrides.${name} lockAttrs prevAttrs))
-          else
-            prevAttrs
-        ) prevAttrs packages
-      ) postPkg lockDepends;
-
-      finalOverride =
-        { depsBuildBuild ? [ ]
-        , nativeBuildInputs ? [ ]
-        , nimFlags ? [ ]
-        , requiredNimVersion ? defaultNimVersion
-        , passthru ? { }
-        , ...
-        }:
-        (if requiredNimVersion == 1 then {
-          depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
-          nativeBuildInputs = [ nim1 ] ++ nativeBuildInputs;
-        } else if requiredNimVersion == 2 then {
-          depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
-          nativeBuildInputs = [ nim2 ] ++ nativeBuildInputs;
-        } else
-          throw
-            "requiredNimVersion ${toString requiredNimVersion} is not valid") // {
-          nimFlags = lockFileNimFlags ++ nimFlags;
-          passthru = passthru // {
-            # allow overriding the result of buildNimPackageArgs before this composition is applied
-            # this allows overriding the lockFile for packages built using buildNimPackage
-            # this is adapted from mkDerivationExtensible in stdenv.mkDerivation
-            overrideNimAttrs = f0:
-              let
-                f = self: super:
-                  let x = f0 super;
-                  in
-                    if builtins.isFunction x
-                    then f0 self super
-                    else x;
-              in
-              buildNimPackage
-                (self:
-                  let super = (asFunc ((asFunc buildNimPackageArgs) self)) baseAttrs;
-                  in
-                    super // (if builtins.isFunction f0 || f0?__functor then f self super else f0));
-          };
-        };
-
-      attrs = postNimOverrides // finalOverride postNimOverrides;
-    in
-    lib.trivial.warnIf (builtins.hasAttr "nimBinOnly" attrs)
-      "the nimBinOnly attribute is deprecated for buildNimPackage"
-      attrs;
-
-in
-stdenv.mkDerivation composition
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5cb8f04ca07..60d62fe8ccf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15334,7 +15334,7 @@ with pkgs;
   nim-unwrapped-1 = nim-unwrapped-1_0;
   nim-unwrapped-2 = nim-unwrapped-2_2;
 
-  buildNimPackage = callPackage ../development/compilers/nim/build-nim-package.nix { };
+  buildNimPackage = callPackage ../build-support/build-nim-package.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
 
   neko = callPackage ../development/compilers/neko { };
