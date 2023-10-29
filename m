From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.shap: refactor to pytestCheckXfailHook, unbreak
Date: Sun, 29 Oct 2023 14:21:54 +0000
Message-ID: <264175.patch.5fcbc1b2e355@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/5fcbc1b2e35573ff6a357894aeee14e8f00ecd78
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shap/default.nix           | 40 +++++--------------
 1 file changed, 9 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index cc042fcd4f52..07cbaf9ae19d 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
+, pytestCheckXfailHook
 , pythonOlder
 , writeText
 , catboost
@@ -65,38 +65,10 @@ buildPythonPackage rec {
     others = [ lime ];
   };
 
-  preCheck = let
-    # This pytest hook mocks and catches attempts at accessing the network
-    # tests that try to access the network will raise, get caught, be marked as skipped and tagged as xfailed.
-    conftestSkipNetworkErrors = writeText "conftest.py" ''
-      from _pytest.runner import pytest_runtest_makereport as orig_pytest_runtest_makereport
-      import urllib, requests, transformers
-
-      class NetworkAccessDeniedError(RuntimeError): pass
-      def deny_network_access(*a, **kw):
-        raise NetworkAccessDeniedError
-
-      requests.head = deny_network_access
-      requests.get  = deny_network_access
-      urllib.request.urlopen = deny_network_access
-      urllib.request.Request = deny_network_access
-      transformers.AutoTokenizer.from_pretrained = deny_network_access
-
-      def pytest_runtest_makereport(item, call):
-        tr = orig_pytest_runtest_makereport(item, call)
-        if call.excinfo is not None and call.excinfo.type is NetworkAccessDeniedError:
-            tr.outcome = 'skipped'
-            tr.wasxfail = "reason: Requires network access."
-        return tr
-    '';
-  in ''
+  preCheck = ''
     export HOME=$TMPDIR
     # when importing the local copy the extension is not found
     rm -r shap
-
-    # Add pytest hook skipping tests that access network.
-    # These tests are marked as "Expected fail" (xfail)
-    cat ${conftestSkipNetworkErrors} >> tests/conftest.py
   '';
 
   nativeCheckInputs = [
@@ -104,7 +76,7 @@ buildPythonPackage rec {
     matplotlib
     nose
     pytest-mpl
-    pytestCheckHook
+    pytestCheckXfailHook
     # optional dependencies, which only serve to enable more tests:
     catboost
     lightgbm
@@ -116,6 +88,10 @@ buildPythonPackage rec {
     xgboost
   ];
 
+  pytestExtraXfailEndpoints = [
+    "transformers:AutoTokenizer.from_pretrained"
+  ];
+
   disabledTestPaths = [
     # The resulting plots look sane, but does not match pixel-perfectly with the baseline.
     # Likely due to a matplotlib version mismatch, different backend, or due to missing fonts.
@@ -129,6 +105,8 @@ buildPythonPackage rec {
     "test_random_summary_layered_violin_with_data2"
     "test_random_summary_violin_with_data2"
     "test_simple_bar_with_cohorts_dict"
+    # https://github.com/shap/shap/issues/2960
+    "test_xgboost_classifier_independent_margin"
   ];
 
   pythonImportsCheck = [
