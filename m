From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vllm: 0.6.2 -> 0.6.4
Date: Wed, 27 Nov 2024 16:11:04 +0000
Message-ID: <359609.patch.f0002f53b015@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609/commits/f0002f53b0154bc9a465d1816faf4884555d7046
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also reworks how target selection is handled.
---
 .../vllm/0003-propagate-pythonpath.patch      |  12 ++
 .../python-modules/vllm/0004-drop-lsmod.patch |  28 +++
 .../python-modules/vllm/default.nix           | 175 ++++++++++++------
 3 files changed, 162 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
 create mode 100644 pkgs/development/python-modules/vllm/0004-drop-lsmod.patch

diff --git a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
new file mode 100644
index 000000000000..9edf6021f5d4
--- /dev/null
+++ b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
@@ -0,0 +1,12 @@
+diff --git a/vllm/model_executor/models/registry.py b/vllm/model_executor/models/registry.py
+index f5a02a5b..e830f987 100644
+--- a/vllm/model_executor/models/registry.py
++++ b/vllm/model_executor/models/registry.py
+@@ -482,6 +482,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
+         returned = subprocess.run(
+             [sys.executable, "-m", "vllm.model_executor.models.registry"],
+             input=input_bytes,
++            env={'PYTHONPATH': ':'.join(sys.path)},
+             capture_output=True)
+ 
+         # check if the subprocess is successful
diff --git a/pkgs/development/python-modules/vllm/0004-drop-lsmod.patch b/pkgs/development/python-modules/vllm/0004-drop-lsmod.patch
new file mode 100644
index 000000000000..7cfb6ce070e4
--- /dev/null
+++ b/pkgs/development/python-modules/vllm/0004-drop-lsmod.patch
@@ -0,0 +1,28 @@
+commit bdaf607ea3cad3aa6188f4f15d9aff7132e5ef73
+Author: Ben Gamari <ben@smart-cactus.org>
+Date:   Wed Nov 27 14:56:15 2024 -0500
+
+    Drop use of lsmod
+
+diff --git a/setup.py b/setup.py
+index b9365898..20d96409 100644
+--- a/setup.py
++++ b/setup.py
+@@ -254,16 +254,7 @@ def _is_hpu() -> bool:
+     try:
+         subprocess.run(["hl-smi"], capture_output=True, check=True)
+     except (FileNotFoundError, PermissionError, subprocess.CalledProcessError):
+-        if not os.path.exists('/dev/accel/accel0') and not os.path.exists(
+-                '/dev/accel/accel_controlD0'):
+-            # last resort...
+-            try:
+-                output = subprocess.check_output(
+-                    'lsmod | grep habanalabs | wc -l', shell=True)
+-                is_hpu_available = int(output) > 0
+-            except (ValueError, FileNotFoundError, PermissionError,
+-                    subprocess.CalledProcessError):
+-                is_hpu_available = False
++        is_hpu_available = False
+     return is_hpu_available or VLLM_TARGET_DEVICE == "hpu"
+ 
+ 
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 0d554e5a5491..380bb6c53711 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -5,17 +5,25 @@
   buildPythonPackage,
   pythonRelaxDepsHook,
   fetchFromGitHub,
+  einops,
+  gguf,
   which,
   ninja,
+  numactl,
   cmake,
+  mistral-common,
+  msgspec,
   packaging,
   setuptools,
+  setuptools-scm,
   torch,
   outlines,
   wheel,
   psutil,
+  compressed-tensors,
   ray,
   pandas,
+  partial-json-parser,
   pyarrow,
   sentencepiece,
   numpy,
@@ -30,49 +38,128 @@
   pyzmq,
   tiktoken,
   torchvision,
+  torch-tb-profiler, # for kineto
   py-cpuinfo,
   lm-format-enforcer,
   prometheus-fastapi-instrumentator,
   cupy,
   writeShellScript,
 
-  config,
-
-  cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
-
-  # Has to be either rocm or cuda, default to the free one
-  rocmSupport ? !config.cudaSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
+  config,
 }@args:
 
 let
   cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
-    rev = "refs/tags/v3.5.0";
-    sha256 = "sha256-D/s7eYsa5l/mfx73tE4mnFcTQdYqGmXa9d9TCryw4e4=";
+    rev = "refs/tags/v3.5.1";
+    sha256 = "sha256-sTGYN+bjtEqQ7Ootr/wvx3P9f8MCDSSj3qyCWjfdLEA=";
+  };
+
+  # See vllm/cmake/cpu_extension.cmake
+  onednn = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "onednn";
+    rev = "refs/tags/v3.6";
+    sha256 = "sha256-x8tm+zXrHifbiealz8iUE+LtWyQHj4DgHpxLdfOairg=";
   };
+
+  # See CMakeLists.txt, grepping for vllm-flash-attn
+  vllm-flash-attn = fetchFromGitHub {
+    owner = "vllm-project";
+    repo = "flash-attention";
+    rev = "5259c586c403a4e4d8bf69973c159b40cc346fb9";
+    sha256 = "sha256-8ceXZ4/Hudz21IOlBVMtCWGMNHfe4YHwtGRBb9LCUY8=";
+    fetchSubmodules = true;
+  };
+
 in
+let
+  target = if config.cudaSupport then "cuda" else if config.rocmSupport then "rocm" else "cpu";
+
+  validTargets = {
+    cpu = {
+      buildInputs = [
+        torch-tb-profiler # for kineto
+      ];
+      dependencies = [
+        torch-tb-profiler # for kineto
+      ];
+      env = { };
+      nativeBuildInputs = [ ];
+      cmakeFlags = [
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONEDNN" "${lib.getDev onednn}")
+      ];
+    };
+
+    cuda = {
+      buildInputs = with cudaPackages; [
+        cuda_cudart # cuda_runtime.h, -lcudart
+        cuda_cccl
+        libcusparse # cusparse.h
+        libcusolver # cusolverDn.h
+        cuda_nvtx
+        libcublas
+      ];
+      dependencies = [
+        cupy
+        pynvml
+      ];
+      env = {
+        CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
+      };
+      nativeBuildInputs = with cudaPackages; [
+        cuda_nvcc
+      ];
+      cmakeFlags = [
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}")
+        (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" "${lib.getDev vllm-flash-attn}")
+      ];
+    };
+
+    rocm = {
+      buildInputs = with rocmPackages; [
+        clr
+        rocthrust
+        rocprim
+        hipsparse
+        hipblas
+      ];
+      dependencies = [ ];
+      env = {
+        # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
+        PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
+        ROCM_HOME = "${rocmPackages.clr}";
+      };
+      nativeBuildInputs = [ rocmPackages.hipcc ];
+      cmakeFlags = [ ];
+    };
+  };
+in
+assert (validTargets.${target} ? null) != null;
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.6.2";
+  version = "0.6.4";
   pyproject = true;
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
+  stdenv = if target == "cuda" then cudaPackages.backendStdenv else args.stdenv;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-zUkqAPPhDRdN9rDQ2biCl1B+trV0xIHXub++v9zsQGo=";
+    hash = "sha256-6DbUAw+yp5bImyq2Acxeio7BPmwwkDYdYQhNMUX5cAY=";
   };
 
   patches = [
     ./0001-setup.py-don-t-ask-for-hipcc-version.patch
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
+    ./0003-propagate-pythonpath.patch
+    ./0004-drop-lsmod.patch
   ];
 
   # Ignore the python version check because it hard-codes minor versions and
@@ -89,47 +176,35 @@ buildPythonPackage rec {
     ninja
     pythonRelaxDepsHook
     which
-  ] ++ lib.optionals rocmSupport [ rocmPackages.hipcc ];
+  ] ++ validTargets.${target}.nativeBuildInputs;
 
   build-system = [
     packaging
     setuptools
+    setuptools-scm
     wheel
   ];
 
-  buildInputs =
-    (lib.optionals cudaSupport (
-      with cudaPackages;
-      [
-        cuda_cudart # cuda_runtime.h, -lcudart
-        cuda_cccl
-        libcusparse # cusparse.h
-        libcusolver # cusolverDn.h
-        cuda_nvcc
-        cuda_nvtx
-        libcublas
-      ]
-    ))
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
+  buildInputs = validTargets.${target}.buildInputs ++ [
+    numactl
+  ];
 
   dependencies =
-    [
+    validTargets.${target}.dependencies
+    ++ [
       aioprometheus
+      compressed-tensors
+      einops
       fastapi
+      gguf
       lm-format-enforcer
+      mistral-common
+      msgspec
       numpy
       openai
       outlines
       pandas
+      partial-json-parser
       prometheus-fastapi-instrumentator
       psutil
       py-cpuinfo
@@ -146,22 +221,19 @@ buildPythonPackage rec {
       xformers
     ]
     ++ uvicorn.optional-dependencies.standard
-    ++ aioprometheus.optional-dependencies.starlette
-    ++ lib.optionals cudaSupport [
-      cupy
-      pynvml
-    ];
+    ++ aioprometheus.optional-dependencies.starlette;
 
   dontUseCmakeConfigure = true;
-  cmakeFlags = [ (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}") ];
-
-  env =
-    lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; }
-    // lib.optionalAttrs rocmSupport {
-      # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
-      PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
-      ROCM_HOME = "${rocmPackages.clr}";
-    };
+  cmakeFlags = validTargets.${target}.cmakeFlags;
+  dontCheckRuntimeDeps = true;
+  postConfigure = ''
+    # Referred to by setup.py
+    export MAX_JOBS=$NIX_BUILD_CORES
+  '';
+
+  env = {
+    VLLM_TARGET_DEVICE = target;
+  } // validTargets.${target}.env;
 
   pythonRelaxDeps = true;
 
@@ -176,8 +248,5 @@ buildPythonPackage rec {
       happysalada
       lach
     ];
-    # RuntimeError: Unknown runtime environment
-    broken = true;
-    # broken = !cudaSupport && !rocmSupport;
   };
 }
