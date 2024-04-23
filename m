From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/71] ctranslate2: fixup CUDA support
Date: Tue, 23 Apr 2024 03:54:29 +0000
Message-ID: <306172.patch.9aa15514ff04@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/9aa15514ff0409012286ffb837ef6f0ffb93113b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ctranslate2/default.nix         | 29 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  7 +----
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
index 6d80b7769164..f3628dd1a162 100644
--- a/pkgs/development/libraries/ctranslate2/default.nix
+++ b/pkgs/development/libraries/ctranslate2/default.nix
@@ -1,12 +1,13 @@
-{ lib
+{ config
+, lib
 , stdenv
 , fetchFromGitHub
 , cmake
 , darwin # Accelerate
 , llvmPackages # openmp
 , withMkl ? false, mkl
-, withCUDA ? false
-, withCuDNN ? false
+, withCUDA ? config.cudaSupport
+, withCuDNN ? (withCUDA && (cudaPackages ? cudnn))
 , cudaPackages
 # Enabling both withOneDNN and withOpenblas is broken
 # https://github.com/OpenNMT/CTranslate2/issues/1294
@@ -17,15 +18,19 @@
 # passthru tests
 , libretranslate
 , wyoming-faster-whisper
-}:
+}@inputs:
 
 let
   inherit (lib.strings) cmakeBool cmakeFeature;
+  stdenv = builtins.throw "Use effectiveStdenv instead of stdenv in this derivation.";
+  effectiveStdenv = if withCUDA then cudaPackages.backendStdenv else inputs.stdenv;
 in
-stdenv.mkDerivation (finalAttrs: {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
   version = "4.4.0";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OpenNMT";
     repo = "CTranslate2";
@@ -40,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_nvcc
   ];
 
+  cudaEnableCmakeFindCudaToolkitSupport = true;
+
   cmakeFlags = [
     # https://opennmt.net/CTranslate2/installation.html#build-options
     # https://github.com/OpenNMT/CTranslate2/blob/54810350e662ebdb01ecbf8e4a746f02aeff1dd7/python/tools/prepare_build_environment_linux.sh#L53
@@ -51,13 +58,15 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "WITH_OPENBLAS" withOpenblas)
     (cmakeBool "WITH_RUY" withRuy)
     (cmakeBool "WITH_MKL" withMkl)
-    (cmakeBool "WITH_ACCELERATE" stdenv.isDarwin)
+    (cmakeBool "WITH_ACCELERATE" effectiveStdenv.isDarwin)
+  ] ++ lib.optionals withCUDA [
+    (cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-unused-parameter") # Reduce log spam for generated code
+    (cmakeFeature "CUDA_ARCH_LIST" (lib.concatStringsSep ";" cudaPackages.flags.cudaCapabilities))
   ];
 
   buildInputs = lib.optionals withMkl [
     mkl
   ] ++ lib.optionals withCUDA [
-    cudaPackages.cuda_cccl # <nv/target> required by the fp16 headers in cudart
     cudaPackages.cuda_cudart
     cudaPackages.libcublas
     cudaPackages.libcurand
@@ -67,10 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     oneDNN
   ] ++ lib.optionals withOpenblas [
     openblas
-  ] ++ lib.optionals stdenv.isDarwin [
+  ] ++ lib.optionals effectiveStdenv.isDarwin [
     llvmPackages.openmp
     darwin.apple_sdk.frameworks.Accelerate
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+  ] ++ lib.optionals (effectiveStdenv.isDarwin && effectiveStdenv.isx86_64) [
     darwin.apple_sdk.frameworks.CoreGraphics
     darwin.apple_sdk.frameworks.CoreVideo
   ];
@@ -90,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = with maintainers; [ hexa misuzu ];
     broken =
-      (lib.versionOlder cudaPackages.cudaVersion "11.4")
+      (cudaPackages.cudaOlder "11.4")
       || !(withCuDNN -> withCUDA);
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99813af1f319..1810f55b6fce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19691,12 +19691,7 @@ with pkgs;
 
   cpp-jwt = callPackage ../development/libraries/cpp-jwt { };
 
-  ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
-    stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
-    withCUDA = pkgs.config.cudaSupport;
-    withCuDNN = withCUDA && (cudaPackages ? cudnn);
-    cudaPackages = pkgs.cudaPackages;
-  };
+  ctranslate2 = callPackage ../development/libraries/ctranslate2 { };
 
   ubus = callPackage ../development/libraries/ubus { };
 
