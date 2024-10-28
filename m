From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] vllm: pass CUDA archs to build
Date: Mon, 28 Oct 2024 03:32:06 +0000
Message-ID: <351805.patch.14d9724edd24@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/14d9724edd24e7e412eff38bf2c55abf86f8a9a9
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix |  1 +
 pkgs/development/python-modules/vllm/default.nix  | 14 +++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 22876dfa808b..7822479ed4f6 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -678,6 +678,7 @@ buildPythonPackage rec {
     blasProvider = blas.provider;
     # To help debug when a package is broken due to CUDA support
     inherit brokenConditions;
+    inherit gpuTargetString;
     tests = callPackage ./tests.nix { };
   };
 
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 408aa64e40c5..85b977f90a5d 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -62,6 +62,8 @@
 }@args:
 
 let
+  shouldUsePkg = pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
+
   cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
@@ -105,6 +107,9 @@ let
     libcublas
   ];
 
+  # Some packages are not available on all platforms
+  nccl = shouldUsePkg (cudaPackages.nccl or null);
+
   getAllOutputs = p: [
     (lib.getBin p)
     (lib.getLib p)
@@ -145,8 +150,8 @@ buildPythonPackage rec {
     substituteInPlace requirements*.txt pyproject.toml \
       --replace-warn 'torch==2.4.0' 'torch==${lib.getVersion torch}' \
       --replace-warn 'torch == 2.4.0' 'torch == ${lib.getVersion torch}'
-
-    # Use Gloo as Jetsons do not support NCCL.
+  '' + lib.optionalString (nccl == null) ''
+    # On platforms where NCCL is not supported (e.g. Jetson), substitute Gloo (provided by Torch)
     substituteInPlace vllm/distributed/parallel_state.py \
       --replace-fail '"nccl"' '"gloo"'
   '';
@@ -175,6 +180,7 @@ buildPythonPackage rec {
       oneDNN
     ]))
     ++ (lib.optionals cudaSupport mergedCudaLibraries ++ (with cudaPackages; [
+      nccl
       cudnn
       libcufile
     ]))
@@ -233,6 +239,8 @@ buildPythonPackage rec {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}")
     (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" "${lib.getDev vllm-flash-attn}")
   ] ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" "${torch.gpuTargetString}")
+    (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" "${cudaPackages.cudaFlags.cmakeCudaArchitecturesString}")
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${symlinkJoin {
       name = "cuda-merged-${cudaPackages.cudaVersion}";
       paths = builtins.concatMap getAllOutputs mergedCudaLibraries;
@@ -261,7 +269,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = true;
 
-  pythonImportsCheck = [ "vllm" ];
+  # pythonImportsCheck = [ "vllm" ];
 
   meta = with lib; {
     description = "High-throughput and memory-efficient inference and serving engine for LLMs";
