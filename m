From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ax-platform: 0.5.0 -> 1.0.0
Date: Thu, 22 May 2025 11:42:57 +0000
Message-ID: <409735.patch.b9cf02b95b35@nixpkgs.nixlore.dev>
In-Reply-To: <409735@nixpkgs.nixlore.dev>
References: <409735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409735/commits/b9cf02b95b35f6840ca7f6a8c211684e28eabd70
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/ax/compare/refs/tags/0.5.0...refs/tags/1.0.0

Changelog: https://github.com/facebook/Ax/releases/tag/1.0.0
---
 .../python-modules/ax-platform/default.nix    | 76 +++++++++----------
 1 file changed, 37 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index e7ba1895624e..c99f7ae07f99 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -1,41 +1,42 @@
 {
   lib,
-  botorch,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  hypothesis,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  botorch,
   ipywidgets,
   jinja2,
-  jupyter,
-  mercurial,
+  markdown,
   pandas,
   plotly,
-  pyfakefs,
   pyre-extensions,
+  scikit-learn,
+  scipy,
+  sympy,
+
+  # tests
+  pyfakefs,
   pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
-  setuptools-scm,
-  setuptools,
   sqlalchemy,
-  stdenvNoCC,
   tabulate,
-  typeguard,
-  yappi,
 }:
 
 buildPythonPackage rec {
   pname = "ax-platform";
-  version = "0.5.0";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "ax";
     tag = version;
-    hash = "sha256-CMKdnPvzQ9tvU9/01mRaWi/Beuyo19CtaXNJCoiwLOw=";
+    hash = "sha256-DFsV1w6J7bTZNUq9OYExDvfc7IfTcthGKAnRMNujRKI=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
@@ -49,39 +50,47 @@ buildPythonPackage rec {
     botorch
     ipywidgets
     jinja2
+    markdown
     pandas
     plotly
-    typeguard
     pyre-extensions
+    scikit-learn
+    scipy
+    sympy
   ];
 
-  optional-dependencies = {
-    mysql = [ sqlalchemy ];
-    notebook = [ jupyter ];
-  };
-
   nativeCheckInputs = [
-    hypothesis
-    mercurial
     pyfakefs
+    # pytest-xdist
     pytestCheckHook
+    sqlalchemy
     tabulate
-    yappi
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+  ];
+  pytestFlagsArray = [
+    # Hangs forever
+    "--deselect=ax/analysis/plotly/tests/test_top_surfaces.py::TestTopSurfacesAnalysis::test_online"
+  ];
 
   disabledTestPaths = [
     "ax/benchmark"
     "ax/runners/tests/test_torchx.py"
+
     # broken with sqlalchemy 2
     "ax/core/tests/test_experiment.py"
     "ax/service/tests/test_ax_client.py"
     "ax/service/tests/test_scheduler.py"
     "ax/service/tests/test_with_db_settings_base.py"
-    "ax/storage"
   ];
 
   disabledTests =
     [
+      # sqlalchemy.exc.ArgumentError: Strings are not accepted for attribute names in loader options; please use class-bound attributes directly.
+      "SQAStoreUtilsTest"
+      "SQAStoreTest"
+
+      # ValueError: `db_settings` argument should be of type ax.storage.sqa_store
+      "test_get_next_trials_with_db"
+
       # exact comparison of floating points
       "test_optimize_l0_homotopy"
       # AssertionError: 5 != 2
@@ -93,18 +102,7 @@ buildPythonPackage rec {
       # broken with sqlalchemy 2
       "test_sql_storage"
     ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
-      #  Both `metric_aggregation` and `criterion` must be `ReductionCriterion`
-      "test_SingleDiagnosticBestModelSelector_max_mean"
-      "test_SingleDiagnosticBestModelSelector_min_mean"
-      "test_SingleDiagnosticBestModelSelector_min_min"
-      "test_SingleDiagnosticBestModelSelector_model_cv_kwargs"
-      "test_init"
-      "test_gen"
-      # "use MIN or MAX" does not match "Both `metric_aggregation` and `criterion` must be `ReductionCriterion`
-      "test_user_input_error"
-    ]
-    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # flaky on x86
       "test_gen_with_expanded_parameter_space"
     ];
