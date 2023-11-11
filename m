From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zope-dottedname: refactor
Date: Sat, 11 Nov 2023 18:29:21 +0000
Message-ID: <266889.patch.f5cfec68e8f1@nixpkgs.nixlore.dev>
In-Reply-To: <266889@nixpkgs.nixlore.dev>
References: <266889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266889/commits/f5cfec68e8f161599c7783e74302bb8b7a51b7db
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-dottedname/default.nix               | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-dottedname/default.nix b/pkgs/development/python-modules/zope-dottedname/default.nix
index d3155576ea50..72e2448e15b8 100644
--- a/pkgs/development/python-modules/zope-dottedname/default.nix
+++ b/pkgs/development/python-modules/zope-dottedname/default.nix
@@ -1,11 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zope-dottedname";
   version = "5.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.dottedname";
@@ -13,11 +16,31 @@ buildPythonPackage rec {
     hash = "sha256-mfWDqAKFhqtMIXlGE+QR0BDNCZF/RdqXa9/udI87++w=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "src/zope/dottedname/tests.py"
+  ];
+
+  pythonImportsCheck = [
+    "zope.dottedname"
+  ];
+
+  pythonNamespaces = [
+    "zope"
+  ];
+
   meta = with lib; {
-    homepage = "http://pypi.python.org/pypi/zope.dottedname";
+    homepage = "https://github.com/zopefoundation/zope.dottedname";
     description = "Resolver for Python dotted names";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.dottedname/blob/${version}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
