From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.libc: fix infinite recursion
Date: Mon, 20 Jan 2025 15:30:43 +0000
Message-ID: <375330.patch.fc0828327a46@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330/commits/fc0828327a462fcd638c58477ffd3452510ce346
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     |  4 ++++
 .../compilers/llvm/common/default.nix         | 19 ++++++++++---------
 .../compilers/llvm/common/libc/default.nix    | 14 ++++++--------
 pkgs/development/compilers/llvm/default.nix   |  1 +
 4 files changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d0e91615eb62..9119db7a04f9 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -144,6 +144,9 @@ let
     && libcxx == null
     && !targetPlatform.isDarwin
     && !(targetPlatform.useLLVM or false)
+    # Should be using LLVM libc with the LLVM libc
+    # Also, prevent infinite recursion with this:
+    && !(targetPlatform.libc == "llvm")
     && !(targetPlatform.useAndroidPrebuilt or false)
     && !(targetPlatform.isiOS or false)
     && gccForLibs != null;
@@ -650,6 +653,7 @@ stdenvNoCC.mkDerivation {
           && targetPlatform.isLinux
           && !(targetPlatform.useAndroidPrebuilt or false)
           && !(targetPlatform.useLLVM or false)
+          && !(targetPlatform.libc == "llvm")
           && gccForLibs != null
         )
         (
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 5de10bf97f0e..0bdfde222fa4 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -14,7 +14,7 @@
   overrideCC,
   wrapCCWith,
   wrapBintoolsWith,
-  buildPackages,
+  pkgsBuildBuild,
   buildLlvmTools, # tools, but from the previous stage, for cross
   targetLlvmLibraries, # libraries, but from the next stage, for cross
   targetLlvm,
@@ -29,6 +29,7 @@
   monorepoSrc ? null,
   version ? null,
   patchesFn ? lib.id,
+  libxml2,
   # Allows passthrough to packages via newScope. This makes it possible to
   # do `(llvmPackages.override { <someLlvmDependency> = bar; }).clang` and get
   # an llvmPackages whose packages are overridden in an internally consistent way.
@@ -114,7 +115,14 @@ let
   tools = lib.makeExtensible (
     tools:
     let
-      callPackage = newScope (tools // args // metadata);
+      callPackage = newScope (
+        tools
+        // args
+        // metadata
+        // {
+          libxml2 = if stdenv.targetPlatform.libc == "llvm" then null else libxml2;
+        }
+      );
       clangVersion = lib.versions.major metadata.release_version;
       mkExtraBuildCommands0 =
         cc:
@@ -483,13 +491,6 @@ let
           # Use clang due to "gnu::naked" not working on aarch64.
           # Issue: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=77882
           stdenv = overrideCC stdenv buildLlvmTools.clangNoLibcNoRt;
-          cmake =
-            if stdenv.targetPlatform.libc == "llvm" then buildPackages.cmakeMinimal else buildPackages.cmake;
-          python3 =
-            if stdenv.targetPlatform.libc == "llvm" then
-              buildPackages.python3Minimal
-            else
-              buildPackages.python3;
         };
 
         libc = if stdenv.targetPlatform.libc == "llvm" then libraries.libc-full else libraries.libc-overlay;
diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index d5f6b0b55e39..51df53f5bffe 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -7,11 +7,9 @@
   version,
   release_version,
   runCommand,
-  python3,
-  python3Packages,
   patches ? [ ],
-  cmake,
-  ninja,
+  pkgsBuildBuild,
+  buildPackages,
   isFullBuild ? true,
   linuxHeaders,
 }:
@@ -40,11 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/runtimes";
 
   nativeBuildInputs = [
-    cmake
-    python3
-    ninja
+    buildPackages.cmakeMinimal
+    pkgsBuildBuild.python3
   ]
-  ++ (lib.optional isFullBuild python3Packages.pyyaml);
+  ++ (lib.optional (lib.versionAtLeast release_version "15") pkgsBuildBuild.ninja)
+  ++ (lib.optional isFullBuild pkgsBuildBuild.python3.pkgs.pyyaml);
 
   buildInputs = lib.optional isFullBuild linuxHeaders;
 
diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index a508347ba23b..5a126c2693d1 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -2,6 +2,7 @@
   lib,
   callPackage,
   stdenvAdapters,
+  pkgsBuildBuild,
   buildPackages,
   targetPackages,
   stdenv,
