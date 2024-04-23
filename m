From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/71] python3Packages.gpuctypes: fixup CUDA output attributes
Date: Tue, 23 Apr 2024 03:54:21 +0000
Message-ID: <306172.patch.e005a4a70fe6@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/e005a4a70fe6ed10998ee799f011f8f4fcf2b86c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpuctypes/default.nix      | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
index 32a61a655093..53a9bdad84c3 100644
--- a/pkgs/development/python-modules/gpuctypes/default.nix
+++ b/pkgs/development/python-modules/gpuctypes/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   postPatch =
     ''
@@ -67,6 +67,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  checkInputs = lib.optionals (cudaSupport && !testCudaRuntime) [ cudaPackages.cuda_cudart ];
+
   disabledTestPaths =
     lib.optionals (!testOpenclRuntime) [ "test/test_opencl.py" ]
     ++ lib.optionals (!rocmSupport) [ "test/test_hip.py" ]
@@ -74,15 +76,9 @@ buildPythonPackage rec {
 
   # Require GPU access to run (not available in the sandbox)
   pytestFlagsArray =
-    lib.optionals (!testCudaRuntime) [
-      "-k"
-      "'not TestCUDADevice'"
-    ]
-    ++ lib.optionals (!testRocmRuntime) [
-      "-k"
-      "'not TestHIPDevice'"
-    ]
-    ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [ "-v" ];
+    [ "-v" ]
+    ++ lib.optionals (!testCudaRuntime) [ "--deselect=test/test_cuda.py::TestCUDADevice" ]
+    ++ lib.optionals (!testRocmRuntime) [ "--deselect=test/test_hip.py::TestHIPDevice" ];
 
   # Running these tests requires special configuration on the builder.
   # e.g. https://github.com/NixOS/nixpkgs/pull/256230 implements a nix
@@ -105,10 +101,6 @@ buildPythonPackage rec {
     };
   };
 
-  preCheck = lib.optionalString (cudaSupport && !testCudaRuntime) ''
-    addToSearchPath LD_LIBRARY_PATH ${lib.getLib cudaPackages.cuda_cudart}/lib/stubs
-  '';
-
   # If neither rocmSupport or cudaSupport is enabled, no tests are selected
   dontUsePytestCheck = !(rocmSupport || cudaSupport) && (!testOpenclRuntime);
 
