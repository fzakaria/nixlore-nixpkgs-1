From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.torch: 2.5.1 -> 2.6.0
Date: Wed, 29 Jan 2025 17:56:06 +0000
Message-ID: <377785.patch.d3f12ff9d990@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785/commits/d3f12ff9d9905389c2b97def2402b1e280a43b3c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>

Diff: https://github.com/pytorch/pytorch/compare/v2.5.1...v2.6.0

Changelog: https://github.com/pytorch/pytorch/releases/tag/v2.6.0
---
 pkgs/development/python-modules/torch/bin.nix |   5 +-
 .../python-modules/torch/binary-hashes.nix    |  89 ++++---
 .../python-modules/torch/default.nix          |  47 ++--
 .../python-modules/torch/prefetch.sh          |  11 +-
 pkgs/development/python-modules/torch/src.nix | 225 +++++++++---------
 .../torch/xnnpack-bfloat16.patch              |  21 ++
 6 files changed, 230 insertions(+), 168 deletions(-)
 create mode 100644 pkgs/development/python-modules/torch/xnnpack-bfloat16.patch

diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index 15daafba6f71..26f48307621b 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -35,7 +35,7 @@ let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "2.5.1";
+  version = "2.6.0";
 in
 buildPythonPackage {
   inherit version;
@@ -45,7 +45,7 @@ buildPythonPackage {
 
   format = "wheel";
 
-  disabled = (pythonOlder "3.9") || (pythonAtLeast "3.13");
+  disabled = (pythonOlder "3.9") || (pythonAtLeast "3.14");
 
   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
 
@@ -66,6 +66,7 @@ buildPythonPackage {
       cuda_cupti
       cuda_nvrtc
       cudnn
+      cusparselt
       libcublas
       libcufft
       libcurand
diff --git a/pkgs/development/python-modules/torch/binary-hashes.nix b/pkgs/development/python-modules/torch/binary-hashes.nix
index cd936d54ad72..d3afcf155318 100644
--- a/pkgs/development/python-modules/torch/binary-hashes.nix
+++ b/pkgs/development/python-modules/torch/binary-hashes.nix
@@ -7,66 +7,81 @@
 
 version:
 builtins.getAttr version {
-  "2.5.1" = {
+  "2.6.0" = {
     x86_64-linux-39 = {
-      name = "torch-2.5.1-cp39-cp39-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu124/torch-2.5.1%2Bcu124-cp39-cp39-linux_x86_64.whl";
-      hash = "sha256-1oG4vj/cLNQREjENs8OQT3xqCaeuKNBCrgrzrwHI/No=";
+      name = "torch-2.6.0-cp39-cp39-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu124/torch-2.6.0%2Bcu124-cp39-cp39-linux_x86_64.whl";
+      hash = "sha256-5mEmfNAkJGKrEAvdZ/ZRmIqp9n6zFgnWkJr8rIkd9hI=";
     };
     x86_64-linux-310 = {
-      name = "torch-2.5.1-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu124/torch-2.5.1%2Bcu124-cp310-cp310-linux_x86_64.whl";
-      hash = "sha256-nd4w85nKIhN0Vcyk1HFA37f0F24tFqlyn8BE7r+tsTo=";
+      name = "torch-2.6.0-cp310-cp310-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu124/torch-2.6.0%2Bcu124-cp310-cp310-linux_x86_64.whl";
+      hash = "sha256-fyun98BFkyClIWlva1vMwYf1mJCyPJ37bEmwuHxr/Jc=";
     };
     x86_64-linux-311 = {
-      name = "torch-2.5.1-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu124/torch-2.5.1%2Bcu124-cp311-cp311-linux_x86_64.whl";
-      hash = "sha256-aylm7emv/i/WngdlaRynI+yHDgw0x3YfTVuOMYOD/a8=";
+      name = "torch-2.6.0-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu124/torch-2.6.0%2Bcu124-cp311-cp311-linux_x86_64.whl";
+      hash = "sha256-1MPpqNMafA/LudoXwxoZF+H6wmxWakz72MlWitfK3nk=";
     };
     x86_64-linux-312 = {
-      name = "torch-2.5.1-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu124/torch-2.5.1%2Bcu124-cp312-cp312-linux_x86_64.whl";
-      hash = "sha256-v2SEv+W8T5KkoaG/VTBBUF4ZqRH3FwZTMOsGGv4OFNc=";
+      name = "torch-2.6.0-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu124/torch-2.6.0%2Bcu124-cp312-cp312-linux_x86_64.whl";
+      hash = "sha256-o5O1BoRANcDawvMOqEeMNDuOlaQp8G87PK38f1OttZc=";
+    };
+    x86_64-linux-313 = {
+      name = "torch-2.6.0-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu124/torch-2.6.0%2Bcu124-cp313-cp313-linux_x86_64.whl";
+      hash = "sha256-DzvFPJiM6VaM2HaipTFnYehKhwQTXsgGj1+BtEF5ecs=";
     };
     aarch64-darwin-39 = {
-      name = "torch-2.5.1-cp39-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp39-none-macosx_11_0_arm64.whl";
-      hash = "sha256-gEZ2i39tNbhdEBtLOMuoqi881RlSvEwGpJWA8s5oIpE=";
+      name = "torch-2.6.0-cp39-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0-cp39-none-macosx_11_0_arm64.whl";
+      hash = "sha256-Jl9w3l/UW4ZNkktkvheX+G52yOSKAsKjpvx+wkfSImw=";
     };
     aarch64-darwin-310 = {
-      name = "torch-2.5.1-cp310-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp310-none-macosx_11_0_arm64.whl";
-      hash = "sha256-I9Biv3B3aj0E2+dNuVDbKlJF4bpPJyCKh/DXQ7DQboY=";
+      name = "torch-2.6.0-cp310-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0-cp310-none-macosx_11_0_arm64.whl";
+      hash = "sha256-CeBvmUnhoFGMWwn+lSlbyWYfIZ2ey2+Yk+USPhBpZig=";
     };
     aarch64-darwin-311 = {
-      name = "torch-2.5.1-cp311-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp311-none-macosx_11_0_arm64.whl";
-      hash = "sha256-MfjDlmCWL5rk7uyZXjBJtUkutzYN1PBzd2WO9Nco+kw=";
+      name = "torch-2.6.0-cp311-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0-cp311-none-macosx_11_0_arm64.whl";
+      hash = "sha256-lPxjs7S+3TJ69YhpZVn2jCZEQOJQPMnmlUAZRz10riE=";
     };
     aarch64-darwin-312 = {
-      name = "torch-2.5.1-cp312-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp312-none-macosx_11_0_arm64.whl";
-      hash = "sha256-jHEt9hEBlk6xGRCoRlFAEfC29ZIMVdv1Z7/4o0Fj1bE=";
+      name = "torch-2.6.0-cp312-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0-cp312-none-macosx_11_0_arm64.whl";
+      hash = "sha256-mmEK/iFqhai5vJ+DZe1WFTXJPoBMKjF+9/q8xd7aCYk=";
+    };
+    aarch64-darwin-313 = {
+      name = "torch-2.6.0-cp313-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0-cp313-none-macosx_11_0_arm64.whl";
+      hash = "sha256-/5b0A4+K+ffsQjFxDtRUnaG9662VkjlTolBF3Pb9h+I=";
     };
     aarch64-linux-39 = {
-      name = "torch-2.5.1-cp39-cp39-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp39-cp39-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      hash = "sha256-x09z2hefp+qiFnqwtJPyZ65IGmwAckniZ0y9C69KXME=";
+      name = "torch-2.6.0-cp39-cp39-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl";
+      hash = "sha256-KrnGs9bupQa9qbgqAVXpdNjvjji0F1idFEVotPpZr+E=";
     };
     aarch64-linux-310 = {
-      name = "torch-2.5.1-cp310-cp310-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp310-cp310-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      hash = "sha256-JpsQw0Qwqo6WQ9vgNdxSXEqbHWcc09vI7Lyu0oCuMi0=";
+      name = "torch-2.6.0-cp310-cp310-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      hash = "sha256-kIMvTRGMVmuGUqIZasaV/B8Uz0INsntaG0HH6q8hQek=";
     };
     aarch64-linux-311 = {
-      name = "torch-2.5.1-cp311-cp311-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp311-cp311-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      hash = "sha256-1bMgPxkbxAeDyZSI0ud23Pk6xDGllJHWJ6HKWzriCyI=";
+      name = "torch-2.6.0-cp311-cp311-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-09q5+wKU8miuwo6Kq6g06dAGuQpQ21vC/iGRqdSMYIQ=";
     };
     aarch64-linux-312 = {
-      name = "torch-2.5.1-cp312-cp312-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.5.1-cp312-cp312-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-      hash = "sha256-NtG+mSgbb2Atljm9CvPuAAbnqrFvZxjYb3CdOVtvJiw=";
+      name = "torch-2.6.0-cp312-cp312-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-MYKQ6JJDU8YbElzch2jRUghwTieed1fBE7liB0Deypg=";
+    };
+    aarch64-linux-313 = {
+      name = "torch-2.6.0-cp313-cp313-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.6.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-tefo1WGyY7WtgElzYoHNEseOUee8GpE/1AmP0OC5Y0c=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 72c086d557f3..f274f6873c9f 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -120,7 +120,7 @@ let
 
   setBool = v: if v then "1" else "0";
 
-  # https://github.com/pytorch/pytorch/blob/v2.4.0/torch/utils/cpp_extension.py#L1953
+  # https://github.com/pytorch/pytorch/blob/v2.6.0/torch/utils/cpp_extension.py#L2046-L2048
   supportedTorchCudaCapabilities =
     let
       real = [
@@ -141,6 +141,7 @@ let
         "8.9"
         "9.0"
         "9.0a"
+        "10.0"
       ];
       ptx = lists.map (x: "${x}+PTX") real;
     in
@@ -250,7 +251,7 @@ in
 buildPythonPackage rec {
   pname = "torch";
   # Don't forget to update torch-bin to the same version.
-  version = "2.5.1";
+  version = "2.6.0";
   pyproject = true;
 
   outputs = [
@@ -271,7 +272,12 @@ buildPythonPackage rec {
   };
 
   patches =
-    [ ./clang19-template-warning.patch ]
+    [
+      ./clang19-template-warning.patch
+      # fix invalid static cast in XNNPACK
+      # https://github.com/google/XNNPACK/issues/7489
+      ./xnnpack-bfloat16.patch
+    ]
     ++ lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       # Propagate CUPTI to Kineto by overriding the search path with environment variables.
@@ -308,19 +314,19 @@ buildPythonPackage rec {
     + lib.optionalString rocmSupport ''
       # https://github.com/facebookincubator/gloo/pull/297
       substituteInPlace third_party/gloo/cmake/Hipify.cmake \
-        --replace "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
+        --replace-fail "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
 
       # Replace hard-coded rocm paths
       substituteInPlace caffe2/CMakeLists.txt \
-        --replace "/opt/rocm" "${rocmtoolkit_joined}" \
-        --replace "hcc/include" "hip/include" \
-        --replace "rocblas/include" "include/rocblas" \
-        --replace "hipsparse/include" "include/hipsparse"
+        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}" \
+        --replace-fail "hcc/include" "hip/include" \
+        --replace-fail "rocblas/include" "include/rocblas" \
+        --replace-fail "hipsparse/include" "include/hipsparse"
 
       # Doesn't pick up the environment variable?
       substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
-        --replace "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}" \
-        --replace "/opt/rocm" "${rocmtoolkit_joined}"
+        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}" \
+        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}"
 
       # Strangely, this is never set in cmake
       substituteInPlace cmake/public/LoadHIP.cmake \
@@ -330,7 +336,7 @@ buildPythonPackage rec {
     # Detection of NCCL version doesn't work particularly well when using the static binary.
     + lib.optionalString cudaSupport ''
       substituteInPlace cmake/Modules/FindNCCL.cmake \
-        --replace \
+        --replace-fail \
           'message(FATAL_ERROR "Found NCCL header version and library version' \
           'message(WARNING "Found NCCL header version and library version'
     ''
@@ -455,7 +461,15 @@ buildPythonPackage rec {
       # bump, among other things.
       # Also of interest: pytorch ignores CXXFLAGS uses CFLAGS for both C and C++:
       # https://github.com/pytorch/pytorch/blob/v1.11.0/setup.py#L17
-      NIX_CFLAGS_COMPILE = "-Wno-error";
+      NIX_CFLAGS_COMPILE = toString (
+        [
+          "-Wno-error"
+        ]
+        # fix build aarch64-linux build failure with GCC14
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+          "-Wno-error=incompatible-pointer-types"
+        ]
+      );
       USE_VULKAN = setBool vulkanSupport;
     }
     // lib.optionalAttrs vulkanSupport {
@@ -499,6 +513,7 @@ buildPythonPackage rec {
         cuda_nvml_dev # <nvml.h>
         cuda_nvrtc
         cuda_nvtx # -llibNVToolsExt
+        cusparselt
         libcublas
         libcufft
         libcurand
@@ -622,11 +637,11 @@ buildPythonPackage rec {
       # Fix up library paths for split outputs
       substituteInPlace \
         $dev/share/cmake/Torch/TorchConfig.cmake \
-        --replace \''${TORCH_INSTALL_PREFIX}/lib "$lib/lib"
+        --replace-fail \''${TORCH_INSTALL_PREFIX}/lib "$lib/lib"
 
       substituteInPlace \
         $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
-        --replace \''${_IMPORT_PREFIX}/lib "$lib/lib"
+        --replace-fail \''${_IMPORT_PREFIX}/lib "$lib/lib"
 
       mkdir $lib
       mv $out/${python.sitePackages}/torch/lib $lib/lib
@@ -634,10 +649,10 @@ buildPythonPackage rec {
     ''
     + lib.optionalString rocmSupport ''
       substituteInPlace $dev/share/cmake/Tensorpipe/TensorpipeTargets-release.cmake \
-        --replace "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
+        --replace-fail "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
 
       substituteInPlace $dev/share/cmake/ATen/ATenConfig.cmake \
-        --replace "/build/source/torch/include" "$dev/include"
+        --replace-fail "/build/source/torch/include" "$dev/include"
     '';
 
   postFixup =
diff --git a/pkgs/development/python-modules/torch/prefetch.sh b/pkgs/development/python-modules/torch/prefetch.sh
index 712edbddb52e..f1457a2ac25e 100755
--- a/pkgs/development/python-modules/torch/prefetch.sh
+++ b/pkgs/development/python-modules/torch/prefetch.sh
@@ -15,14 +15,17 @@ url_and_key_list=(
   "x86_64-linux-310 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp310-cp310-linux_x86_64.whl torch-${version}-cp310-cp310-linux_x86_64.whl"
   "x86_64-linux-311 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp311-cp311-linux_x86_64.whl torch-${version}-cp311-cp311-linux_x86_64.whl"
   "x86_64-linux-312 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp312-cp312-linux_x86_64.whl torch-${version}-cp312-cp312-linux_x86_64.whl"
+  "x86_64-linux-313 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp313-cp313-linux_x86_64.whl torch-${version}-cp313-cp313-linux_x86_64.whl"
   "aarch64-darwin-39 $darwin_bucket/torch-${version}-cp39-none-macosx_11_0_arm64.whl torch-${version}-cp39-none-macosx_11_0_arm64.whl"
   "aarch64-darwin-310 $darwin_bucket/torch-${version}-cp310-none-macosx_11_0_arm64.whl torch-${version}-cp310-none-macosx_11_0_arm64.whl"
   "aarch64-darwin-311 $darwin_bucket/torch-${version}-cp311-none-macosx_11_0_arm64.whl torch-${version}-cp311-none-macosx_11_0_arm64.whl"
   "aarch64-darwin-312 $darwin_bucket/torch-${version}-cp312-none-macosx_11_0_arm64.whl torch-${version}-cp312-none-macosx_11_0_arm64.whl"
-  "aarch64-linux-39 $linux_cpu_bucket/torch-${version}-cp39-cp39-manylinux_2_17_aarch64.manylinux2014_aarch64.whl torch-${version}-cp39-cp39-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
-  "aarch64-linux-310 $linux_cpu_bucket/torch-${version}-cp310-cp310-manylinux_2_17_aarch64.manylinux2014_aarch64.whl torch-${version}-cp310-cp310-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
-  "aarch64-linux-311 $linux_cpu_bucket/torch-${version}-cp311-cp311-manylinux_2_17_aarch64.manylinux2014_aarch64.whl torch-${version}-cp311-cp311-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
-  "aarch64-linux-312 $linux_cpu_bucket/torch-${version}-cp312-cp312-manylinux_2_17_aarch64.manylinux2014_aarch64.whl torch-${version}-cp312-cp312-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
+  "aarch64-darwin-313 $darwin_bucket/torch-${version}-cp313-none-macosx_11_0_arm64.whl torch-${version}-cp313-none-macosx_11_0_arm64.whl"
+  "aarch64-linux-39 $linux_cpu_bucket/torch-${version}%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl torch-${version}-cp39-cp39-manylinux_2_28_aarch64.whl"
+  "aarch64-linux-310 $linux_cpu_bucket/torch-${version}%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl torch-${version}-cp310-cp310-manylinux_2_28_aarch64.whl"
+  "aarch64-linux-311 $linux_cpu_bucket/torch-${version}%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl torch-${version}-cp311-cp311-manylinux_2_28_aarch64.whl"
+  "aarch64-linux-312 $linux_cpu_bucket/torch-${version}%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl torch-${version}-cp312-cp312-manylinux_2_28_aarch64.whl"
+  "aarch64-linux-313 $linux_cpu_bucket/torch-${version}%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl torch-${version}-cp313-cp313-manylinux_2_28_aarch64.whl"
 )
 
 hashfile="binary-hashes-$version.nix"
diff --git a/pkgs/development/python-modules/torch/src.nix b/pkgs/development/python-modules/torch/src.nix
index 1bfb797e0693..24c39ff9e375 100644
--- a/pkgs/development/python-modules/torch/src.nix
+++ b/pkgs/development/python-modules/torch/src.nix
@@ -4,62 +4,8 @@
   fetchFromGitHub,
   runCommand,
 }:
-assert version == "2.5.1";
+assert version == "2.6.0";
 (rec {
-  src_DCGM = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "DCGM";
-    rev = "ffde4e54bc7249a6039a5e6b45b395141e1217f9";
-    hash = "sha256-jlnq25byEep7wRF3luOIGaiaYjqSVaTBx02N6gE/ox8=";
-  };
-  src_FP16 = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "FP16";
-    rev = "4dfe081cf6bcd15db339cf2680b9281b8451eeb3";
-    hash = "sha256-B27LtVnL52niaFgPW0pp5Uulub/Q3NvtSDkJNahrSBk=";
-  };
-  src_FXdiv = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "FXdiv";
-    rev = "b408327ac2a15ec3e43352421954f5b1967701d1";
-    hash = "sha256-BEjscsejYVhRxDAmah5DT3+bglp8G5wUTTYL7+HjWds=";
-  };
-  src_GSL = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "GSL";
-    rev = "6f4529395c5b7c2d661812257cd6780c67e54afa";
-    hash = "sha256-sNTDH1ohz+rcnBvA5KkarHKdRMQPW0c2LeSVPdEYx6Q=";
-  };
-  src_NNPACK = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "NNPACK";
-    rev = "c07e3a0400713d546e0dea2d5466dd22ea389c73";
-    hash = "sha256-GzF53u1ELtmEH3WbBzGBemlQhjj3EIKB+37wMtSYE2g=";
-  };
-  src_NVTX = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "NVTX";
-    rev = "e170594ac7cf1dac584da473d4ca9301087090c1";
-    hash = "sha256-n34BPxRnAW301ba1lXqSlGh7jaPqNjpp45GnJ+yDapI=";
-  };
-  src_PeachPy = fetchFromGitHub {
-    owner = "malfet";
-    repo = "PeachPy";
-    rev = "f45429b087dd7d5bc78bb40dc7cf06425c252d67";
-    hash = "sha256-eyhfnOOZPtsJwjkF6ybv3F77fyjaV6wzgu+LxadZVw0=";
-  };
-  src_VulkanMemoryAllocator = fetchFromGitHub {
-    owner = "GPUOpen-LibrariesAndSDKs";
-    repo = "VulkanMemoryAllocator";
-    rev = "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191";
-    hash = "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I=";
-  };
-  src_XNNPACK = fetchFromGitHub {
-    owner = "google";
-    repo = "XNNPACK";
-    rev = "fcbf55af6cf28a4627bcd1f703ab7ad843f0f3a2";
-    hash = "sha256-lnycZPoswZQwRWJjR4if4qp8O9KhgYNbtwjNuoem48w=";
-  };
   src_asmjit = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
@@ -72,12 +18,6 @@ assert version == "2.5.1";
     rev = "0d98dba29d66e93259db7daa53a9327df767a415";
     hash = "sha256-yUiFxi80FWBmTZgqmqTMf9oqcBeg3o4I4vKd4djyRWY=";
   };
-  src_benchmark_onnx = fetchFromGitHub {
-    owner = "google";
-    repo = "benchmark";
-    rev = "2dd015dfef425c866d9a43f2c67d8b52d709acb6";
-    hash = "sha256-pUW9YVaujs/y00/SiPqDgK4wvVsaM7QUp/65k0t7Yr0=";
-  };
   src_benchmark_opentelemetry-cpp = fetchFromGitHub {
     owner = "google";
     repo = "benchmark";
@@ -102,6 +42,12 @@ assert version == "2.5.1";
     rev = "6a00cbc4a9b8e68b71caf7f774b3f9c753ae84d5";
     hash = "sha256-IDUIuAvgCzWaHoTJUZrH15bqoVcP8bZk+Gs1Ae6/CpY=";
   };
+  src_composable_kernel = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "composable_kernel";
+    rev = "50ee4267e27b875d149e642f4cebd47be1dc3b57";
+    hash = "sha256-COkyf+FZzX6OdOPCHkP2bXsVvSXK9UR9s7RHWRtIXUE=";
+  };
   src_cpp-httplib = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
@@ -117,8 +63,8 @@ assert version == "2.5.1";
   src_cpuinfo = fetchFromGitHub {
     owner = "pytorch";
     repo = "cpuinfo";
-    rev = "094fc30b9256f54dad5ad23bcbfb5de74781422f";
-    hash = "sha256-JbIEQ6jFprbMpeH8IBhuRo3VXxo8a32lmT4yfxSIEj0=";
+    rev = "1e83a2fdd3102f65c6f1fb602c1b320486218a99";
+    hash = "sha256-28cFACca+NYE8oKlP5aWXNCLeEjhWqJ6gRnFI+VxDvg=";
   };
   src_cpuinfo_fbgemm = fetchFromGitHub {
     owner = "pytorch";
@@ -129,8 +75,8 @@ assert version == "2.5.1";
   src_cudnn-frontend = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
-    rev = "2533f5e5c1877fd76266133c1479ef1643ce3a8b";
-    hash = "sha256-z9HH/ZEPv+Nf0eB0npjJiakjXx6cwoesKKnYNS1r9TE=";
+    rev = "936021bfed8c91dc416af1588b2c4eca631a9e45";
+    hash = "sha256-hKqIWGxVco1qkKxDZjc+pUisIcYJwFjZobJZg1WgDvY=";
   };
   src_cutlass = fetchFromGitHub {
     owner = "NVIDIA";
@@ -144,6 +90,12 @@ assert version == "2.5.1";
     rev = "fc9ebc645b63f3a6bc80aaefde5c063fb72110d6";
     hash = "sha256-e2SwXNNwjl/1fV64b+mOJvwGDYeO1LFcqZGbNten37U=";
   };
+  src_DCGM = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "DCGM";
+    rev = "ffde4e54bc7249a6039a5e6b45b395141e1217f9";
+    hash = "sha256-jlnq25byEep7wRF3luOIGaiaYjqSVaTBx02N6gE/ox8=";
+  };
   src_dynolog = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "dynolog";
@@ -193,6 +145,18 @@ assert version == "2.5.1";
     rev = "0041a40c1350ba702d475b9c4ad62da77caea164";
     hash = "sha256-PtzSB2mekUT7bjhXC/+F5UpSUvcdIkXTWnIz+jkAUuU=";
   };
+  src_FP16 = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "FP16";
+    rev = "4dfe081cf6bcd15db339cf2680b9281b8451eeb3";
+    hash = "sha256-B27LtVnL52niaFgPW0pp5Uulub/Q3NvtSDkJNahrSBk=";
+  };
+  src_FXdiv = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "FXdiv";
+    rev = "b408327ac2a15ec3e43352421954f5b1967701d1";
+    hash = "sha256-BEjscsejYVhRxDAmah5DT3+bglp8G5wUTTYL7+HjWds=";
+  };
   src_gemmlowp = fetchFromGitHub {
     owner = "google";
     repo = "gemmlowp";
@@ -226,8 +190,8 @@ assert version == "2.5.1";
   src_googletest = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
-    rev = "e2239ee6043f73722e7aa812a459f54a28552929";
-    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
+    rev = "b514bdc898e2951020cbdca1304b75f5950d1f59";
+    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
   };
   src_googletest_dynolog = fetchFromGitHub {
     owner = "google";
@@ -253,6 +217,12 @@ assert version == "2.5.1";
     rev = "b796f7d44681514f58a683a3a71ff17c94edb0c1";
     hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
   };
+  src_googletest_prometheus-cpp = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "e2239ee6043f73722e7aa812a459f54a28552929";
+    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
+  };
   src_googletest_protobuf = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
@@ -265,6 +235,12 @@ assert version == "2.5.1";
     rev = "aee0f9d9b5b87796ee8a0ab26b7587ec30e8858e";
     hash = "sha256-L2HR+QTQmagk92JiuW3TRx47so33xQvewdeYL1ipUPs=";
   };
+  src_GSL = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "GSL";
+    rev = "6f4529395c5b7c2d661812257cd6780c67e54afa";
+    hash = "sha256-sNTDH1ohz+rcnBvA5KkarHKdRMQPW0c2LeSVPdEYx6Q=";
+  };
   src_hipify_torch = fetchFromGitHub {
     owner = "ROCmSoftwarePlatform";
     repo = "hipify_torch";
@@ -274,8 +250,8 @@ assert version == "2.5.1";
   src_ideep = fetchFromGitHub {
     owner = "intel";
     repo = "ideep";
-    rev = "41d636c2bbcea6bff0faf97cdb65a48cdde987af";
-    hash = "sha256-i4MK6zTScB0healwSoTNBP+UY2dHUfyyDUfBhDDSBCc=";
+    rev = "c7ccd5bdbe5434ba156f4e856dcef0601637334b";
+    hash = "sha256-/u3wJQl49tBw/QNVDBXL+eNSRCuvltso7g1+siIhlXM=";
   };
   src_ittapi = fetchFromGitHub {
     owner = "intel";
@@ -304,8 +280,8 @@ assert version == "2.5.1";
   src_kineto = fetchFromGitHub {
     owner = "pytorch";
     repo = "kineto";
-    rev = "d9753139d181b9ff42872465aac0e5d3018be415";
-    hash = "sha256-m1Uul9HKZLAiST7GQmvd9+9ziJSU+9Hjq8D24KiAyto=";
+    rev = "338140f58a28d599da3434ced4fd2d75dd1a213d";
+    hash = "sha256-ydHUYB2m7dbbqBtLordZUCraewU0Q4m/ohBXNKtqHnw=";
   };
   src_libnop = fetchFromGitHub {
     owner = "google";
@@ -337,11 +313,23 @@ assert version == "2.5.1";
     rev = "ab2b89c4c339bd7f816fbc114a4b05d386b66290";
     hash = "sha256-IF2tILwW8XnzSmfn7N1CO7jXL95gUp02guIW5n1eaig=";
   };
+  src_NNPACK = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "NNPACK";
+    rev = "c07e3a0400713d546e0dea2d5466dd22ea389c73";
+    hash = "sha256-GzF53u1ELtmEH3WbBzGBemlQhjj3EIKB+37wMtSYE2g=";
+  };
+  src_NVTX = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "NVTX";
+    rev = "e170594ac7cf1dac584da473d4ca9301087090c1";
+    hash = "sha256-n34BPxRnAW301ba1lXqSlGh7jaPqNjpp45GnJ+yDapI=";
+  };
   src_onnx = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
-    rev = "3bf92c03a9f27eba3bda1e5b9e63ea20ec213557";
-    hash = "sha256-JmxnsHRrzj2QzPz3Yndw0MmgZJ8MDYxHjuQ7PQkQsDg=";
+    rev = "b8baa8446686496da4cc8fda09f2b6fe65c2a02c";
+    hash = "sha256-9oORW0YlQ6SphqfbjcYb0dTlHc+1gzy9quH/Lj6By8Q=";
   };
   src_opentelemetry-cpp = fetchFromGitHub {
     owner = "open-telemetry";
@@ -361,6 +349,12 @@ assert version == "2.5.1";
     rev = "06b57f48ded1fa3bdd3d4346f6ef29e40e08eaf5";
     hash = "sha256-XlQi26ynXKDwA86DwsDw+hhKR8bcdnrtFH1CpAzVlLs=";
   };
+  src_PeachPy = fetchFromGitHub {
+    owner = "malfet";
+    repo = "PeachPy";
+    rev = "f45429b087dd7d5bc78bb40dc7cf06425c252d67";
+    hash = "sha256-eyhfnOOZPtsJwjkF6ybv3F77fyjaV6wzgu+LxadZVw0=";
+  };
   src_pfs = fetchFromGitHub {
     owner = "dtrugman";
     repo = "pfs";
@@ -392,22 +386,22 @@ assert version == "2.5.1";
     hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
   };
   src_pthreadpool = fetchFromGitHub {
-    owner = "Maratyszcza";
+    owner = "google";
     repo = "pthreadpool";
-    rev = "4fe0e1e183925bf8cfa6aae24237e724a96479b8";
-    hash = "sha256-R4YmNzWEELSkAws/ejmNVxqXDTJwcqjLU/o/HvgRn2E=";
+    rev = "b92447772365661680f486e39a91dfe6675adafc";
+    hash = "sha256-lRY+5sYv/KOuVngsrODRa4/yj1CDmZBW2HuKEbjsY+0=";
   };
   src_pybind11 = fetchFromGitHub {
     owner = "pybind";
     repo = "pybind11";
-    rev = "7c33cdc2d39c7b99a122579f53bc94c8eb3332ff";
-    hash = "sha256-cpxhrTFihA+gWmX62a+EQF3lccUyvu+d1MU2IC/CN6Q=";
+    rev = "a2e59f0e7065404b44dfe92a28aca47ba1378dc4";
+    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
   };
   src_pybind11_onnx = fetchFromGitHub {
     owner = "pybind";
     repo = "pybind11";
-    rev = "5b0a6fc2017fcc176545afe3e09c9f9885283242";
-    hash = "sha256-n7nLEG2+sSR9wnxM+C8FWc2B+Mx74Pan1+IQf+h2bGU=";
+    rev = "3e9dfa2866941655c56877882565e7577de6fc7b";
+    hash = "sha256-DVkI5NxM5uME9m3PFYVpJOOa2j+yjL6AJn76fCTv2nE=";
   };
   src_pybind11_tensorpipe = fetchFromGitHub {
     owner = "pybind";
@@ -418,8 +412,8 @@ assert version == "2.5.1";
   src_pytorch = fetchFromGitHub {
     owner = "pytorch";
     repo = "pytorch";
-    rev = "v2.5.1";
-    hash = "sha256-GknW0DZAx2at+SwjKm2HrjCPuvaeXXm1PD7Vep/aTBQ=";
+    rev = "v2.6.0";
+    hash = "sha256-X58OPtnPplEFtzOrQzyYRwdTmaoWEOGWWF5v6y+vaWo=";
   };
   src_sleef = fetchFromGitHub {
     owner = "shibatch";
@@ -439,22 +433,25 @@ assert version == "2.5.1";
     rev = "8eb57355a4ffb410a2e94c07b4dca2dffbee8e50";
     hash = "sha256-u+4vyOphnowoaZgfkCbzF7Q4tuz2GN1bHylaKw352Lc=";
   };
-  src_DCGM_recursive = src_DCGM;
-  src_FP16_recursive = src_FP16;
-  src_FXdiv_recursive = src_FXdiv;
-  src_GSL_recursive = src_GSL;
-  src_NNPACK_recursive = src_NNPACK;
-  src_NVTX_recursive = src_NVTX;
-  src_PeachPy_recursive = src_PeachPy;
-  src_VulkanMemoryAllocator_recursive = src_VulkanMemoryAllocator;
-  src_XNNPACK_recursive = src_XNNPACK;
+  src_VulkanMemoryAllocator = fetchFromGitHub {
+    owner = "GPUOpen-LibrariesAndSDKs";
+    repo = "VulkanMemoryAllocator";
+    rev = "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191";
+    hash = "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I=";
+  };
+  src_XNNPACK = fetchFromGitHub {
+    owner = "google";
+    repo = "XNNPACK";
+    rev = "4ea82e595b36106653175dcb04b2aa532660d0d8";
+    hash = "sha256-5IubxhCW5E6xzrOLfJzWPrPeftaxXApTx09p6B3NPgo=";
+  };
   src_asmjit_recursive = src_asmjit;
   src_benchmark_recursive = src_benchmark;
-  src_benchmark_onnx_recursive = src_benchmark_onnx;
   src_benchmark_opentelemetry-cpp_recursive = src_benchmark_opentelemetry-cpp;
   src_benchmark_protobuf_recursive = src_benchmark_protobuf;
   src_civetweb_recursive = src_civetweb;
   src_clang-cindex-python3_recursive = src_clang-cindex-python3;
+  src_composable_kernel_recursive = src_composable_kernel;
   src_cpp-httplib_recursive = src_cpp-httplib;
   src_cpr_recursive = src_cpr;
   src_cpuinfo_recursive = src_cpuinfo;
@@ -462,12 +459,13 @@ assert version == "2.5.1";
   src_cudnn-frontend_recursive = src_cudnn-frontend;
   src_cutlass_recursive = src_cutlass;
   src_cutlass_fbgemm_recursive = src_cutlass_fbgemm;
+  src_DCGM_recursive = src_DCGM;
   src_dynolog_recursive = runCommand "dynolog" { } ''
     cp -r ${src_dynolog} $out
-    chmod u+w $out/third_party/DCGM
-    cp -r ${src_DCGM_recursive}/* $out/third_party/DCGM
     chmod u+w $out/third_party/cpr
     cp -r ${src_cpr_recursive}/* $out/third_party/cpr
+    chmod u+w $out/third_party/DCGM
+    cp -r ${src_DCGM_recursive}/* $out/third_party/DCGM
     chmod u+w $out/third_party/fmt
     cp -r ${src_fmt_dynolog_recursive}/* $out/third_party/fmt
     chmod u+w $out/third_party/gflags
@@ -500,6 +498,8 @@ assert version == "2.5.1";
   src_fmt_recursive = src_fmt;
   src_fmt_dynolog_recursive = src_fmt_dynolog;
   src_fmt_kineto_recursive = src_fmt_kineto;
+  src_FP16_recursive = src_FP16;
+  src_FXdiv_recursive = src_FXdiv;
   src_gemmlowp_recursive = src_gemmlowp;
   src_gflags_recursive = runCommand "gflags" { } ''
     cp -r ${src_gflags} $out
@@ -514,8 +514,10 @@ assert version == "2.5.1";
   src_googletest_fbgemm_recursive = src_googletest_fbgemm;
   src_googletest_kineto_recursive = src_googletest_kineto;
   src_googletest_opentelemetry-cpp_recursive = src_googletest_opentelemetry-cpp;
+  src_googletest_prometheus-cpp_recursive = src_googletest_prometheus-cpp;
   src_googletest_protobuf_recursive = src_googletest_protobuf;
   src_googletest_tensorpipe_recursive = src_googletest_tensorpipe;
+  src_GSL_recursive = src_GSL;
   src_hipify_torch_recursive = src_hipify_torch;
   src_ideep_recursive = runCommand "ideep" { } ''
     cp -r ${src_ideep} $out
@@ -540,10 +542,10 @@ assert version == "2.5.1";
   src_mimalloc_recursive = src_mimalloc;
   src_mkl-dnn_recursive = src_mkl-dnn;
   src_nccl_recursive = src_nccl;
+  src_NNPACK_recursive = src_NNPACK;
+  src_NVTX_recursive = src_NVTX;
   src_onnx_recursive = runCommand "onnx" { } ''
     cp -r ${src_onnx} $out
-    chmod u+w $out/third_party/benchmark
-    cp -r ${src_benchmark_onnx_recursive}/* $out/third_party/benchmark
     chmod u+w $out/third_party/pybind11
     cp -r ${src_pybind11_onnx_recursive}/* $out/third_party/pybind11
   '';
@@ -568,6 +570,7 @@ assert version == "2.5.1";
   '';
   src_opentelemetry-proto_recursive = src_opentelemetry-proto;
   src_opentracing-cpp_recursive = src_opentracing-cpp;
+  src_PeachPy_recursive = src_PeachPy;
   src_pfs_recursive = src_pfs;
   src_pocketfft_recursive = src_pocketfft;
   src_prometheus-cpp_recursive = runCommand "prometheus-cpp" { } ''
@@ -575,7 +578,7 @@ assert version == "2.5.1";
     chmod u+w $out/3rdparty/civetweb
     cp -r ${src_civetweb_recursive}/* $out/3rdparty/civetweb
     chmod u+w $out/3rdparty/googletest
-    cp -r ${src_googletest_recursive}/* $out/3rdparty/googletest
+    cp -r ${src_googletest_prometheus-cpp_recursive}/* $out/3rdparty/googletest
   '';
   src_protobuf_recursive = runCommand "protobuf" { } ''
     cp -r ${src_protobuf} $out
@@ -597,20 +600,10 @@ assert version == "2.5.1";
     cp -r ${src_pytorch} $out
     chmod u+w $out/android/libs/fbjni
     cp -r ${src_fbjni_recursive}/* $out/android/libs/fbjni
-    chmod u+w $out/third_party/FP16
-    cp -r ${src_FP16_recursive}/* $out/third_party/FP16
-    chmod u+w $out/third_party/FXdiv
-    cp -r ${src_FXdiv_recursive}/* $out/third_party/FXdiv
-    chmod u+w $out/third_party/NNPACK
-    cp -r ${src_NNPACK_recursive}/* $out/third_party/NNPACK
-    chmod u+w $out/third_party/NVTX
-    cp -r ${src_NVTX_recursive}/* $out/third_party/NVTX
-    chmod u+w $out/third_party/VulkanMemoryAllocator
-    cp -r ${src_VulkanMemoryAllocator_recursive}/* $out/third_party/VulkanMemoryAllocator
-    chmod u+w $out/third_party/XNNPACK
-    cp -r ${src_XNNPACK_recursive}/* $out/third_party/XNNPACK
     chmod u+w $out/third_party/benchmark
     cp -r ${src_benchmark_recursive}/* $out/third_party/benchmark
+    chmod u+w $out/third_party/composable_kernel
+    cp -r ${src_composable_kernel_recursive}/* $out/third_party/composable_kernel
     chmod u+w $out/third_party/cpp-httplib
     cp -r ${src_cpp-httplib_recursive}/* $out/third_party/cpp-httplib
     chmod u+w $out/third_party/cpuinfo
@@ -627,6 +620,10 @@ assert version == "2.5.1";
     cp -r ${src_flatbuffers_recursive}/* $out/third_party/flatbuffers
     chmod u+w $out/third_party/fmt
     cp -r ${src_fmt_recursive}/* $out/third_party/fmt
+    chmod u+w $out/third_party/FP16
+    cp -r ${src_FP16_recursive}/* $out/third_party/FP16
+    chmod u+w $out/third_party/FXdiv
+    cp -r ${src_FXdiv_recursive}/* $out/third_party/FXdiv
     chmod u+w $out/third_party/gemmlowp/gemmlowp
     cp -r ${src_gemmlowp_recursive}/* $out/third_party/gemmlowp/gemmlowp
     chmod u+w $out/third_party/gloo
@@ -645,6 +642,10 @@ assert version == "2.5.1";
     cp -r ${src_nccl_recursive}/* $out/third_party/nccl/nccl
     chmod u+w $out/third_party/nlohmann
     cp -r ${src_json_recursive}/* $out/third_party/nlohmann
+    chmod u+w $out/third_party/NNPACK
+    cp -r ${src_NNPACK_recursive}/* $out/third_party/NNPACK
+    chmod u+w $out/third_party/NVTX
+    cp -r ${src_NVTX_recursive}/* $out/third_party/NVTX
     chmod u+w $out/third_party/onnx
     cp -r ${src_onnx_recursive}/* $out/third_party/onnx
     chmod u+w $out/third_party/opentelemetry-cpp
@@ -665,6 +666,10 @@ assert version == "2.5.1";
     cp -r ${src_sleef_recursive}/* $out/third_party/sleef
     chmod u+w $out/third_party/tensorpipe
     cp -r ${src_tensorpipe_recursive}/* $out/third_party/tensorpipe
+    chmod u+w $out/third_party/VulkanMemoryAllocator
+    cp -r ${src_VulkanMemoryAllocator_recursive}/* $out/third_party/VulkanMemoryAllocator
+    chmod u+w $out/third_party/XNNPACK
+    cp -r ${src_XNNPACK_recursive}/* $out/third_party/XNNPACK
   '';
   src_sleef_recursive = src_sleef;
   src_tensorpipe_recursive = runCommand "tensorpipe" { } ''
@@ -679,5 +684,7 @@ assert version == "2.5.1";
     cp -r ${src_pybind11_tensorpipe_recursive}/* $out/third_party/pybind11
   '';
   src_vcpkg_recursive = src_vcpkg;
+  src_VulkanMemoryAllocator_recursive = src_VulkanMemoryAllocator;
+  src_XNNPACK_recursive = src_XNNPACK;
 }).src_pytorch_recursive
 # Update using: unroll-src [version]
diff --git a/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch b/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch
new file mode 100644
index 000000000000..7788b7723c9d
--- /dev/null
+++ b/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch
@@ -0,0 +1,21 @@
+diff --git a/third_party/XNNPACK/src/reference/unary-elementwise.cc b/third_party/XNNPACK/src/reference/unary-elementwise.cc
+index bd95ded6c..da892d8be 100644
+--- a/third_party/XNNPACK/src/reference/unary-elementwise.cc
++++ b/third_party/XNNPACK/src/reference/unary-elementwise.cc
+@@ -127,6 +127,16 @@ struct ConvertOp {
+   }
+ };
+ 
++#ifdef XNN_HAVE_FLOAT16
++template <>
++struct ConvertOp<xnn_bfloat16, _Float16> {
++  explicit ConvertOp(const xnn_unary_uparams*) {}
++  _Float16 operator()(xnn_bfloat16 x) const {
++    return static_cast<_Float16>(static_cast<float>(x));
++  }
++};
++#endif
++
+ template <typename TIn, typename TOut>
+ const xnn_unary_elementwise_config* get_convert_config(
+     std::true_type /*input_quantized*/, std::true_type /*output_quantized*/) {
