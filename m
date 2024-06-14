From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.torch: default to supported versions of CUDA and CuDNN
Date: Fri, 14 Jun 2024 03:48:09 +0000
Message-ID: <319711.patch.b4abb8371ebb@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/b4abb8371ebbf66514d9569fb65f8de28b63ff44
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/default.nix          | 47 +++++++++++++------
 pkgs/top-level/python-packages.nix            | 19 +++++++-
 2 files changed, 50 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index b82fd05d2d3a..bd2557888cc5 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -7,6 +7,7 @@
   config,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
+  cudnn ? null,
   autoAddDriverRunpath,
   effectiveMagma ?
     if cudaSupport then
@@ -91,7 +92,7 @@ let
     strings
     trivial
     ;
-  inherit (cudaPackages) cudaFlags cudnn nccl;
+  inherit (cudaPackages) cudaFlags nccl;
 
   rocmPackages = rocmPackages_5;
 
@@ -188,18 +189,33 @@ let
     '';
   };
 
-  brokenConditions = attrsets.filterAttrs (_: cond: cond) {
-    "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
-    "CUDA is not targeting Linux" = cudaSupport && !stdenv.isLinux;
-    "Unsupported CUDA version" =
-      cudaSupport
-      && !(builtins.elem cudaPackages.cudaMajorVersion [
-        "11"
-        "12"
-      ]);
-    "Rocm support is currently broken because `rocmPackages.hipblaslt` is unpackaged. (2024-06-09)" =
-      rocmSupport;
-  };
+  brokenConditions =
+    # All of these predicates have a `cudaSupport &&` prefix, so we factor it out.
+    attrsets.optionalAttrs cudaSupport (
+      let
+        inherit (lib.versions) majorMinor;
+        inherit (cudaPackages) cudaMajorMinorVersion;
+        cudnnMajorMinorVersion = majorMinor cudnn.version;
+        isCuda11_8 = cudaMajorMinorVersion == "11.8";
+        isCuda12_1 = cudaMajorMinorVersion == "12.1";
+        isCudnn8_7 = cudnnMajorMinorVersion == "8.7";
+        isCudnn8_9 = cudnnMajorMinorVersion == "8.9";
+      in
+      {
+        "CUDA and ROCm are mutually exclusive" = rocmSupport;
+        "CUDA is not targeting Linux" = !stdenv.isLinux;
+
+        # NOTE: Make sure to update python-packages.nix when updating Torch to a new version!
+        "Unsupported CUDA version" = !(isCuda11_8 || isCuda12_1);
+        "Unsupported CUDNN version" =
+          (cudnn != null) && !((isCudnn8_7 && isCuda11_8) || (isCudnn8_9 && isCuda12_1));
+      }
+    )
+    # All of these predicates have a `rocmSupport &&` prefix, so we factor it out.
+    // attrsets.optionalAttrs rocmSupport {
+      "Rocm support is currently broken because `rocmPackages.hipblaslt` is unpackaged. (2024-06-09)" =
+        true;
+    };
 in
 buildPythonPackage rec {
   pname = "torch";
@@ -297,7 +313,7 @@ buildPythonPackage rec {
       export CUPTI_INCLUDE_DIR=${cudaPackages.cuda_cupti.dev}/include
       export CUPTI_LIBRARY_DIR=${cudaPackages.cuda_cupti.lib}/lib
     ''
-    + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
+    + lib.optionalString (cudaSupport && cudnn != null) ''
       export CUDNN_INCLUDE_DIR=${cudnn.dev}/include
       export CUDNN_LIB_DIR=${cudnn.lib}/lib
     ''
@@ -469,7 +485,7 @@ buildPythonPackage rec {
         libcusparse.dev
         libcusparse.lib
       ]
-      ++ lists.optionals (cudaPackages ? cudnn) [
+      ++ lists.optionals (cudnn != null) [
         cudnn.dev
         cudnn.lib
       ]
@@ -633,6 +649,7 @@ buildPythonPackage rec {
     inherit
       cudaSupport
       cudaPackages
+      cudnn
       rocmSupport
       rocmPackages
       ;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a798ad23a2a5..f7e0ce860748 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15381,9 +15381,26 @@ self: super: with self; {
 
   toposort = callPackage ../development/python-modules/toposort { };
 
-  torch = callPackage ../development/python-modules/torch {
+  torch = callPackage ../development/python-modules/torch rec {
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreServices;
     inherit (pkgs.darwin) libobjc;
+
+    # See CUDA support here:
+    # https://github.com/pytorch/builder/blob/main/CUDA_UPGRADE_GUIDE.MD#a-currently-supported-cuda-and-cudnn-libraries
+    # https://pytorch.org/get-started/locally/
+    # Also see: https://github.com/NixOS/nixpkgs/issues/294111
+    cudaPackages = pkgs.cudaPackages_12_1;
+    # CuDNN isn't available on every supported platform for every CUDA version.
+    cudnn =
+      let
+        inherit (cudaPackages) cudaMajorMinorVersion;
+      in
+      if cudaMajorMinorVersion == "11.8" then
+        cudaPackages.cudnn_8_7 or null
+      else if cudaMajorMinorVersion == "12.1" then
+        cudaPackages.cudnn_8_9 or null
+      else
+        null;
   };
 
   torch-audiomentations = callPackage ../development/python-modules/torch-audiomentations { };
