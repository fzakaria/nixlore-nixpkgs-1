From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.scikit-learn: disable test mark expression with __structuredAttrs = true
Date: Sun, 13 Jul 2025 08:57:05 +0000
Message-ID: <424782.patch.0c1b02b98e31@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782/commits/0c1b02b98e312dc7747154ea2e338f0f766052cb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-learn/default.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 319d7c71e7f2..8a376d9fb908 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -23,6 +23,8 @@
 }:
 
 buildPythonPackage rec {
+  _structuredAttrs = true;
+
   pname = "scikit-learn";
   version = "1.6.1";
   pyproject = true;
@@ -85,6 +87,12 @@ buildPythonPackage rec {
       "test_logistic_regression_path_convergence_fail"
       "test_linalg_warning_with_newton_solver"
       "test_newton_cholesky_fallback_to_lbfgs"
+
+      # NuSVC memmap tests causes segmentation faults in certain environments
+      # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
+      # (https://github.com/joblib/joblib/issues/563). See also:
+      # https://github.com/scikit-learn/scikit-learn/issues/17582
+      "NuSVC and memmap"
     ]
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [
       # doesn't seem to produce correct results?
@@ -92,19 +100,11 @@ buildPythonPackage rec {
       "test_sparse_input"
     ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     # verbose build outputs needed to debug hard-to-reproduce hydra failures
     "-v"
     "--pyargs"
     "sklearn"
-
-    # NuSVC memmap tests causes segmentation faults in certain environments
-    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
-    # (https://github.com/joblib/joblib/issues/563). See also:
-    # https://github.com/scikit-learn/scikit-learn/issues/17582
-    # Since we are overriding '-k' we need to include the 'disabledTests' from above manually.
-    "-k"
-    "'not (NuSVC and memmap) ${toString (lib.forEach disabledTests (t: "and not ${t}"))}'"
   ];
 
   preCheck = ''
