From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.scikit-learn: update tests, re-enable on Darwin
Date: Wed, 09 Jul 2025 20:53:42 +0000
Message-ID: <423890.patch.03714c49e4ee@nixpkgs.nixlore.dev>
In-Reply-To: <423890@nixpkgs.nixlore.dev>
References: <423890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423890/commits/03714c49e4ee7c2117f2c214e9b871af115b661e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/scikit-learn/scikit-learn/releases/tag/1.7.0
---
 .../python-modules/scikit-learn/default.nix   | 29 ++++++-------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 68be3fbf2e65..0e7f4f30795d 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -17,9 +17,12 @@
   pytestCheckHook,
   pytest-xdist,
   pillow,
-  joblib,
   threadpoolctl,
-  pythonOlder,
+
+  # test
+  pytest-xdist,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -70,6 +73,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
+    writableTmpDirAsHomeHook
   ];
 
   env.LC_ALL = "en_US.UTF-8";
@@ -80,23 +84,10 @@ buildPythonPackage rec {
   disabledTests = [
     # Skip test_feature_importance_regression - does web fetch
     "test_feature_importance_regression"
+  ];
 
-    # Fail due to new deprecation warnings in scipy
-    # FIXME: reenable when fixed upstream
-    "test_logistic_regression_path_convergence_fail"
-    "test_linalg_warning_with_newton_solver"
-    "test_newton_cholesky_fallback_to_lbfgs"
-
-    # NuSVC memmap tests causes segmentation faults in certain environments
-    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
-    # (https://github.com/joblib/joblib/issues/563). See also:
-    # https://github.com/scikit-learn/scikit-learn/issues/17582
-    "NuSVC and memmap"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    # doesn't seem to produce correct results?
-    # possibly relevant: https://github.com/scikit-learn/scikit-learn/issues/25838#issuecomment-2308650816
-    "test_sparse_input"
+  disabledTestPaths = [
+    "tests/test_build.py::test_openmp_parallelism_enabled"
   ];
 
   pytestFlags = [
@@ -107,8 +98,6 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    cd $TMPDIR
-    export HOME=$TMPDIR
     export OMP_NUM_THREADS=1
   '';
 
