From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.zope-testing: refactor
Date: Sun, 12 Nov 2023 04:47:31 +0000
Message-ID: <266970.patch.15e9135dd7ca@nixpkgs.nixlore.dev>
In-Reply-To: <266970@nixpkgs.nixlore.dev>
References: <266970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266970/commits/15e9135dd7ca912ee014344af13da1e7711cfe57
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-testing/default.nix   | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/zope-testing/default.nix b/pkgs/development/python-modules/zope-testing/default.nix
index d742f674478a..65672118e4ef 100644
--- a/pkgs/development/python-modules/zope-testing/default.nix
+++ b/pkgs/development/python-modules/zope-testing/default.nix
@@ -2,14 +2,14 @@
 , buildPythonPackage
 , fetchPypi
 , isPyPy
-, zope_interface
-, zope_exceptions
-, zope_location
+, setuptools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zope-testing";
   version = "5.0.1";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.testing";
@@ -17,15 +17,33 @@ buildPythonPackage rec {
     hash = "sha256-6HzQ2NZmVzza8TOBare5vuyAGmSoZZXBnLX+mS7z1kk=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   doCheck = !isPyPy;
 
-  propagatedBuildInputs = [ zope_interface zope_exceptions zope_location ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "src/zope/testing/tests.py"
+  ];
+
+  pythonImportsCheck = [
+    "zope.testing"
+  ];
+
+  pythonNamespaces = [
+    "zope"
+  ];
 
   meta = with lib; {
     description = "Zope testing helpers";
-    homepage =  "http://pypi.python.org/pypi/zope.testing";
-    license = licenses.zpl20;
+    homepage =  "https://github.com/zopefoundation/zope.testing";
+    changelog = "https://github.com/zopefoundation/zope.testing/blob/${version}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
