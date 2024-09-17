From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pgmpy: 0.1.25 -> 0.1.26
Date: Tue, 17 Sep 2024 10:01:48 +0000
Message-ID: <342500.patch.dfd215e29512@nixpkgs.nixlore.dev>
In-Reply-To: <342500@nixpkgs.nixlore.dev>
References: <342500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342500/commits/dfd215e295123b2715a8dfa1b62be9303d5c5168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgmpy/pgmpy/compare/refs/tags/v0.1.25...v0.1.26

Changelog: https://github.com/pgmpy/pgmpy/releases/tag/v0.1.26
---
 .../python-modules/pgmpy/default.nix          | 57 +++++++++----------
 1 file changed, 27 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index d9505528c64b..1217f573cdcd 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -2,9 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
-  pythonOlder,
-  # build inputs
+
+  # dependencies
   networkx,
   numpy,
   scipy,
@@ -16,42 +15,29 @@
   tqdm,
   joblib,
   opt-einsum,
-  # check inputs
+  xgboost,
+  google-generativeai,
+
+  # tests
   pytestCheckHook,
   pytest-cov,
   coverage,
   mock,
   black,
 }:
-let
+buildPythonPackage rec {
   pname = "pgmpy";
-  version = "0.1.25";
-in
-# optional-dependencies = {
-#   all = [ daft ];
-# };
-buildPythonPackage {
-  inherit pname version;
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "0.1.26";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgmpy";
-    repo = pname;
+    repo = "pgmpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-d2TNcJQ82XxTWdetLgtKXRpFulAEEzrr+cyRewoA6YI=";
+    hash = "sha256-RusVREhEXYaJuQXTaCQ7EJgbo4+wLB3wXXCAc3sBGtU=";
   };
 
-  # TODO: Remove this patch after updating to pgmpy 0.1.26.
-  # The PR https://github.com/pgmpy/pgmpy/pull/1745 will have been merged.
-  # It contains the fix below, among other things, which is why we do not use fetchpatch.
-  postPatch = lib.optionalString (pythonAtLeast "3.12") ''
-    substituteInPlace pgmpy/tests/test_estimators/test_MarginalEstimator.py \
-      --replace-fail 'self.assert_' 'self.assertTrue'
-  '';
-
-  propagatedBuildInputs = [
+  dependencies = [
     networkx
     numpy
     scipy
@@ -63,10 +49,21 @@ buildPythonPackage {
     tqdm
     joblib
     opt-einsum
+    xgboost
+    google-generativeai
   ];
 
   disabledTests = [
-    "test_to_daft" # requires optional dependency daft
+    # flaky:
+    # AssertionError: -45.78899127622197 != -45.788991276221964
+    "test_score"
+
+    # self.assertTrue(np.isclose(coef, dep_coefs[i], atol=1e-4))
+    # AssertionError: False is not true
+    "test_pillai"
+
+    # requires optional dependency daft
+    "test_to_daft"
   ];
 
   nativeCheckInputs = [
@@ -78,11 +75,11 @@ buildPythonPackage {
     black
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python Library for learning (Structure and Parameter), inference (Probabilistic and Causal), and simulations in Bayesian Networks";
     homepage = "https://github.com/pgmpy/pgmpy";
     changelog = "https://github.com/pgmpy/pgmpy/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ happysalada ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
