From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.ax-platform: 0.4.3 -> 0.5.0
Date: Sat, 08 Feb 2025 17:22:24 +0000
Message-ID: <380409.patch.648f16acccab@nixpkgs.nixlore.dev>
In-Reply-To: <380409@nixpkgs.nixlore.dev>
References: <380409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380409/commits/648f16acccab363aa6a41e750107365bfccd5866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/facebook/Ax/releases/tag/0.5.0
---
 .../python-modules/ax-platform/default.nix    | 47 ++++++++++++-------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 513e6ec00184..80b8990474e6 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -13,17 +13,19 @@
   pyfakefs,
   pyre-extensions,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools-scm,
   setuptools,
   sqlalchemy,
+  tabulate,
   typeguard,
   yappi,
 }:
 
 buildPythonPackage rec {
   pname = "ax-platform";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -32,7 +34,7 @@ buildPythonPackage rec {
     owner = "facebook";
     repo = "ax";
     tag = version;
-    hash = "sha256-jmBjrtxqg4Iu3Qr0HRqjVfwURXzbJaGm+DBFNHYk/vA=";
+    hash = "sha256-CMKdnPvzQ9tvU9/01mRaWi/Beuyo19CtaXNJCoiwLOw=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
@@ -62,16 +64,13 @@ buildPythonPackage rec {
     mercurial
     pyfakefs
     pytestCheckHook
+    tabulate
     yappi
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTestPaths = [
     "ax/benchmark"
     "ax/runners/tests/test_torchx.py"
-    # requires pyre_extensions
-    "ax/telemetry/tests"
-    "ax/core/tests/test_utils.py"
-    "ax/early_stopping/tests/test_strategies.py"
     # broken with sqlalchemy 2
     "ax/core/tests/test_experiment.py"
     "ax/service/tests/test_ax_client.py"
@@ -80,16 +79,30 @@ buildPythonPackage rec {
     "ax/storage"
   ];
 
-  disabledTests = [
-    # exact comparison of floating points
-    "test_optimize_l0_homotopy"
-    # AssertionError: 5 != 2
-    "test_get_standard_plots_moo"
-    # AssertionError: Expected 'warning' to be called once. Called 3 times
-    "test_validate_kwarg_typing"
-    # uses torch.equal
-    "test_convert_observations"
-  ];
+  disabledTests =
+    [
+      # exact comparison of floating points
+      "test_optimize_l0_homotopy"
+      # AssertionError: 5 != 2
+      "test_get_standard_plots_moo"
+      # AssertionError: Expected 'warning' to be called once. Called 3 times
+      "test_validate_kwarg_typing"
+      # uses torch.equal
+      "test_convert_observations"
+      # broken with sqlalchemy 2
+      "test_sql_storage"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      #  Both `metric_aggregation` and `criterion` must be `ReductionCriterion`
+      "test_SingleDiagnosticBestModelSelector_max_mean"
+      "test_SingleDiagnosticBestModelSelector_min_mean"
+      "test_SingleDiagnosticBestModelSelector_min_min"
+      "test_SingleDiagnosticBestModelSelector_model_cv_kwargs"
+      "test_init"
+      "test_gen"
+      # "use MIN or MAX" does not match "Both `metric_aggregation` and `criterion` must be `ReductionCriterion`
+      "test_user_input_error"
+    ];
 
   pythonImportsCheck = [ "ax" ];
 
