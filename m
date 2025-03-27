From: "Leif Huhn" <lb.github@lisbethmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Fix vllm. Very preliminary.
Date: Thu, 27 Mar 2025 23:56:45 +0000
Message-ID: <393864.patch.068f4a5588ed@nixpkgs.nixlore.dev>
In-Reply-To: <393864@nixpkgs.nixlore.dev>
References: <393864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393864/commits/068f4a5588edf736d5b2571e47aa4123c5aa7a8e
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vllm/default.nix           | 131 +++++++++++++++---
 .../python-modules/xgrammar/default.nix       |   4 +-
 2 files changed, 114 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 9261ba0ef101..4b5e208f7d57 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -57,6 +57,14 @@
   blake3,
   depyf,
   opencv-python-headless,
+  python-multipart,
+
+  awscli,
+  boto3,
+  botocore,
+  peft,
+  pytest-asyncio,
+  #tensorizer,
 
   config,
 
@@ -79,6 +87,45 @@ let
   shouldUsePkg =
     pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
 
+  rocmtoolkit_joined = symlinkJoin {
+    name = "rocm-merged";
+
+    paths = with rocmPackages; [
+      rocm-core
+      clr
+      rccl
+      miopen
+      aotriton
+      rocrand
+      rocblas
+      rocsparse
+      hipsparse
+      rocthrust
+      rocprim
+      hipcub
+      roctracer
+      rocfft
+      rocsolver
+      hipfft
+      hiprand
+      hipsolver
+      hipblas-common
+      hipblas
+      hipblaslt
+      rocminfo
+      rocm-comgr
+      rocm-device-libs
+      rocm-runtime
+      clr.icd
+      hipify
+    ];
+
+    # Fix `setuptools` not being found
+    postBuild = ''
+      rm -rf $out/nix-support
+    '';
+  };
+
   # see CMakeLists.txt, grepping for GIT_TAG near cutlass
   # https://github.com/vllm-project/vllm/blob/${version}/CMakeLists.txt
   cutlass = fetchFromGitHub {
@@ -197,7 +244,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.7.3";
+  version = "0.6.6";
   pyproject = true;
 
   stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
@@ -206,24 +253,62 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-gudlikAjwZNkniKRPJYm7beoti8eHp5LaRV2/UNEibo=";
+    hash = "sha256-PVuMu/w2WFpZoNw/3oklV/MPypFbk5phqKU6jSPyDl4="; # 0.6.6
   };
 
   patches = [
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
-    ./0003-propagate-pythonpath.patch
-    ./0004-drop-lsmod.patch
+    #./0003-propagate-pythonpath.patch
+    #./0004-drop-lsmod.patch
   ];
 
   # Ignore the python version check because it hard-codes minor versions and
   # lags behind `ray`'s python interpreter support
   postPatch =
     ''
+      substituteInPlace csrc/quantization/compressed_tensors/int8_quant_kernels.cu \
+        --replace-fail \
+        'dst = std::clamp(dst, i8_min, i8_max);' \
+        'dst = (dst < i8_min) ? i8_min : (dst > i8_max) ? i8_max : dst;' \
+        --replace-fail \
+        'int32_t dst = std::clamp(x, i8_min, i8_max);' \
+        'int32_t dst = (x < i8_min) ? i8_min : (x > i8_max) ? i8_max : x;'
+
+
+      substituteInPlace csrc/quantization/fused_kernels/quant_conversions.cuh \
+        --replace-fail \
+        'dst = std::clamp(dst, i8_min, i8_max);' \
+        'dst = (dst < i8_min) ? i8_min : (dst > i8_max) ? i8_max : dst;'
+
+      substituteInPlace cmake/utils.cmake \
+        --replace-fail \
+        'COMMAND ''${CMAKE_SOURCE_DIR}/cmake/hipify.py' \
+        'COMMAND python ''${CMAKE_SOURCE_DIR}/cmake/hipify.py' \
+
       substituteInPlace CMakeLists.txt \
         --replace-fail \
           'set(PYTHON_SUPPORTED_VERSIONS' \
           'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
 
+      # Here I just took some random comment and added the line I want.
+      # This really needs to be a patch.
+      # I have _no_ idea how vllm builds on FHS systems. I don't see how torch
+      # causes vllm to find HIP. Let's just tell cmake to find HIP.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          '# Forward the non-CUDA device extensions to external CMake scripts.' \
+          'find_package(HIP REQUIRED)'
+
+      substituteInPlace setup.py \
+        --replace-fail \
+        'and torch.version.hip is not None' \
+        ' '
+
+      substituteInPlace setup.py \
+        --replace-fail \
+        'hipcc_version = get_hipcc_rocm_version()' \
+        'hipcc_version = "0.0"'
+
       # Relax torch dependency manually because the nonstandard requirements format
       # is not caught by pythonRelaxDeps
       substituteInPlace requirements*.txt pyproject.toml \
@@ -243,9 +328,7 @@ buildPythonPackage rec {
       pythonRelaxDepsHook
       which
     ]
-    ++ lib.optionals rocmSupport [
-      rocmPackages.hipcc
-    ]
+    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
       autoAddDriverRunpath
@@ -277,16 +360,7 @@ buildPythonPackage rec {
         libcufile
       ])
     )
-    ++ (lib.optionals rocmSupport (
-      with rocmPackages;
-      [
-        clr
-        rocthrust
-        rocprim
-        hipsparse
-        hipblas
-      ]
-    ));
+    ++ (lib.optionals rocmSupport [ rocmtoolkit_joined ]);
 
   dependencies =
     [
@@ -325,6 +399,14 @@ buildPythonPackage rec {
       xformers
       xgrammar
       numba
+      python-multipart
+
+      awscli
+      boto3
+      botocore
+      peft
+      pytest-asyncio
+      #tensorizer
     ]
     ++ uvicorn.optional-dependencies.standard
     ++ aioprometheus.optional-dependencies.starlette
@@ -339,6 +421,13 @@ buildPythonPackage rec {
       (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}")
       (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" "${lib.getDev vllm-flash-attn}")
     ]
+    ++ lib.optionals rocmSupport [
+      (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${rocmPackages.clr.hipClangPath}/clang++")
+      # TODO: this should become `clr.gpuTargets` in the future.
+      #(lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" rocmPackages.rocblas.amdgpu_targets)
+      (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" "gfx1100")
+      (lib.cmakeFeature "AMDGPU_TARGETS" "gfx1100")
+    ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" "${gpuTargetString}")
       (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" "${cudaPackages.cudaFlags.cmakeCudaArchitecturesString
@@ -363,8 +452,10 @@ buildPythonPackage rec {
     // lib.optionalAttrs rocmSupport {
       VLLM_TARGET_DEVICE = "rocm";
       # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
-      PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
-      ROCM_HOME = "${rocmPackages.clr}";
+      #PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
+      PYTORCH_ROCM_ARCH = "gfx1100";
+      ROCM_PATH = "${rocmtoolkit_joined}";
+      ROCM_HOME = "${rocmtoolkit_joined}";
     }
     // lib.optionalAttrs cpuSupport {
       VLLM_TARGET_DEVICE = "cpu";
@@ -378,6 +469,8 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = true;
 
+  # The runtime check is checking for tensorizer, which isn't packages, AFAIK.
+  dontCheckRuntimeDeps = true;
   pythonImportsCheck = [ "vllm" ];
 
   # updates the cutlass fetcher instead
diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index d97fac3743e3..644526c0ca63 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -16,7 +16,7 @@
   tiktoken,
   torch,
   transformers,
-  triton,
+  rocmPackages,
 
   # tests
   pytestCheckHook,
@@ -53,7 +53,7 @@ buildPythonPackage rec {
       transformers
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-      triton
+      rocmPackages.triton
     ];
 
   nativeCheckInputs = [
