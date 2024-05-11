From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.trafilatura: refactor
Date: Sat, 11 May 2024 20:31:22 +0000
Message-ID: <310924.patch.a8e2c36b8f74@nixpkgs.nixlore.dev>
In-Reply-To: <310924@nixpkgs.nixlore.dev>
References: <310924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310924/commits/a8e2c36b8f74805b7f802b1997b19f1090fd09ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trafilatura/default.nix    | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 1182924dd164..161f7e53969f 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -1,16 +1,16 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, pytestCheckHook
-, pythonOlder
 , certifi
 , charset-normalizer
 , courlan
+, fetchPypi
 , htmldate
 , justext
 , lxml
-, urllib3
+, pytestCheckHook
+, pythonOlder
 , setuptools
+, urllib3
 }:
 
 buildPythonPackage rec {
@@ -25,11 +25,20 @@ buildPythonPackage rec {
     hash = "sha256-5oM9KauKE+2FOTfXyR5oaLxi774QIUrCsQZDbdI9FBI=";
   };
 
-  nativeBuildInputs = [
+  # Patch out gui cli because it is not supported in this packaging and
+  # nixify path to the trafilatura binary in the test suite
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"trafilatura_gui=trafilatura.gui:main",' ""
+    substituteInPlace tests/cli_tests.py \
+      --replace-fail "trafilatura_bin = 'trafilatura'" "trafilatura_bin = '$out/bin/trafilatura'"
+  '';
+
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     certifi
     charset-normalizer
     courlan
@@ -56,15 +65,6 @@ buildPythonPackage rec {
     "test_whole"
   ];
 
-  # patch out gui cli because it is not supported in this packaging
-  # nixify path to the trafilatura binary in the test suite
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"trafilatura_gui=trafilatura.gui:main",' ""
-    substituteInPlace tests/cli_tests.py \
-      --replace-fail "trafilatura_bin = 'trafilatura'" "trafilatura_bin = '$out/bin/trafilatura'"
-  '';
-
   pythonImportsCheck = [
     "trafilatura"
   ];
