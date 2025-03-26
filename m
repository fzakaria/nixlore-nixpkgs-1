From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] python313Packages.apotile: enable tests
Date: Wed, 26 Mar 2025 01:31:38 +0000
Message-ID: <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/93364bdfa0675a8571526668c1e66cd14b589ff2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atopile/default.nix        | 82 +++++++++++++++++--
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index d23011337da9..87a79f26dbd4 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -50,9 +50,13 @@
 
   # tests
   pytestCheckHook,
-  pytest-xdist,
+
+  pytest-benchmark,
   pytest-timeout,
+  pytest-datafiles,
+  pytest-xdist,
   hypothesis,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -128,24 +132,86 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "atopile" ];
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    pytest-xdist
+    pytest-benchmark
+    pytest-datafiles
+    pytest-timeout
+    hypothesis
+  ];
+
   preCheck = ''
     # do not report worker logs to filee
     substituteInPlace test/conftest.py \
       --replace-fail "worker_id =" "worker_id = None #"
 
+    # unrecognized flags
     substituteInPlace pyproject.toml \
       --replace-fail "--html=artifacts/test-report.html" "" \
-      --replace-fail "--self-contained-html" ""
+      --replace-fail "--self-contained-html" "" \
+      --replace-fail "--numprocesses=auto" "" \
+
+    # Replace this function call that cause test to hang
+    substituteInPlace            \
+      test/cli/test_packages.py  \
+      test/library/test_names.py \
+      test/test_examples.py      \
+      test/test_parse_utils.py   \
+        --replace-fail "_repo_root()" "Path('$(pwd)')"
+
+    # Fix crash due to empty list in fixture tests
+    substituteInPlace            \
+      test/test_examples.py      \
+      test/test_parse_utils.py   \
+        --replace-fail "p.stem" "p.stem if isinstance(p, Path) else p"
   '';
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-xdist
-    pytest-timeout
-    hypothesis
+  disabledTestPaths = [
+    # timouts
+    "test/test_cli.py"
+    "test/cli/test_packages.py"
+    "test/end_to_end/test_net_naming.py"
+    "test/end_to_end/test_pcb_export.py"
+    "test/exporters/bom/test_bom.py"
+    "test/front_end/test_front_end_pick.py"
+    "test/libs/picker/test_pickers.py"
+  ];
+
+  disabledTests = [
+    # timeout
+    "test_build_error_logging"
+    "test_performance_mifs_bus_params"
+    "test_resistor"
+    "test_reserved_attrs"
+    # requires internet
+    "test_simple_pick"
+    "test_simple_negative_pick"
+    "test_jlcpcb_pick_resistor"
+    "test_jlcpcb_pick_capacitor"
+    "test_regression_rp2040_usb_diffpair_full"
+    "test_model_translations"
+    # type error
+    "test_alternate_trait_constructor_with_params"
+    "test_parameterised_trait_with_params"
+    "test_trait_alternate_constructor_precedence"
+    "test_trait_template_enum"
+    "test_trait_template_enum_invalid"
+    # failure
+    "test_solve_voltage_divider_complex"
+  ];
+
+  # in order to use pytest marker, we need to use ppytestFlagsArray
+  # using pytestFlags causes `ERROR: file or directory not found: slow`
+  pytestFlagsArray = [
+    "-m='not slow and not not_in_ci and not regression'"
+    "--timeout=10" # any test taking long, timouts with more than 60s
+    "--benchmark-disable"
+    "--tb=line"
   ];
 
-  doCheck = false; # test are hanging
+  doCheck = true;
 
   meta = {
     description = "Design circuit boards with code";
