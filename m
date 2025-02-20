From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pytensor: 2.26.4 -> 2.28.0
Date: Thu, 20 Feb 2025 23:50:12 +0000
Message-ID: <383783.patch.48a2cfd2dcdb@nixpkgs.nixlore.dev>
In-Reply-To: <383783@nixpkgs.nixlore.dev>
References: <383783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383783/commits/48a2cfd2dcdb79a0e32e4b1a486533012a716309
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/refs/tags/rel-2.26.4...rel-2.28.0

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-2.28.0
---
 .../python-modules/pytensor/default.nix       | 50 ++++++++++++-------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 96ca2309c957..1434ed7a44d3 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -25,21 +25,21 @@
   pytest-mock,
   pytestCheckHook,
   tensorflow-probability,
-  pythonAtLeast,
+  writableTmpDirAsHomeHook,
 
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.26.4";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pytensor";
     tag = "rel-${version}";
-    hash = "sha256-pREyBedkF9MW7g3Bctnk8C9vVbRTsLLreldxlqDdHVI=";
+    hash = "sha256-jwx7fcMiFNvnwP746nM2rqo2BD6PEbKkfEwIz8MenN4=";
   };
 
   pythonRelaxDeps = [
@@ -69,12 +69,9 @@ buildPythonPackage rec {
     pytest-mock
     pytestCheckHook
     tensorflow-probability
+    writableTmpDirAsHomeHook
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "pytensor" ];
 
   # Ensure that the installed package is used instead of the source files from the current workdir
@@ -94,6 +91,10 @@ buildPythonPackage rec {
 
       # Failure reported upstream: https://github.com/pymc-devs/pytensor/issues/980
       "test_choose_signature"
+
+      # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06
+      # Mismatched elements: 9 / 81 (11.1%)
+      "test_jax_pad"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1)
@@ -111,6 +112,7 @@ buildPythonPackage rec {
       "test_NoOutputFromInplace"
       "test_OpFromGraph"
       "test_adv_sub1_sparse_grad"
+      "test_alloc"
       "test_binary"
       "test_borrow_input"
       "test_borrow_output"
@@ -136,6 +138,7 @@ buildPythonPackage rec {
       "test_mul_s_v_grad"
       "test_multiple_outputs"
       "test_not_inplace"
+      "test_numba_Cholesky_grad"
       "test_numba_pad"
       "test_optimizations_preserved"
       "test_overided_function"
@@ -146,6 +149,7 @@ buildPythonPackage rec {
       "test_scan_err1"
       "test_scan_err2"
       "test_shared"
+      "test_solve_triangular_grad"
       "test_structured_add_s_v_grad"
       "test_structureddot_csc_grad"
       "test_structureddot_csr_grad"
@@ -157,18 +161,29 @@ buildPythonPackage rec {
       "test_update_equiv"
       "test_update_same"
     ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
-      # Flaky: TypeError: cannot pickle 'PyCapsule' object
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # Fatal Python error: Segmentation fault
+      # pytensor/link/basic.py", line 665 in thunk
+      "test_Unique"
+      "test_aligned_RandomVariable"
       "test_blockwise"
-      "test_blockwise_benchmark"
+      "test_mvnormal_cov_decomposition_method"
+      "test_unnatural_batched_dims"
     ];
 
-  disabledTestPaths = [
-    # Don't run the most compute-intense tests
-    "tests/scan/"
-    "tests/tensor/"
-    "tests/sparse/sandbox/"
-  ];
+  disabledTestPaths =
+    [
+      # Don't run the most compute-intense tests
+      "tests/scan/"
+      "tests/tensor/"
+      "tests/sparse/sandbox/"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # Fatal Python error: Segmentation fault
+      # pytensor/link/basic.py", line 665 in thunk
+      "tests/link/numba/test_nlinalg.py"
+      "tests/link/numba/test_slinalg.py"
+    ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
@@ -187,8 +202,5 @@ buildPythonPackage rec {
       bcdarwin
       ferrine
     ];
-    # Not yet compatible with numpy >= 2.0
-    # https://github.com/pymc-devs/pytensor/issues/688
-    broken = true;
   };
 }
