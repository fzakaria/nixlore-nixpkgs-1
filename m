From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tree-wide: cudaPackages.backendStdenv -> cudaPackages.cudaStdenv
Date: Sat, 10 May 2025 01:33:34 +0000
Message-ID: <405751.patch.6cd4bb006445@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751/commits/6cd4bb00644552c5145ef05b3abfdd08c6ab73fb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/applications/science/misc/colmap/default.nix         | 2 +-
 pkgs/by-name/bl/blender/package.nix                       | 2 +-
 pkgs/by-name/ca/catboost/package.nix                      | 2 +-
 pkgs/by-name/dl/dlib/package.nix                          | 2 +-
 pkgs/by-name/fa/faiss/package.nix                         | 4 ++--
 pkgs/by-name/gp/gpu-burn/package.nix                      | 4 ++--
 pkgs/by-name/ka/katago/package.nix                        | 2 +-
 pkgs/by-name/ko/koboldcpp/package.nix                     | 2 +-
 pkgs/by-name/li/lightgbm/package.nix                      | 2 +-
 pkgs/by-name/ll/llama-cpp/package.nix                     | 4 ++--
 pkgs/by-name/lo/local-ai/package.nix                      | 4 ++--
 .../ma/maa-assistant-arknights/fastdeploy-ppocr.nix       | 2 +-
 pkgs/by-name/ol/ollama/package.nix                        | 2 +-
 pkgs/by-name/on/onnxruntime/package.nix                   | 2 +-
 pkgs/by-name/op/opensplat/package.nix                     | 2 +-
 pkgs/by-name/su/sunshine/package.nix                      | 2 +-
 pkgs/by-name/ti/tiny-cuda-nn/package.nix                  | 6 +++---
 pkgs/by-name/tr/truecrack/package.nix                     | 2 +-
 pkgs/by-name/uc/ucc/package.nix                           | 2 +-
 pkgs/by-name/wh/whisper-cpp/package.nix                   | 4 ++--
 pkgs/by-name/xg/xgboost/package.nix                       | 2 +-
 pkgs/by-name/xp/xpra/package.nix                          | 2 +-
 .../cuda-modules/cuda-library-samples/generic.nix         | 4 ++--
 pkgs/development/cuda-modules/cuda-samples/generic.nix    | 4 ++--
 pkgs/development/cuda-modules/cudatoolkit/default.nix     | 8 ++++----
 .../cuda-modules/cudatoolkit/redist-wrapper.nix           | 4 ++--
 pkgs/development/cuda-modules/fixups/cuda_nvcc.nix        | 4 ++--
 .../cuda-modules/generic-builders/manifest.nix            | 6 +++---
 pkgs/development/cuda-modules/packages/nccl-tests.nix     | 4 ++--
 pkgs/development/cuda-modules/packages/nccl.nix           | 4 ++--
 pkgs/development/cuda-modules/packages/saxpy/package.nix  | 4 ++--
 .../cuda-modules/packages/setupCudaHook/package.nix       | 6 +++---
 pkgs/development/libraries/opencv/4.x.nix                 | 4 ++--
 .../libraries/science/math/suitesparse/default.nix        | 2 +-
 pkgs/development/python-modules/cupy/default.nix          | 2 +-
 pkgs/development/python-modules/jaxlib/default.nix        | 4 ++--
 pkgs/development/python-modules/mmcv/default.nix          | 6 +++---
 pkgs/development/python-modules/tensorflow/default.nix    | 2 +-
 pkgs/development/python-modules/torch/source/default.nix  | 2 +-
 pkgs/development/python-modules/triton/default.nix        | 6 +++---
 pkgs/development/python-modules/xformers/default.nix      | 2 +-
 41 files changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
index 6566d38b4ef7..beea03b6ab6a 100644
--- a/pkgs/applications/science/misc/colmap/default.nix
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -28,7 +28,7 @@ assert cudaSupport -> cudaPackages != { };
 
 let
   boost_static = boost.override { enableStatic = true; };
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 
   # TODO: migrate to redist packages
   inherit (cudaPackages) cudatoolkit;
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index bd3a2e09f4f7..c72d4940cbfa 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -84,7 +84,7 @@
 }:
 
 let
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 
   embreeSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index d79ad9ef84cb..73b7db1d3f27 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -19,7 +19,7 @@
   pythonSupport ? false,
 }:
 let
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else llvmPackages.stdenv;
+  stdenv = if cudaSupport then cudaPackages.cudaStdenv else llvmPackages.stdenv;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index 16c34f2168dc..9622f2ae891b 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -18,7 +18,7 @@
   cudaSupport ? config.cudaSupport,
   cudaPackages,
 }@inputs:
-(if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation rec {
+(if cudaSupport then cudaPackages.cudaStdenv else inputs.stdenv).mkDerivation rec {
   pname = "dlib";
   version = "19.24.8";
 
diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 940dff5185dc..a66cb974eb5f 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -27,9 +27,9 @@ let
   pname = "faiss";
   version = "1.11.0";
 
-  inherit (cudaPackages) flags backendStdenv;
+  inherit (cudaPackages) flags cudaStdenv;
 
-  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
+  stdenv = if cudaSupport then cudaStdenv else inputs.stdenv;
 
   cudaComponents = with cudaPackages; [
     cuda_cudart # cuda_runtime.h
diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
index d2b2bd45ea3a..ac3df3ca1cb3 100644
--- a/pkgs/by-name/gp/gpu-burn/package.nix
+++ b/pkgs/by-name/gp/gpu-burn/package.nix
@@ -11,7 +11,7 @@ let
   inherit (lib.trivial) boolToString;
   inherit (config) cudaSupport;
   inherit (cudaPackages)
-    backendStdenv
+    cudaStdenv
     cuda_cccl
     cuda_cudart
     cuda_nvcc
@@ -19,7 +19,7 @@ let
     ;
   inherit (cudaPackages.cudaFlags) cudaCapabilities dropDot isJetsonBuild;
 in
-backendStdenv.mkDerivation {
+cudaStdenv.mkDerivation {
   pname = "gpu-burn";
   version = "unstable-2024-04-09";
 
diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index f4b32cdeae8e..9dae2053ce9b 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -41,7 +41,7 @@ let
         "tensorrt"
       ]
     then
-      cudaPackages.backendStdenv
+      cudaPackages.cudaStdenv
     else
       stdenv;
 in
diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index c79ae4a3475e..abba70f97388 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -36,7 +36,7 @@ let
     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}"
   '';
 
-  effectiveStdenv = if cublasSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv = if cublasSupport then cudaPackages.cudaStdenv else stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
index ee829c4e9cb8..3c5af4c969e6 100644
--- a/pkgs/by-name/li/lightgbm/package.nix
+++ b/pkgs/by-name/li/lightgbm/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeBool "USE_CUDA" true)
-      (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe cudaPackages.backendStdenv.cc))
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe cudaPackages.cudaStdenv.cc))
     ]
     ++ lib.optionals openclSupport [
       (lib.cmakeBool "USE_GPU" true)
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 2d84289aff86..85d95cc87cc8 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -38,10 +38,10 @@
 }:
 
 let
-  # It's necessary to consistently use backendStdenv when building with CUDA support,
+  # It's necessary to consistently use cudaStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
   # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
   inherit (lib)
     cmakeBool
     cmakeFeature
diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index eb9e91b952d6..cf1ee1699632 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -329,9 +329,9 @@ let
 
   effectiveStdenv =
     if with_cublas then
-      # It's necessary to consistently use backendStdenv when building with CUDA support,
+      # It's necessary to consistently use cudaStdenv when building with CUDA support,
       # otherwise we get libstdc++ errors downstream.
-      cudaPackages.backendStdenv
+      cudaPackages.cudaStdenv
     else
       stdenv;
 
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 22a6e30a4151..efc632a6c676 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -12,7 +12,7 @@
 }@inputs:
 
 let
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "fastdeploy-ppocr";
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 131bade17ab1..23648e183695 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -107,7 +107,7 @@ let
 
   goBuild =
     if enableCuda then
-      buildGoModule.override { stdenv = cudaPackages.backendStdenv; }
+      buildGoModule.override { stdenv = cudaPackages.cudaStdenv; }
     else if enableRocm then
       buildGoModule.override { stdenv = rocmPackages.stdenv; }
     else
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 5c8830ee24fc..582b9bcfc3c8 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -40,7 +40,7 @@ let
   };
 
   stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else inputs.stdenv;
 
   cudaArchitecturesString = cudaPackages.flags.cmakeCudaArchitecturesString;
 
diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 6dbe03103e21..192d05e585f6 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -22,7 +22,7 @@ let
   torch = python3.pkgs.torch.override { inherit cudaSupport; };
   # Using a normal stdenv with cuda torch gives
   # ld: /nix/store/k1l7y96gv0nc685cg7i3g43i4icmddzk-python3.11-torch-2.2.1-lib/lib/libc10.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 in
 stdenv'.mkDerivation {
   pname = "opensplat";
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 6a0de7ef3ef2..7e9ebcc78d18 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -52,7 +52,7 @@
   cudaPackages ? { },
 }:
 let
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 in
 stdenv'.mkDerivation rec {
   pname = "sunshine";
diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
index 924d691e52bd..ae3b6b36b5f1 100644
--- a/pkgs/by-name/ti/tiny-cuda-nn/package.nix
+++ b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   inherit (lib) lists strings;
-  inherit (cudaPackages) backendStdenv cudaAtLeast flags;
+  inherit (cudaPackages) cudaStdenv cudaAtLeast flags;
 
   cuda-common-redist = with cudaPackages; [
     (lib.getDev cuda_cudart) # cuda_runtime.h
@@ -112,8 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
     export TCNN_CUDA_ARCHITECTURES="${cudaArchitecturesString}"
     export CUDA_HOME="${cuda-native-redist}"
     export LIBRARY_PATH="${cuda-native-redist}/lib/stubs:$LIBRARY_PATH"
-    export CC="${backendStdenv.cc}/bin/cc"
-    export CXX="${backendStdenv.cc}/bin/c++"
+    export CC="${cudaStdenv.cc}/bin/cc"
+    export CXX="${cudaStdenv.cc}/bin/c++"
   '';
 
   # When building the python bindings, we cannot re-use the artifacts from the C++ build so we
diff --git a/pkgs/by-name/tr/truecrack/package.nix b/pkgs/by-name/tr/truecrack/package.nix
index 888ede92cd7d..9cdf3886ef5a 100644
--- a/pkgs/by-name/tr/truecrack/package.nix
+++ b/pkgs/by-name/tr/truecrack/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else gccStdenv;
+  stdenv = if cudaSupport then cudaPackages.cudaStdenv else gccStdenv;
 in
 stdenv.mkDerivation rec {
   pname = "truecrack";
diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index 79930ce764f4..25edffc81194 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -29,7 +29,7 @@ let
     ;
 
   stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if enableCuda then cudaPackages.cudaStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 55c0d357e5d8..00e7d67f1efd 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -35,10 +35,10 @@ assert metalSupport -> stdenv.hostPlatform.isDarwin;
 assert coreMLSupport -> stdenv.hostPlatform.isDarwin;
 
 let
-  # It's necessary to consistently use backendStdenv when building with CUDA support,
+  # It's necessary to consistently use cudaStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
   # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
   inherit (lib)
     cmakeBool
     cmakeFeature
diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 6489f3d4fdcf..da6f626184b5 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -28,7 +28,7 @@ let
   # This ensures xgboost gets the correct libstdc++ when
   # built with cuda support. This may be removed once
   # #226165 rewrites cudaStdenv
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else inputs.stdenv;
   # Ensures we don't use the stdenv value by accident.
   stdenv = builtins.throw "Use effectiveStdenv instead of stdenv in xgboost derivation.";
 in
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 3d10311d40c4..ce3f3da08c95 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -91,7 +91,7 @@ buildPythonApplication rec {
   pname = "xpra";
   version = "6.3";
 
-  stdenv = if withNvenc then cudaPackages.backendStdenv else args.stdenv;
+  stdenv = if withNvenc then cudaPackages.cudaStdenv else args.stdenv;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
diff --git a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
index dfd48ce7c5ed..319cabd150d1 100644
--- a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
+++ b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
@@ -2,7 +2,7 @@
   addDriverRunpath,
   autoAddDriverRunpath,
   autoPatchelfHook,
-  backendStdenv,
+  cudaStdenv,
   cmake,
   cuda_cccl ? null,
   cuda_cudart ? null,
@@ -19,7 +19,7 @@
 }:
 
 let
-  base = backendStdenv.mkDerivation (finalAttrs: {
+  base = cudaStdenv.mkDerivation (finalAttrs: {
     src = fetchFromGitHub {
       owner = "NVIDIA";
       repo = "CUDALibrarySamples";
diff --git a/pkgs/development/cuda-modules/cuda-samples/generic.nix b/pkgs/development/cuda-modules/cuda-samples/generic.nix
index 295fd55164b4..9724dac99379 100644
--- a/pkgs/development/cuda-modules/cuda-samples/generic.nix
+++ b/pkgs/development/cuda-modules/cuda-samples/generic.nix
@@ -1,6 +1,6 @@
 {
   autoAddDriverRunpath,
-  backendStdenv,
+  cudaStdenv,
   cmake,
   cudatoolkit,
   cudaMajorMinorVersion,
@@ -16,7 +16,7 @@
 let
   inherit (lib) lists strings;
 in
-backendStdenv.mkDerivation (finalAttrs: {
+cudaStdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "cuda-samples";
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
index 47d905b576fb..53e7217f9113 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/default.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/default.nix
@@ -34,7 +34,7 @@
   pulseaudio,
   setupCudaHook,
   stdenv,
-  backendStdenv, # E.g. gcc11Stdenv, set in extension.nix
+  cudaStdenv, # E.g. gcc11Stdenv, set in extension.nix
   unixODBC,
   wayland,
   xorg,
@@ -57,7 +57,7 @@ let
   release = releases.${cudaMajorMinorVersion};
 in
 
-backendStdenv.mkDerivation rec {
+cudaStdenv.mkDerivation rec {
   pname = "cudatoolkit";
   inherit (release) version;
   inherit runPatches;
@@ -164,7 +164,7 @@ backendStdenv.mkDerivation rec {
     (placeholder "lib")
     (placeholder "out")
     "${placeholder "out"}/nvvm"
-    # NOTE: use the same libstdc++ as the rest of nixpkgs, not from backendStdenv
+    # NOTE: use the same libstdc++ as the rest of nixpkgs, not from cudaStdenv
     "${lib.getLib stdenv.cc.cc}/lib64"
     "${placeholder "out"}/jre/lib/amd64/jli"
     "${placeholder "out"}/lib64"
@@ -346,7 +346,7 @@ backendStdenv.mkDerivation rec {
     popd
   '';
   passthru = {
-    inherit (backendStdenv) cc;
+    inherit (cudaStdenv) cc;
     majorMinorVersion = lib.versions.majorMinor version;
     majorVersion = lib.versions.majorMinor version;
   };
diff --git a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
index b9a58b8d6b36..3162cdf9e08f 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
@@ -1,7 +1,7 @@
 {
   lib,
   symlinkJoin,
-  backendStdenv,
+  cudaStdenv,
   cudaOlder,
   cudatoolkit-legacy-runfile,
   cudaMajorMinorVersion,
@@ -72,7 +72,7 @@ else
     paths = builtins.concatMap getAllOutputs allPackages;
 
     passthru = {
-      cc = lib.warn "cudaPackages.cudatoolkit is deprecated, refer to the manual and use splayed packages instead" backendStdenv.cc;
+      cc = lib.warn "cudaPackages.cudatoolkit is deprecated, refer to the manual and use splayed packages instead" cudaStdenv.cc;
       lib = symlinkJoin {
         inherit name;
         paths = map (p: lib.getLib p) allPackages;
diff --git a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix b/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
index 3dac231a2900..ed0c1edbcf1c 100644
--- a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  backendStdenv,
+  cudaStdenv,
   cudaOlder,
   setupCudaHook,
 }:
@@ -46,7 +46,7 @@ prevAttrs: {
       cat << EOF >> bin/nvcc.profile
 
       # Fix a compatible backend compiler
-      PATH += "${backendStdenv.cc}/bin":
+      PATH += "${cudaStdenv.cc}/bin":
 
       # Expose the split-out nvvm
       LIBRARIES =+ "-L''${!outputBin}/nvvm/lib"
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index f36cc2d989ad..8dccde4f9e16 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -3,7 +3,7 @@
   autoAddDriverRunpath,
   autoAddCudaCompatRunpath,
   autoPatchelfHook,
-  backendStdenv,
+  cudaStdenv,
   callPackage,
   fetchurl,
   fixups,
@@ -57,7 +57,7 @@ let
 
   sourceMatchesHost = flags.getNixSystem redistArch == hostPlatform.system;
 in
-(backendStdenv.mkDerivation (finalAttrs: {
+(cudaStdenv.mkDerivation (finalAttrs: {
   # NOTE: Even though there's no actual buildPhase going on here, the derivations of the
   # redistributables are sensitive to the compiler flags provided to stdenv. The patchelf package
   # is sensitive to the compiler flags provided to stdenv, and we depend on it. As such, we are
@@ -314,7 +314,7 @@ in
     # Provide access to the release information for fixup functions.
     inherit redistribRelease featureRelease;
     # Make the CUDA-patched stdenv available
-    stdenv = backendStdenv;
+    stdenv = cudaStdenv;
   };
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index 84f048a706ef..6b18e7f9d799 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -13,7 +13,7 @@
 }:
 let
   inherit (cudaPackages)
-    backendStdenv
+    cudaStdenv
     cuda_cccl
     cuda_cudart
     cuda_nvcc
@@ -23,7 +23,7 @@ let
     nccl
     ;
 in
-backendStdenv.mkDerivation (finalAttrs: {
+cudaStdenv.mkDerivation (finalAttrs: {
 
   pname = "nccl-tests";
   version = "2.15.0";
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 1b422fdbfe8c..0845b3db1d10 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -13,7 +13,7 @@
 }:
 let
   inherit (cudaPackages)
-    backendStdenv
+    cudaStdenv
     cuda_cccl
     cuda_cudart
     cuda_nvcc
@@ -31,7 +31,7 @@ let
     else
       "sha256-3snh0xdL9I5BYqdbqdl+noizJoI38mZRVOJChgEE1I8=";
 in
-backendStdenv.mkDerivation (finalAttrs: {
+cudaStdenv.mkDerivation (finalAttrs: {
   pname = "nccl";
   version = version;
 
diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
index b214df4a9e87..8461f34a6c53 100644
--- a/pkgs/development/cuda-modules/packages/saxpy/package.nix
+++ b/pkgs/development/cuda-modules/packages/saxpy/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   inherit (cudaPackages)
-    backendStdenv
+    cudaStdenv
     cuda_cccl
     cuda_cudart
     cuda_nvcc
@@ -19,7 +19,7 @@ let
     ;
   inherit (lib) getDev getLib getOutput;
 in
-backendStdenv.mkDerivation {
+cudaStdenv.mkDerivation {
   pname = "saxpy";
   version = "unstable-2023-07-11";
 
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix b/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix
index d7560f132c4c..f85c4fcf21e0 100644
--- a/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix
+++ b/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix
@@ -1,14 +1,14 @@
 # Currently propagated by cuda_nvcc or cudatoolkit, rather than used directly
-{ makeSetupHook, backendStdenv }:
+{ makeSetupHook, cudaStdenv }:
 makeSetupHook {
   name = "setup-cuda-hook";
 
   substitutions.setupCudaHook = placeholder "out";
 
   # Point NVCC at a compatible compiler
-  substitutions.ccRoot = "${backendStdenv.cc}";
+  substitutions.ccRoot = "${cudaStdenv.cc}";
 
   # Required in addition to ccRoot as otherwise bin/gcc is looked up
   # when building CMakeCUDACompilerId.cu
-  substitutions.ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
+  substitutions.ccFullPath = "${cudaStdenv.cc}/bin/${cudaStdenv.cc.targetPrefix}c++";
 } ./setup-cuda-hook.sh
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 070285bd473a..330bdd3b96d4 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -105,10 +105,10 @@ let
 
   version = "4.11.0";
 
-  # It's necessary to consistently use backendStdenv when building with CUDA
+  # It's necessary to consistently use cudaStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
   stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if enableCuda then cudaPackages.cudaStdenv else inputs.stdenv;
 
   src = fetchFromGitHub {
     owner = "opencv";
diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index adb5b196a34b..cad0f1eec764 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -17,7 +17,7 @@
 
 let
   stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if enableCuda then cudaPackages.cudaStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation rec {
   pname = "suitesparse";
diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index a8f0cde1f0ca..bcc7b55abe84 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  stdenv = cudaPackages.backendStdenv;
+  stdenv = cudaPackages.cudaStdenv;
 
   src = fetchFromGitHub {
     owner = "cupy";
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index e54c27d317ed..4acd9d11104d 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -60,10 +60,10 @@ let
   pname = "jaxlib";
   version = "0.4.28";
 
-  # It's necessary to consistently use backendStdenv when building with CUDA
+  # It's necessary to consistently use cudaStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
   stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.cudaStdenv else inputs.stdenv;
 
   meta = with lib; {
     description = "Source-built JAX backend. JAX is Autograd and XLA, brought together for high-performance machine learning research";
diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index 3f7b5f9f4ce9..4eafca6ccc5c 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -34,7 +34,7 @@
 
 let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
-  inherit (cudaPackages) backendStdenv;
+  inherit (cudaPackages) cudaStdenv;
 in
 buildPythonPackage rec {
   pname = "mmcv";
@@ -94,8 +94,8 @@ buildPythonPackage rec {
       export MMCV_WITH_OPS=1
     ''
     + lib.optionalString cudaSupport ''
-      export CC=${lib.getExe' backendStdenv.cc "cc"}
-      export CXX=${lib.getExe' backendStdenv.cc "c++"}
+      export CC=${lib.getExe' cudaStdenv.cc "cc"}
+      export CXX=${lib.getExe' cudaStdenv.cc "c++"}
       export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
       export FORCE_CUDA=1
     '';
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 7c67fbd8792a..b72eab6bf1f6 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -102,7 +102,7 @@ let
   # translation units, so the build fails at link time
   stdenv =
     if cudaSupport then
-      cudaPackages.backendStdenv
+      cudaPackages.cudaStdenv
     else if originalStdenv.hostPlatform.isDarwin then
       llvmPackages.stdenv
     else
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 05df9deab01c..798ac41caa0d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -249,7 +249,7 @@ let
     echo "# Update using: unroll-src [version]"
   '';
 
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 in
 buildPythonPackage rec {
   pname = "torch";
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 2f8dcecc023a..a105e94390d3 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -143,8 +143,8 @@ buildPythonPackage {
       TRITON_OFFLINE_BUILD = true;
     }
     // lib.optionalAttrs cudaSupport {
-      CC = lib.getExe' cudaPackages.backendStdenv.cc "cc";
-      CXX = lib.getExe' cudaPackages.backendStdenv.cc "c++";
+      CC = lib.getExe' cudaPackages.cudaStdenv.cc "cc";
+      CXX = lib.getExe' cudaPackages.cudaStdenv.cc "c++";
 
       # TODO: Unused because of how TRITON_OFFLINE_BUILD currently works (subject to change)
       TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
@@ -254,7 +254,7 @@ buildPythonPackage {
             if os.environ.get("HOME", None) == "/homeless-shelter":
               os.environ["HOME"] = os.environ.get("TMPDIR", "/tmp")
             if "CC" not in os.environ:
-              os.environ["CC"] = "${lib.getExe' cudaPackages.backendStdenv.cc "cc"}"
+              os.environ["CC"] = "${lib.getExe' cudaPackages.cudaStdenv.cc "cc"}"
             torch.manual_seed(0)
             size = 12345
             x = torch.rand(size, device='cuda')
diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 7b8e9a35f4d1..08518fbeca23 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
   };
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv = if cudaSupport then cudaPackages.cudaStdenv else stdenv;
 
   buildInputs = lib.optionals cudaSupport (
     with cudaPackages;
