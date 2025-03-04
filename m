From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] onnxruntime: fix build with CUDA 12.8
Date: Tue, 04 Mar 2025 10:44:46 +0000
Message-ID: <386983.patch.0045eb1cdc38@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983/commits/0045eb1cdc3869b2d2341f000929a72e9a350228
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/onnxruntime/cuda-rdc.patch      | 22 +++++++++++++++++
 .../libraries/onnxruntime/default.nix         | 24 ++++++++++++-------
 2 files changed, 38 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/onnxruntime/cuda-rdc.patch

diff --git a/pkgs/development/libraries/onnxruntime/cuda-rdc.patch b/pkgs/development/libraries/onnxruntime/cuda-rdc.patch
new file mode 100644
index 000000000000..397a917ed632
--- /dev/null
+++ b/pkgs/development/libraries/onnxruntime/cuda-rdc.patch
@@ -0,0 +1,22 @@
+diff --git a/cmake/onnxruntime_providers_cuda.cmake b/cmake/onnxruntime_providers_cuda.cmake
+index 4f86717026118..3b0c14ea7c652 100644
+--- a/cmake/onnxruntime_providers_cuda.cmake
++++ b/cmake/onnxruntime_providers_cuda.cmake
+@@ -158,6 +158,17 @@
+       set(onnxruntime_NVCC_THREADS "1" CACHE STRING "Number of threads that NVCC can use for compilation.")
+       target_compile_options(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CUDA>:SHELL:--threads \"${onnxruntime_NVCC_THREADS}\">")
+     endif()
++
++    # Since CUDA 12.8, compiling diagnostics become stricter
++    if (CMAKE_CUDA_COMPILER_VERSION VERSION_GREATER_EQUAL 12.8)
++      target_compile_options(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CUDA>:--relocatable-device-code=true>")
++      set_target_properties(${target} PROPERTIES CUDA_SEPARABLE_COMPILATION ON)
++      if (MSVC)
++        target_compile_options(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CUDA>:SHELL:-Xcompiler /wd4505>")
++      endif()
++      # skip diagnosis error caused by cuda header files
++      target_compile_options(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CUDA>:--diag-suppress=221>")
++    endif()
+ 
+     if (UNIX)
+       target_compile_options(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CUDA>:SHELL:-Xcompiler -Wno-reorder>"
diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 1f3c1144d8d3..55b7e1060b31 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , Foundation
 , abseil-cpp_202407
 , cmake
@@ -77,14 +78,8 @@ let
   onnx = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
-    tag = "v1.16.1";
-    hash = "sha256-+NmWoZDXNJ8YQIWlUXV+czHyI8UtJedu2VG+1aR5L7s=";
-    # Apply backport of https://github.com/onnx/onnx/pull/6195 from 1.17.0
-    postFetch = ''
-      pushd $out
-      patch -p1 < ${src}/cmake/patches/onnx/onnx.patch
-      popd
-    '';
+    tag = "v1.17.0";
+    hash = "sha256-9oORW0YlQ6SphqfbjcYb0dTlHc+1gzy9quH/Lj6By8Q=";
   };
 
    cutlass = fetchFromGitHub {
@@ -111,6 +106,17 @@ effectiveStdenv.mkDerivation rec {
     # We apply the referenced 1064.patch ourselves to our nix dependency.
     #  FIND_PACKAGE_ARGS for CUDA was added in https://github.com/microsoft/onnxruntime/commit/87744e5 so it might be possible to delete this patch after upgrading to 1.17.0
     ./nvcc-gsl.patch
+
+    # Enable Relocatable Device Code (RDC) with CUDA 12.8
+    # https://github.com/microsoft/onnxruntime/pull/23562
+    ./cuda-rdc.patch
+
+    # Remove thrust::unary_function which is deprecated in later versions of CUDA
+    # https://github.com/microsoft/onnxruntime/pull/23506
+    (fetchpatch {
+      url = "https://github.com/microsoft/onnxruntime/commit/e8eec94ecf8bb0f97f477ddee02006e209ec3ac7.patch";
+      hash = "sha256-US6pGXMpDxyoAkXvILTdLVkEMFw+8Xi/SeNCMXde2Tg=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -201,6 +207,8 @@ effectiveStdenv.mkDerivation rec {
     (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
     (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
+    # help nvlink to find libcudadevrt
+    (lib.cmakeFeature "CMAKE_CUDA_FLAGS" "-L${cudaPackages.cuda_cudart.static}/lib")
   ];
 
   env = lib.optionalAttrs effectiveStdenv.cc.isClang {
