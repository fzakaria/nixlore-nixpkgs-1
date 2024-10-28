From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] vllm: fix missing cutlass in vllm-flash-attn
Date: Mon, 28 Oct 2024 03:31:59 +0000
Message-ID: <351805.patch.0fc9f18d974d@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/0fc9f18d974d6023c8b382bf2c2a4c36c01eade2
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vllm/default.nix           | 35 ++++++++++++++-----
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index a02ca5b35176..14554fb8a733 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -69,11 +69,28 @@ let
     sha256 = "sha256-sTGYN+bjtEqQ7Ootr/wvx3P9f8MCDSSj3qyCWjfdLEA=";
   };
 
-  vllm-flash-attn = fetchFromGitHub {
-    owner = "vllm-project";
-    repo = "flash-attention";
-    rev = "013f0c4fc47e6574060879d9734c1df8c5c273bd";
-    sha256 = "sha256-5wYPIO9QgqpBqoL/L6dJKaSllgwldu9OeNRutDgcXvs=";
+  vllm-flash-attn = stdenv.mkDerivation {
+    pname = "vllm-flash-attn";
+    version = "2.6.2-unstable-2024-09-21";
+
+    src = fetchFromGitHub {
+      owner = "vllm-project";
+      repo = "flash-attention";
+      rev = "013f0c4fc47e6574060879d9734c1df8c5c273bd";
+      sha256 = "sha256-5wYPIO9QgqpBqoL/L6dJKaSllgwldu9OeNRutDgcXvs=";
+    };
+
+    dontConfigure = true;
+
+    # vllm-flash-attn normally relies on `git submodule update` to fetch cutlass
+    buildPhase = ''
+      rm -rf csrc/cutlass
+      ln -sf ${cutlass} csrc/cutlass
+    '';
+
+    installPhase = ''
+      cp -rva . $out
+    '';
   };
 
   cpuSupport = !cudaSupport && !rocmSupport;
@@ -127,6 +144,7 @@ buildPythonPackage rec {
     substituteInPlace requirements*.txt pyproject.toml \
       --replace-warn 'torch==2.4.0' 'torch==${lib.getVersion torch}' \
       --replace-warn 'torch == 2.4.0' 'torch == ${lib.getVersion torch}' \
+    
   '';
 
   nativeBuildInputs = [
@@ -210,21 +228,22 @@ buildPythonPackage rec {
   cmakeFlags = [
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}")
     (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" "${lib.getDev vllm-flash-attn}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONEDNN" "${lib.getDev oneDNN}")
+  ] ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${symlinkJoin {
       name = "cuda-merged-${cudaPackages.cudaVersion}";
       paths = builtins.concatMap getAllOutputs mergedCudaLibraries;
     }}")
-  ] ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "CAFFE2_USE_CUDNN" "ON")
     (lib.cmakeFeature "CAFFE2_USE_CUFILE" "ON")
     (lib.cmakeFeature "CUTLASS_ENABLE_CUBLAS" "ON")
+  ] ++ lib.optionals cpuSupport [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONEDNN" "${lib.getDev oneDNN}")
   ];
 
   env =
     lib.optionalAttrs cudaSupport {
       VLLM_TARGET_DEVICE = "cuda";
-      # CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
+      CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
     }
     // lib.optionalAttrs rocmSupport {
       VLLM_TARGET_DEVICE = "rocm";
