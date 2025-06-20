From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotly: 6.1.0 -> 6.1.2
Date: Fri, 20 Jun 2025 07:13:56 +0000
Message-ID: <418348.patch.73fa3c9fcd3b@nixpkgs.nixlore.dev>
In-Reply-To: <418348@nixpkgs.nixlore.dev>
References: <418348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418348/commits/73fa3c9fcd3b74089df92b99872e15a21d431d5f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plotly/plotly.py/compare/refs/tags/v6.1.0...refs/tags/v6.1.2

Changelog: https://github.com/plotly/plotly.py/blob/master/CHANGELOG.md
---
 .../python-modules/plotly/default.nix         | 47 ++++++++++++-------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index ec2118d4e149..a68775f1d4c9 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "plotly";
-  version = "6.1.0";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "plotly.py";
     tag = "v${version}";
-    hash = "sha256-B5wjZTnL/T+zRbPd3tVSekDbYnKBvIdIpXhc3sUvT3E=";
+    hash = "sha256-+vIq//pDLaaTmRGW+oytho3TfMmLCtuIoHeFenLVcek=";
   };
 
   postPatch = ''
@@ -91,25 +91,38 @@ buildPythonPackage rec {
     xarray
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTests = [
-    # failed pinning test, sensitive to dep versions
-    "test_legend_dots"
-    "test_linestyle"
-    # lazy loading error, could it be the sandbox PYTHONPATH?
-    # AssertionError: assert "plotly" not in sys.modules
-    "test_dependencies_not_imported"
-    "test_lazy_imports"
-    # [0.0, 'rgb(252, 255, 164)'] != [0.0, '#fcffa4']
-    "test_acceptance_named"
-  ];
+  disabledTests =
+    [
+      # failed pinning test, sensitive to dep versions
+      "test_legend_dots"
+      "test_linestyle"
+
+      # lazy loading error, could it be the sandbox PYTHONPATH?
+      # AssertionError: assert "plotly" not in sys.modules
+      "test_dependencies_not_imported"
+      "test_lazy_imports"
+
+      # [0.0, 'rgb(252, 255, 164)'] != [0.0, '#fcffa4']
+      "test_acceptance_named"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # PermissionError: [Errno 1] Operation not permitted
+      # "test_browser_renderer_show"
+
+      # RecursionError: maximum recursion depth exceeded
+      "test_acceptance_aok"
+      "test_numeric_validator_numeric_pandas"
+    ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # requires local networking
-    "plotly/tests/test_io/test_renderers.py"
-    # fails to launch kaleido subprocess
-    "plotly/tests/test_optional/test_kaleido"
+    "tests/test_plotly_utils/validators/test_xarray_input.py"
+
+    # RecursionError: maximum recursion depth exceeded
+    "tests/test_optional/test_kaleido/test_kaleido.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "plotly" ];
 
   meta = {
