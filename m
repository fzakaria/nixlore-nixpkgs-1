From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.imbalanced-learn: 0.12.4 -> 0.13.0
Date: Sun, 23 Mar 2025 14:36:59 +0000
Message-ID: <392405.patch.580ee5ad6a38@nixpkgs.nixlore.dev>
In-Reply-To: <392405@nixpkgs.nixlore.dev>
References: <392405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392405/commits/580ee5ad6a380d7270c04da7faa05a90d6b2096a
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../imbalanced-learn/default.nix              | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index b09f6da99388..dd192cab0cd9 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -14,6 +14,8 @@
   tensorflow,
   threadpoolctl,
   pytestCheckHook,
+  sklearn-compat,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -41,6 +43,7 @@ buildPythonPackage rec {
     scikit-learn
     scipy
     threadpoolctl
+    sklearn-compat
   ];
 
   optional-dependencies = {
@@ -60,19 +63,35 @@ buildPythonPackage rec {
 
   preCheck = ''
     export HOME=$TMPDIR
+    # The GitHub source contains too many files picked up by pytest like
+    # examples and documentation files which can't pass.
+    cd $out/${python.sitePackages}
   '';
 
   disabledTestPaths = [
     # require tensorflow and keras, but we don't want to
     # add them to nativeCheckInputs just for this tests
-    "imblearn/keras/_generator.py"
+    "imblearn/keras"
+    "imblearn/tensorflow"
+    # even with precheck directory change, pytest still tries to test docstrings
+    "imblearn/tests/test_docstring_parameters.py"
+    # Skip dependencies test - pythonImportsCheck already does this
+    "imblearn/utils/tests/test_min_dependencies.py"
   ];
 
-  meta = with lib; {
+  disabledTests = [
+    # Broken upstream test https://github.com/scikit-learn-contrib/imbalanced-learn/issues/1131
+    "test_estimators_compatibility_sklearn"
+  ];
+
+  meta = {
     description = "Library offering a number of re-sampling techniques commonly used in datasets showing strong between-class imbalance";
     homepage = "https://github.com/scikit-learn-contrib/imbalanced-learn";
     changelog = "https://github.com/scikit-learn-contrib/imbalanced-learn/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.rmcgibbo ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rmcgibbo
+      philipwilk
+    ];
   };
 }
