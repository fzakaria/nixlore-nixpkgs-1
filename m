From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] rocmPackages: backport compressed device binaries
Date: Mon, 22 Apr 2024 06:14:04 +0000
Message-ID: <305920.patch.c6a97fc09db2@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/c6a97fc09db2195f8b14c8b4a80cf4edd3afe819
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/llvm/base.nix | 25 +++++++++++++++++--
 .../6/llvm/stage-1/clang-unwrapped.nix        |  7 ++++++
 .../rocm-modules/6/llvm/stage-1/llvm.nix      | 10 ++++++++
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index caa2ebe42823..e459a9a873cf 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -2,6 +2,7 @@
 , stdenv
 , gcc12Stdenv
 , fetchFromGitHub
+, fetchpatch
 , rocmUpdateScript
 , pkg-config
 , cmake
@@ -9,6 +10,7 @@
 , git
 , doxygen
 , sphinx
+, graphviz
 , lit
 , libxml2
 , libxcrypt
@@ -72,7 +74,23 @@ in stdenv.mkDerivation (finalAttrs: {
     "info" # Avoid `attribute 'info' missing` when using with wrapCC
   ];
 
-  patches = extraPatches;
+  patches = [
+    (fetchpatch {
+      name = "llvm-support-compressing-device-binary.patch";
+      url = "https://github.com/GZGavinZhao/llvm-project/commit/fae9d73436c8fb71fdd16a078f485c9cbe99be27.patch";
+      hash = "sha256-wISQTE73cjtWOJ46idN6mn06jm2ML4B3fJJWmfzi0as=";
+    })
+    (fetchpatch {
+      name = "clang-support-compressing-device-binary.patch";
+      url = "https://github.com/GZGavinZhao/llvm-project/commit/baff627c21febe8080d534b96406c95b29100144.patch";
+      hash = "sha256-ZiJ7Gi+Ly2WK1G9y4noeKGvWGVL/cdK+c5W+EzPI2cw=";
+    })
+    (fetchpatch {
+      name = "add-file-size-to-ccob-header.patch";
+      url = "https://github.com/GZGavinZhao/llvm-project/commit/8b04ffc2353b1d3d8900f76fb52ff65ed2a20d80.patch";
+      hash = "sha256-AsO2RVkOsT6UUEjSYAaWDY9BmHrTnupWNpZqxoQ8sXo=";
+    })
+  ] ++ extraPatches;
 
   src = fetchFromGitHub {
     owner = "ROCm";
@@ -88,11 +106,11 @@ in stdenv.mkDerivation (finalAttrs: {
     git
     python3Packages.python
   ] ++ lib.optionals (buildDocs || buildMan) [
-    doxygen
     sphinx
     python3Packages.recommonmark
   ] ++ lib.optionals (buildTests && !finalAttrs.passthru.isLLVM) [
     lit
+    graphviz
   ] ++ extraNativeBuildInputs;
 
   buildInputs = [
@@ -149,6 +167,9 @@ in stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace unittests/Support/CMakeLists.txt \
       --replace-fail "Path.cpp" ""
+
+    substituteInPlace test/Other/ChangePrinters/DotCfg/lit.local.cfg \
+      --replace-fail "/usr/bin/dot" "${graphviz}/bin/dot"
   '' + extraPostPatch;
 
   doCheck = buildTests;
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
index 1cf60223def6..4477659a1a2d 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
@@ -1,4 +1,6 @@
 { stdenv
+, lib
+, fetchpatch
 , callPackage
 , rocmUpdateScript
 , llvm
@@ -43,5 +45,10 @@ callPackage ../base.nix rec {
     mv bin/clang-tblgen $out/bin
   '';
 
+  extraPatches = [
+  ];
+
+  buildTests = false;
+
   requiredSystemFeatures = [ "big-parallel" ];
 }
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
index f601e96f0a35..28fd21d5ff55 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
@@ -1,4 +1,6 @@
 { stdenv
+, lib
+, fetchpatch
 , callPackage
 , rocmUpdateScript
 }:
@@ -7,4 +9,12 @@ callPackage ../base.nix {
   inherit stdenv rocmUpdateScript;
   requiredSystemFeatures = [ "big-parallel" ];
   isBroken = stdenv.isAarch64; # https://github.com/ROCm/ROCm/issues/1831#issuecomment-1278205344
+  buildTests = false;
+  # extraPatches = [
+  #   (fetchpatch {
+  #     name = "llvm-support-compressing-device-binary.patch";
+  #     url = "https://github.com/GZGavinZhao/llvm-project/commit/fae9d73436c8fb71fdd16a078f485c9cbe99be27.patch";
+  #     hash = "sha256-wISQTE73cjtWOJ46idN6mn06jm2ML4B3fJJWmfzi0as=";
+  #   })
+  # ];
 }
