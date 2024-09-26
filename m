From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackages.torch: compile from source
Date: Thu, 26 Sep 2024 07:07:54 +0000
Message-ID: <344593.patch.c3a71a173875@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593/commits/c3a71a17387516b3a4bae23c0ac94019b7a4e919
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/default.nix            |  3 +++
 .../torch/pytorch_2_0_1_jit_fix.patch           | 17 +++++++++++++++++
 .../torch/pytorch_2_0_1_lazy_fix.patch          | 14 ++++++++++++++
 .../torch/pytorch_2_0_1_quant_fix.patch         | 11 +++++++++++
 pkgs/development/r-modules/default.nix          | 16 +++++++++++++---
 5 files changed, 58 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_jit_fix.patch
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_lazy_fix.patch
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_quant_fix.patch

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 13e6d5574c46..1fa6b0f23a0e 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -239,6 +239,9 @@ buildPythonPackage rec {
     [
       ./pytorch_2_0_1_c10_fix.patch
       ./pytorch_2_0_1_aten_fix.patch
+      ./pytorch_2_0_1_quant_fix.patch
+      ./pytorch_2_0_1_jit_fix.patch
+      ./pytorch_2_0_1_lazy_fix.patch
 
       ./pytorch_2_0_1_kineto_fix.patch
       ./pytorch_2_0_1_fbgemmm_fix.patch
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_jit_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_jit_fix.patch
new file mode 100644
index 000000000000..872bc5312743
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_jit_fix.patch
@@ -0,0 +1,17 @@
+diff --git a/torch/csrc/jit/runtime/logging.h b/torch/csrc/jit/runtime/logging.h
+--- a/torch/csrc/jit/runtime/logging.h
++++ b/torch/csrc/jit/runtime/logging.h
+@@ -11,12 +11,13 @@
+ #pragma once
+
+ #include <mutex>
+ #include <string>
+ #include <unordered_map>
+ #include <vector>
++#include <stdexcept>
+
+ #include <torch/csrc/Export.h>
+
+ namespace torch {
+ namespace jit {
+ namespace logging {
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_lazy_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_lazy_fix.patch
new file mode 100644
index 000000000000..8e207a6a92cd
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_lazy_fix.patch
@@ -0,0 +1,14 @@
+diff --git a/torch/csrc/lazy/core/multi_wait.h b/torch/csrc/lazy/core/multi_wait.h
+--- a/torch/csrc/lazy/core/multi_wait.h
++++ b/torch/csrc/lazy/core/multi_wait.h
+@@ -11,9 +11,10 @@
+ #include <condition_variable>
+ #include <functional>
+ #include <memory>
+ #include <mutex>
++#include <stdexcept>
+
+ #include <c10/macros/Export.h>
+
+ namespace torch {
+ namespace lazy {
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_quant_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_quant_fix.patch
new file mode 100644
index 000000000000..a95086952658
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_quant_fix.patch
@@ -0,0 +1,11 @@
+diff --git a/torch/csrc/jit/passes/quantization/quantization_type.h b/torch/csrc/jit/passes/quantization/quantization_type.h
+index a1af6078a..4fb1220eb 100644
+--- a/torch/csrc/jit/passes/quantization/quantization_type.h
++++ b/torch/csrc/jit/passes/quantization/quantization_type.h
+@@ -8,4 +8,5 @
+ #pragma once
+ #include <ostream>
++#include <cstdint>
+
+ namespace torch {
+ namespace jit {
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1bcfc109141f..8cd975e6667c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -811,13 +811,17 @@ let
     torch = [
       pkgs.cudaPackages_11_8.cuda_cudart.dev
       pkgs.cudaPackages_11_8.cuda_nvrtc.dev
-      pkgs.cudaPackages_11_8.cuda_nvrtc.lib
+      # pkgs.cudaPackages_11_8.cuda_nvrtc.lib
+      pkgs.cudaPackages_11_8.cuda_cccl.dev
       pkgs.cudaPackages_11_8.cuda_nvtx.dev
       pkgs.cudaPackages_11_8.cuda_nvcc # no lib or dev?
       pkgs.cudaPackages_11_8.libcusparse.dev
       pkgs.cudaPackages_11_8.libcusolver.dev
       pkgs.cudaPackages_11_8.libcublas.dev
+      pkgs.cudaPackages_11_8.libcurand.dev
+      pkgs.cudaPackages_11_8.libcufft.lib
       pkgs.cudaPackages_11_8.cudnn.dev
+
       # pkgs.python3Packages.torchWithCuda.dev # pulled in by setting env var TORCH_PATH in torch override
     ];
   };
@@ -1843,7 +1847,7 @@ let
 
     torch =
       let
-        libtorch_hack_2_0_1 = pkgs.python3Packages.torch.override
+        libtorch_hack_2_0_1 = pkgs.python311Packages.torch.override
           {
             # protobuf = pkgs.python3Packages.protobuf.override {
             #   protobuf = pkgs.protobuf.override {
@@ -1874,7 +1878,13 @@ let
             # };
             cudaSupport = true;
             rocmSupport = false;
-            cudaPackages = pkgs.cudaPackages_11_8;
+            cudaPackages = pkgs.cudaPackages_11_8.overrideScope (cu-fi: _: {
+              # CuDNN 9 is not supported:
+              # https://github.com/cupy/cupy/issues/8215
+              cudnn = cu-fi.cudnn_8_9;
+            });
+
+            # cudaPackages = pkgs.cudaPackages_11_8;
             effectiveMagma = pkgs.magma-cuda-static.override {
               cudaPackages = pkgs.cudaPackages_11_8;
             };
