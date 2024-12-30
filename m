From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] python312Packages.zope-filerepresentation: refactor
Date: Mon, 30 Dec 2024 09:23:01 +0000
Message-ID: <369331.patch.9f5143931680@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/9f5143931680937243771a209a9eaa096e2b4d83
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-filerepresentation/default.nix       | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zope-filerepresentation/default.nix b/pkgs/development/python-modules/zope-filerepresentation/default.nix
index 347b634831f4..c4ab3f139014 100644
--- a/pkgs/development/python-modules/zope-filerepresentation/default.nix
+++ b/pkgs/development/python-modules/zope-filerepresentation/default.nix
@@ -2,32 +2,43 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   zope-schema,
   zope-interface,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.filerepresentation";
+  pname = "zope-filerepresentation";
   version = "6.0";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "zope.filerepresentation";
+    inherit version;
     hash = "sha256-yza3iGspJ2+C8WhfPykfQjXmac2HhdFHQtRl0Trvaqs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     zope-interface
     zope-schema
   ];
 
-  checkPhase = ''
-    cd src/zope/filerepresentation && python -m unittest
-  '';
+  pythonImportsCheck = [ "zope.filerepresentation" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  unittestFlagsArray = [ "src/zope/filerepresentation" ];
+
+  pythonNamespaces = [ "zope" ];
 
-  meta = with lib; {
-    homepage = "https://zopefilerepresentation.readthedocs.io/";
+  meta = {
+    homepage = "https://github.com/zopefoundation/zope.filerepresentation";
     description = "File-system Representation Interfaces";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.filerepresentation/blob/${version}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
