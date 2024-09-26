From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rPackage.torch: compile from source
Date: Thu, 26 Sep 2024 07:07:53 +0000
Message-ID: <344593.patch.c44f212fc33f@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593/commits/c44f212fc33f359801914d4bba8314db766a8c58
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/default.nix          | 19 +++++---
 .../torch/pytorch_2_0_1_aten_fix.patch        | 23 ++++++++++
 .../torch/pytorch_2_0_1_c10_fix.patch         | 11 +++++
 .../torch/pytorch_2_0_1_fbgemmm_fix.patch     | 12 +++++
 .../torch/pytorch_2_0_1_kineto_fix.patch      | 10 +++++
 pkgs/development/r-modules/default.nix        | 44 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  3 +-
 7 files changed, 112 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_aten_fix.patch
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_c10_fix.patch
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_fbgemmm_fix.patch
 create mode 100644 pkgs/development/python-modules/torch/pytorch_2_0_1_kineto_fix.patch

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 7b5b8e9f6726..13e6d5574c46 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -119,7 +119,7 @@ let
         "8.7"
         "8.9"
         "9.0"
-        "9.0a"
+        # "9.0a"
       ];
       ptx = lists.map (x: "${x}+PTX") real;
     in
@@ -214,7 +214,7 @@ in
 buildPythonPackage rec {
   pname = "torch";
   # Don't forget to update torch-bin to the same version.
-  version = "2.4.1";
+  version = "2.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8.0";
@@ -232,16 +232,21 @@ buildPythonPackage rec {
     repo = "pytorch";
     rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-x/zM/57syr46CP1TfGaefSjzvNm4jJbWFZGVGyzPMg8=";
+    hash = "sha256-xUj77yKz3IQ3gd/G32pI4OhL3LoN1zS7eFg0/0nZp5I=";
   };
 
   patches =
     [
+      ./pytorch_2_0_1_c10_fix.patch
+      ./pytorch_2_0_1_aten_fix.patch
+
+      ./pytorch_2_0_1_kineto_fix.patch
+      ./pytorch_2_0_1_fbgemmm_fix.patch
       # Allow setting PYTHON_LIB_REL_PATH with an environment variable.
       # https://github.com/pytorch/pytorch/pull/128419
       ./passthrough-python-lib-rel-path.patch
     ]
-    ++ lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
+    #++ lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # pthreadpool added support for Grand Central Dispatch in April
       # 2020. However, this relies on functionality (DISPATCH_APPLY_AUTO)
@@ -290,9 +295,9 @@ buildPythonPackage rec {
     # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
     # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
     # until https://github.com/pytorch/pytorch/issues/76082 is addressed
-    + lib.optionalString cudaSupport ''
-      rm cmake/Modules/FindCUDAToolkit.cmake
-    ''
+    # + lib.optionalString cudaSupport ''
+    #   rm cmake/Modules/FindCUDAToolkit.cmake
+    # ''
     # error: no member named 'aligned_alloc' in the global namespace; did you mean simply 'aligned_alloc'
     # This lib overrided aligned_alloc hence the error message. Tltr: his function is linkable but not in header.
     +
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_aten_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_aten_fix.patch
new file mode 100644
index 000000000000..ca7e860840b4
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_aten_fix.patch
@@ -0,0 +1,23 @@
+From bb0b283e5ace42b65a6180956bdff6af1b560e4c Mon Sep 17 00:00:00 2001
+From: Nikita Shulga <nshulga@meta.com>
+Date: Fri, 28 Jul 2023 07:08:59 -0700
+Subject: [PATCH] Do not force -Werror on Pooling.cpp
+
+As new versions of compilers are likely find new types of violation s as shown in https://github.com/pytorch/pytorch/issues/105728
+---
+ caffe2/CMakeLists.txt | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/caffe2/CMakeLists.txt b/caffe2/CMakeLists.txt
+index cc6ecdc7415f6..955bc67e2299c 100644
+--- a/caffe2/CMakeLists.txt
++++ b/caffe2/CMakeLists.txt
+@@ -530,8 +530,6 @@ endif()
+ # Required workaround for LLVM 9 includes.
+ if(NOT MSVC)
+   set_source_files_properties(${TORCH_SRC_DIR}/csrc/jit/tensorexpr/llvm_jit.cpp PROPERTIES COMPILE_FLAGS -Wno-noexcept-type)
+-  # Force -Werror on several files
+-  set_source_files_properties(${CMAKE_CURRENT_LIST_DIR}/../aten/src/ATen/native/mkldnn/Pooling.cpp PROPERTIES COMPILE_FLAGS "-Werror")
+ endif()
+ # Disable certain warnings for GCC-9.X
+ if(CMAKE_COMPILER_IS_GNUCXX AND (CMAKE_CXX_COMPILER_VERSION VERSION_GREATER 9.0.0))
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_c10_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_c10_fix.patch
new file mode 100644
index 000000000000..aa162640ff68
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_c10_fix.patch
@@ -0,0 +1,11 @@
+diff --git a/c10/util/Registry.h b/c10/util/Registry.h
+--- a/c10/util/Registry.h
++++ b/c10/util/Registry.h
+@@ -11,2 +11,3 @@
+ #include <c10/macros/Macros.h>
+ #include <c10/util/Type.h>
++#include <stdexcept>
+
+ namespace c10 {
+
+ template <typename KeyType>
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_fbgemmm_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_fbgemmm_fix.patch
new file mode 100644
index 000000000000..78b5f61b71a9
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_fbgemmm_fix.patch
@@ -0,0 +1,12 @@
+diff --git a/third_party/fbgemm/include/fbgemm/UtilsAvx2.h b/third_party/fbgemm/include/fbgemm/UtilsAvx2.h
+index a1af6078a..4fb1220eb 100644
+--- a/third_party/fbgemm/include/fbgemm/UtilsAvx2.h
++++ b/third_party/fbgemm/include/fbgemm/UtilsAvx2.h
+@@ -8,4 +8,5 @@
+ // This file defines common utilities used in code compiled with avx2/avx512
+ // flags.
+
++#include <cstdint>
+ #include <string>
+
+ namespace fbgemm {
diff --git a/pkgs/development/python-modules/torch/pytorch_2_0_1_kineto_fix.patch b/pkgs/development/python-modules/torch/pytorch_2_0_1_kineto_fix.patch
new file mode 100644
index 000000000000..3fdaa5fce655
--- /dev/null
+++ b/pkgs/development/python-modules/torch/pytorch_2_0_1_kineto_fix.patch
@@ -0,0 +1,10 @@
+diff --git a/third_party/kineto/libkineto/src/SampleListener.h b/a/third_party/kineto/libkineto/src/SampleListener.h
+--- a/third_party/kineto/libkineto/src/SampleListener.h
++++ b/third_party/kineto/libkineto/src/SampleListener.h
+@@ -11,5 +11,6 @@
+ #include <assert.h>
+ #include <cmath>
+ #include <iostream>
++#include <cstdint>
+ #include <string>
+ #include <vector>
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c05411a33a4a..1bcfc109141f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1841,7 +1841,47 @@ let
       '';
     });
 
-    torch = old.torch.overrideAttrs (attrs: {
+    torch =
+      let
+        libtorch_hack_2_0_1 = pkgs.python3Packages.torch.override
+          {
+            # protobuf = pkgs.python3Packages.protobuf.override {
+            #   protobuf = pkgs.protobuf.override {
+            #     stdenv = pkgs.gcc13Stdenv;
+            #     abseil-cpp = pkgs.abseil-cpp.override {
+            #       stdenv = pkgs.gcc13Stdenv;
+            #     };
+            #     gtest = pkgs.gtest.override {
+            #       stdenv = pkgs.gcc13Stdenv;
+            #     };
+            #   };
+            # };
+            # tensorboard = pkgs.python3Packages.tensorboard.override {
+
+            #   protobuf = pkgs.python3Packages.protobuf.override {
+            #                   # stdenv = pkgs.gcc13Stdenv;
+
+            #     protobuf = pkgs.protobuf.override {
+            #       stdenv = pkgs.gcc13Stdenv;
+            #       abseil-cpp = pkgs.abseil-cpp.override {
+            #         stdenv = pkgs.gcc13Stdenv;
+            #       };
+            #       gtest = pkgs.gtest.override {
+            #         stdenv = pkgs.gcc13Stdenv;
+            #       };
+            #     };
+            #   };
+            # };
+            cudaSupport = true;
+            rocmSupport = false;
+            cudaPackages = pkgs.cudaPackages_11_8;
+            effectiveMagma = pkgs.magma-cuda-static.override {
+              cudaPackages = pkgs.cudaPackages_11_8;
+            };
+            #stdenv = pkgs.gcc11Stdenv;
+          };
+      in
+      old.torch.overrideAttrs (attrs: {
       # CRAN source is modified, and does not contain lantern source
       src = pkgs.fetchFromGitHub {
         owner = "mlverse";
@@ -1854,7 +1894,7 @@ let
         CUDA = "11.8";
         # May need libtorch 2.0.1
         # Trialled libtorch-bin, missing a header file
-        TORCH_PATH = "${pkgs.python3Packages.torchWithCuda.dev}";
+        TORCH_PATH = "${libtorch_hack_2_0_1.dev}";
       };
 #      cmakeFlags = [
 #        "-DCMAKE_C_COMPILER=${pkgs.gcc11}/bin/cc"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7afe4acb5f0c..549a4ab236d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16606,7 +16606,8 @@ with pkgs;
 
   pythonInterpreters = callPackage ./../development/interpreters/python { };
   inherit (pythonInterpreters) python27 python39 python310 python311 python312 python313 python3Minimal pypy27 pypy310 pypy39 rustpython;
-
+  # inherit (pythonInterpreters) python27 python39 python310 python311  python313 python3Minimal pypy27 pypy310 pypy39 rustpython;
+  # python312 = pythonInterpreters.python312.override {stdenv = gcc11Stdenv;};
   # List of extensions with overrides to apply to all Python package sets.
   pythonPackagesExtensions = [ ];
 
