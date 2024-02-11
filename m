From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.gpuctypes: add gpu tests
Date: Sun, 11 Feb 2024 02:27:22 +0000
Message-ID: <287914.patch.b7bcf94a708c@nixpkgs.nixlore.dev>
In-Reply-To: <287914@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914/commits/b7bcf94a708ce799a8586ce6255f80a27615731c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SomeoneSerge <sergei.kozlukov@aalto.fi>
---
 .../python-modules/gpuctypes/default.nix      | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
index 4b1d8560fa4d..e5987f78ee07 100644
--- a/pkgs/development/python-modules/gpuctypes/default.nix
+++ b/pkgs/development/python-modules/gpuctypes/default.nix
@@ -11,7 +11,14 @@
 , ocl-icd
 , rocmPackages
 , pytestCheckHook
+, gpuctypes
+, testCudaRuntime ? false
+, testOpenclRuntime ? false
+, testRocmRuntime ? false
 }:
+assert testCudaRuntime -> cudaSupport;
+assert testRocmRuntime -> rocmSupport;
+
 buildPythonPackage rec {
   pname = "gpuctypes";
   version = "0.3.0";
@@ -61,7 +68,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
+  disabledTestPaths = lib.optionals (!testOpenclRuntime) [
     "test/test_opencl.py"
   ] ++ lib.optionals (!rocmSupport) [
     "test/test_hip.py"
@@ -70,17 +77,46 @@ buildPythonPackage rec {
   ];
 
   # Require GPU access to run (not available in the sandbox)
-  pytestFlagsArray = [
+  pytestFlagsArray = lib.optionals (!testCudaRuntime) [
     "-k" "'not TestCUDADevice'"
+  ] ++ lib.optionals (!testRocmRuntime) [
     "-k" "'not TestHIPDevice'"
+  ] ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [
+    "-v"
+  ];
+
+  # Running these tests requires special configuration on the builder.
+  # e.g. https://github.com/NixOS/nixpkgs/pull/256230 implements a nix
+  # pre-build hook which exposes the devices and the drivers in the sandbox
+  # based on requiredSystemFeatures:
+  requiredSystemFeatures = lib.optionals testCudaRuntime [
+    "cuda"
+  ] ++ lib.optionals testOpenclRuntime [
+    "opencl"
+  ] ++ lib.optionals testRocmRuntime [
+    "rocm"
   ];
 
-  preCheck = lib.optionalString cudaSupport ''
+  passthru.gpuChecks = {
+    cuda = gpuctypes.override {
+      cudaSupport = true;
+      testCudaRuntime = true;
+    };
+    opencl = gpuctypes.override {
+      testOpenclRuntime = true;
+    };
+    rocm = gpuctypes.override {
+      rocmSupport = true;
+      testRocmRuntime = true;
+    };
+  };
+
+  preCheck = lib.optionalString (cudaSupport && !testCudaRuntime) ''
     addToSearchPath LD_LIBRARY_PATH ${lib.getLib cudaPackages.cuda_cudart}/lib/stubs
   '';
 
   # If neither rocmSupport or cudaSupport is enabled, no tests are selected
-  dontUsePytestCheck = !(rocmSupport || cudaSupport);
+  dontUsePytestCheck = !(rocmSupport || cudaSupport) && (!testOpenclRuntime);
 
   meta = with lib; {
     description = "Ctypes wrappers for HIP, CUDA, and OpenCL";
