From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] llvm: Start fixing
Date: Thu, 12 Dec 2024 01:59:11 +0000
Message-ID: <364423.patch.7147111a219e@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/7147111a219e468ec9a841b9d5f8054b3bdfa232
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/base.nix         | 11 +++++++----
 .../rocm-modules/6/llvm/stage-1/clang-unwrapped.nix   |  3 ---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index b0ab70907709..a915a9735365 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, gcc12Stdenv
+, gcc13Stdenv
 , fetchFromGitHub
 , rocmUpdateScript
 , pkg-config
@@ -47,8 +47,8 @@
 
 let stdenv' = stdenv; in
 let stdenv =
-      if stdenv'.cc.cc.isGNU or false && lib.versionAtLeast stdenv'.cc.cc.version "13.0"
-      then gcc12Stdenv
+      if stdenv'.cc.isGNU && lib.versionOlder stdenv'.cc.cc.version "13.0"
+      then gcc13Stdenv
       else stdenv';
 in
 
@@ -86,7 +86,7 @@ in stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     git
-    (python3Packages.python.withPackages (p: [ p.setuptools ]))
+    (python3Packages.python.withPackages (p: [ p.setuptools p.myst-parser ]))
   ] ++ lib.optionals (buildDocs || buildMan) [
     doxygen
     sphinx
@@ -116,6 +116,9 @@ in stdenv.mkDerivation (finalAttrs: {
     "-DLLVM_ENABLE_PROJECTS=${lib.concatStringsSep ";" targetProjects}"
   ] ++ lib.optionals ((finalAttrs.passthru.isLLVM || targetDir == "runtimes") && targetRuntimes != [ ]) [
     "-DLLVM_ENABLE_RUNTIMES=${lib.concatStringsSep ";" targetRuntimes}"
+  ] ++ lib.optionals (targetDir == "runtimes") [
+    # https://github.com/llvm/llvm-project/issues/98440
+    "-DCXX_SUPPORTS_NOSTDLIBXX_FLAG=OFF"
   ] ++ lib.optionals finalAttrs.passthru.isLLVM [
     "-DLLVM_INSTALL_UTILS=ON"
     "-DLLVM_INSTALL_GTEST=ON"
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
index 1cf60223def6..6bbde80ec05d 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
@@ -34,9 +34,6 @@ callPackage ../base.nix rec {
 
     # ???? `ld: cannot find crti.o: No such file or directory` linker issue?
     rm test/Interpreter/dynamic-library.cpp
-
-    # `fatal error: 'stdio.h' file not found`
-    rm test/OpenMP/amdgcn_emit_llvm.c
   '';
 
   extraPostInstall = ''
