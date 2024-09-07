From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.1.post2
Date: Sat, 07 Sep 2024 15:11:30 +0000
Message-ID: <340321.patch.fef104054086@nixpkgs.nixlore.dev>
In-Reply-To: <340321@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321/commits/fef104054086ed7f6ebf8b39e844571f4bdeec99
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/vllm-project/vllm/compare/refs/tags/v0.5.3.post1...v0.6.1.post2

Changelog:
https://github.com/vllm-project/vllm/releases/tag/v0.6.1.post2
---
 ...up.py-nix-support-respect-cmakeFlags.patch |  19 +--
 .../python-modules/vllm/default.nix           | 110 +++++++++++++-----
 2 files changed, 81 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
index e7a4bcd45761..49c2b8376860 100644
--- a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
+++ b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
@@ -1,21 +1,11 @@
-From 10b7e8330bdba319a4162cceb8e5dd4280215b04 Mon Sep 17 00:00:00 2001
-From: SomeoneSerge <else@someonex.net>
-Date: Wed, 31 Jul 2024 12:06:15 +0000
-Subject: [PATCH 2/2] setup.py: nix-support (respect cmakeFlags)
-
----
- setup.py | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
 diff --git a/setup.py b/setup.py
-index 01e006f9..14762146 100644
+index 1e08a5bd..7c483bec 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -15,6 +15,15 @@ from setuptools import Extension, find_packages, setup
+@@ -15,6 +15,14 @@ from setuptools import Extension, find_packages, setup
  from setuptools.command.build_ext import build_ext
  from torch.utils.cpp_extension import CUDA_HOME
  
-+import os
 +import json
 +
 +if "NIX_ATTRS_JSON_FILE" in os.environ:
@@ -27,7 +17,7 @@ index 01e006f9..14762146 100644
  
  def load_module_from_path(module_name, path):
      spec = importlib.util.spec_from_file_location(module_name, path)
-@@ -159,6 +168,7 @@ class cmake_build_ext(build_ext):
+@@ -162,6 +170,7 @@ class cmake_build_ext(build_ext):
              '-DCMAKE_LIBRARY_OUTPUT_DIRECTORY={}'.format(outdir),
              '-DCMAKE_ARCHIVE_OUTPUT_DIRECTORY={}'.format(self.build_temp),
              '-DVLLM_TARGET_DEVICE={}'.format(VLLM_TARGET_DEVICE),
@@ -35,6 +25,3 @@ index 01e006f9..14762146 100644
          ]
  
          verbose = envs.VERBOSE
--- 
-2.45.1
-
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 3b9e6ee43487..22f329858514 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -1,40 +1,60 @@
 {
   lib,
   stdenv,
-  python,
-  buildPythonPackage,
-  pythonRelaxDepsHook,
   fetchFromGitHub,
-  which,
-  ninja,
+  buildPythonPackage,
+  python,
+
+  # nativeBuildInputs
   cmake,
+  git,
+  ninja,
+  which,
+
+  # build-system
   packaging,
   setuptools,
-  torch,
+
+  # dependencies
+  aiohttp,
+  aioprometheus,
+  fastapi,
+  filelock,
+  gguf,
+  importlib-metadata,
+  lm-format-enforcer,
+  mistral-common,
+  msgspec,
+  numpy,
+  openai,
   outlines,
-  wheel,
-  psutil,
-  ray,
   pandas,
+  partial-json-parser,
+  pillow,
+  prometheus-client,
+  prometheus-fastapi-instrumentator,
+  protobuf,
+  psutil,
   pyarrow,
-  sentencepiece,
-  numpy,
-  transformers,
-  xformers,
-  fastapi,
-  uvicorn,
+  py-cpuinfo,
+  pyyaml,
   pydantic,
-  aioprometheus,
-  pynvml,
-  openai,
   pyzmq,
+  ray,
+  requests,
+  sentencepiece,
   tiktoken,
+  tokenizers,
   torchvision,
-  py-cpuinfo,
-  lm-format-enforcer,
-  prometheus-fastapi-instrumentator,
+  transformers,
+  tqdm,
+  uvicorn,
+  xformers,
   cupy,
-  writeShellScript,
+  pynvml,
+  torchWithCuda,
+  vllm-flash-attn,
+  torchWithRocm,
 
   config,
 
@@ -52,22 +72,23 @@ let
     owner = "NVIDIA";
     repo = "cutlass";
     rev = "refs/tags/v3.5.0";
-    sha256 = "sha256-D/s7eYsa5l/mfx73tE4mnFcTQdYqGmXa9d9TCryw4e4=";
+    hash = "sha256-D/s7eYsa5l/mfx73tE4mnFcTQdYqGmXa9d9TCryw4e4=";
   };
 in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.5.3.post1";
+  version = "0.6.1.post2";
   pyproject = true;
 
   stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
-    repo = pname;
+    repo = "vllm";
     rev = "refs/tags/v${version}";
-    hash = "sha256-++DK2Y2zz+1KrEcdQc5XFrSjc7fCwMD2DQ/RqY7PoFU=";
+    hash = "sha256-eRtnQTeEi0elrubkH+aMlwuXGT83Coe29JHyeIdRMhg=";
+    leaveDotGit = true;
   };
 
   patches = [
@@ -86,15 +107,14 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cmake
+    git
     ninja
-    pythonRelaxDepsHook
     which
   ] ++ lib.optionals rocmSupport [ rocmPackages.hipcc ];
 
   build-system = [
     packaging
     setuptools
-    wheel
   ];
 
   buildInputs =
@@ -123,24 +143,37 @@ buildPythonPackage rec {
 
   dependencies =
     [
+      aiohttp
       aioprometheus
       fastapi
+      filelock
+      gguf
+      importlib-metadata
       lm-format-enforcer
+      mistral-common
+      msgspec
       numpy
       openai
       outlines
       pandas
+      partial-json-parser
+      pillow
+      prometheus-client
       prometheus-fastapi-instrumentator
+      protobuf
       psutil
-      py-cpuinfo
       pyarrow
+      py-cpuinfo
       pydantic
+      pyyaml
       pyzmq
       ray
+      requests
       sentencepiece
       tiktoken
-      torch
+      tokenizers
       torchvision
+      tqdm
       transformers
       uvicorn
       xformers
@@ -150,23 +183,36 @@ buildPythonPackage rec {
     ++ lib.optionals cudaSupport [
       cupy
       pynvml
+      torchWithCuda
+      vllm-flash-attn
+    ]
+    ++ lib.optionals rocmSupport [
+      torchWithRocm
     ];
 
   dontUseCmakeConfigure = true;
   cmakeFlags = [ (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}") ];
 
   env =
-    lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; }
+    lib.optionalAttrs cudaSupport {
+      CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
+      VLLM_TARGET_DEVICE = "cuda";
+    }
     // lib.optionalAttrs rocmSupport {
       # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
       PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
       ROCM_HOME = "${rocmPackages.clr}";
+      VLLM_TARGET_DEVICE = "rocm";
     };
 
   pythonRelaxDeps = true;
 
   pythonImportsCheck = [ "vllm" ];
 
+  passthru = {
+    inherit cutlass;
+  };
+
   meta = with lib; {
     description = "High-throughput and memory-efficient inference and serving engine for LLMs";
     changelog = "https://github.com/vllm-project/vllm/releases/tag/v${version}";
@@ -176,6 +222,6 @@ buildPythonPackage rec {
       happysalada
       lach
     ];
-    broken = !cudaSupport && !rocmSupport;
+    broken = (!cudaSupport && !rocmSupport) || (cudaSupport && rocmSupport);
   };
 }
