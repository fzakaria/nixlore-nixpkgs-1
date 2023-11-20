From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] nimPackages.buildNimPackage: move to top-level
Date: Mon, 20 Nov 2023 10:30:11 +0000
Message-ID: <268685.patch.9c658ec323fe@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/9c658ec323fe92ca1e7af2568902ddaea388c73e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/nim/build-nim-package.nix       | 51 +++++++++++++++++++
 .../build-nim-package/default.nix             | 45 ----------------
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/nim-packages.nix               |  8 +--
 4 files changed, 57 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/compilers/nim/build-nim-package.nix
 delete mode 100644 pkgs/development/nim-packages/build-nim-package/default.nix

diff --git a/pkgs/development/compilers/nim/build-nim-package.nix b/pkgs/development/compilers/nim/build-nim-package.nix
new file mode 100644
index 000000000000..d11eb7cd8e30
--- /dev/null
+++ b/pkgs/development/compilers/nim/build-nim-package.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, nim1, nim2, nim_builder, defaultNimVersion ? 2 }:
+pkgArgs:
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
+  inputsOverride = { depsBuildBuild ? [ ], nativeBuildInputs ? [ ]
+    , requiredNimVersion ? defaultNimVersion, ... }:
+    (if requiredNimVersion == 1 then {
+      nativeBuildInputs = [ nim1 ] ++ nativeBuildInputs;
+    } else if requiredNimVersion == 2 then {
+      nativeBuildInputs = [ nim2 ] ++ nativeBuildInputs;
+    } else
+      throw "requiredNimVersion ${toString requiredNimVersion} is not valid")
+    // {
+      depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
+    };
+
+  composition = finalAttrs:
+    let
+      asFunc = x: if builtins.isFunction x then x else (_: x);
+      prev = baseAttrs // (asFunc ((asFunc pkgArgs) finalAttrs)) baseAttrs;
+    in prev // inputsOverride prev;
+
+in stdenv.mkDerivation composition
diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
deleted file mode 100644
index 6e20b78899f6..000000000000
--- a/pkgs/development/nim-packages/build-nim-package/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, nim, nim_builder }:
-pkgArgs:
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
-    meta = { inherit (nim.meta) maintainers platforms; };
-  };
-
-  inputsOverride =
-    { depsBuildBuild ? [ ], nativeBuildInputs ? [ ], ... }: {
-      depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
-      nativeBuildInputs = [ nim ] ++ nativeBuildInputs;
-    };
-
-  composition = finalAttrs:
-    let
-      asFunc = x: if builtins.isFunction x then x else (_: x);
-      prev = baseAttrs // (asFunc ((asFunc pkgArgs) finalAttrs)) baseAttrs;
-    in prev // inputsOverride prev;
-
-in stdenv.mkDerivation composition
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac4931057755..31b4ab183559 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16810,6 +16810,7 @@ with pkgs;
   nim = nim1;
   nimPackages = recurseIntoAttrs nim1.pkgs;
   nim2Packages = recurseIntoAttrs nim2.pkgs;
+  buildNimPackage = callPackage ../development/compilers/nim/build-nim-package.nix { };
 
   nrpl = callPackage ../development/tools/nrpl { };
 
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 7fc4a5f9ff87..ea3091237c13 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -1,11 +1,13 @@
-{ lib, pkgs, stdenv, newScope, nim, fetchFromGitHub }:
+{ lib, pkgs, stdenv, newScope, nim, buildNimPackage }:
 
 lib.makeScope newScope (self:
   let callPackage = self.callPackage;
   in {
     inherit nim;
-    buildNimPackage =
-      callPackage ../development/nim-packages/build-nim-package { };
+    buildNimPackage = buildNimPackage.override {
+      defaultNimVersion =
+        if lib.versionAtLeast nim.version "2.0.0" then 2 else 1;
+    };
 
     asciigraph = callPackage ../development/nim-packages/asciigraph { };
 
