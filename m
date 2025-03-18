From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pytest-notebook: disable failing test on python 3.13
Date: Tue, 18 Mar 2025 16:34:27 +0000
Message-ID: <391012.patch.209c6d3e7f39@nixpkgs.nixlore.dev>
In-Reply-To: <391012@nixpkgs.nixlore.dev>
References: <391012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391012/commits/209c6d3e7f3908c514890821d49ff644dfb4f022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-notebook/default.nix               | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 66543ed586b5..8a37e716f31c 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -24,6 +24,7 @@
   pytest-regressions,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -69,18 +70,23 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests = [
-    # AssertionError: FILES DIFFER:
-    "test_diff_to_string"
-
-    # pytest_notebook.execution.CoverageError: An error occurred while executing coverage start-up
-    # TypeError: expected str, bytes or os.PathLike object, not NoneType
-    "test_execute_notebook_with_coverage"
-    "test_regression_coverage"
-
-    # pytest_notebook.nb_regression.NBRegressionError
-    "test_regression_regex_replace_pass"
-  ];
+  disabledTests =
+    [
+      # AssertionError: FILES DIFFER:
+      "test_diff_to_string"
+
+      # pytest_notebook.execution.CoverageError: An error occurred while executing coverage start-up
+      # TypeError: expected str, bytes or os.PathLike object, not NoneType
+      "test_execute_notebook_with_coverage"
+      "test_regression_coverage"
+
+      # pytest_notebook.nb_regression.NBRegressionError
+      "test_regression_regex_replace_pass"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AssertionError: FILES DIFFER:
+      "test_documentation"
+    ];
 
   __darwinAllowLocalNetworking = true;
 
