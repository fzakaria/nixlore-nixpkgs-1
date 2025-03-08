From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.buienradar: 1.0.7 -> 1.0.9
Date: Sat, 08 Mar 2025 00:02:32 +0000
Message-ID: <388084.patch.ffbd0e127ba0@nixpkgs.nixlore.dev>
In-Reply-To: <388084@nixpkgs.nixlore.dev>
References: <388084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388084/commits/ffbd0e127ba0c24f210569275fa94a4ad9ee84cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mjj4791/python-buienradar/compare/refs/tags/1.0.7...1.0.9

Changelog: https://github.com/mjj4791/python-buienradar/blob/1.0.9/CHANGLOG.rst
---
 .../python-modules/buienradar/default.nix     | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/buienradar/default.nix b/pkgs/development/python-modules/buienradar/default.nix
index cbaf33dfcd0f..30eb1ec3eefe 100644
--- a/pkgs/development/python-modules/buienradar/default.nix
+++ b/pkgs/development/python-modules/buienradar/default.nix
@@ -9,22 +9,25 @@
   vincenty,
   xmltodict,
   pytestCheckHook,
+  requests-mock,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "buienradar";
-  version = "1.0.7";
-  format = "setuptools";
+  version = "1.0.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjj4791";
     repo = "python-buienradar";
-    # https://github.com/mjj4791/python-buienradar/issues/14
     tag = version;
-    hash = "sha256-DwOysdA6B9DMH1j/1Oetx2rCgqwk/UggCdH0lBVS6Hw=";
+    hash = "sha256-DTdxzBe9fBOH5fHME++oq62xMtBKnjY7BCevwjl8VZ8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     docopt
     pytz
     requests
@@ -33,13 +36,30 @@ buildPythonPackage rec {
     xmltodict
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+    syrupy
+  ];
 
   disabledTests = [
     # require network connection
     "test_rain_data"
     "test_json_data"
     "test_xml_data"
+    # tests fail if run on a different day
+    "test_id_upper1"
+    "test_invalid_data"
+    "test_missing_data"
+    "test_readdata1_30"
+    "test_readdata1_60"
+    "test_readdata2_30"
+    "test_readdata2_60"
+    "test_readdata3"
+  ];
+
+  pytestFlagsArray = [
+    "--snapshot-warn-unused"
   ];
 
   pythonImportsCheck = [
