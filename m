From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] python312Packages.zope-size: refactor
Date: Mon, 30 Dec 2024 09:22:45 +0000
Message-ID: <369331.patch.270f14c060ed@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/270f14c060ed483b528b8e07c5152db468bb702b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-size/default.nix      | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zope-size/default.nix b/pkgs/development/python-modules/zope-size/default.nix
index d526d01e3fa0..36e009c142e6 100644
--- a/pkgs/development/python-modules/zope-size/default.nix
+++ b/pkgs/development/python-modules/zope-size/default.nix
@@ -2,28 +2,49 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   zope-i18nmessageid,
   zope-interface,
+  unittestCheckHook,
+  zope-component,
+  zope-security,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.size";
+  pname = "zope-size";
   version = "5.0";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "zope.size";
+    inherit version;
     hash = "sha256-sVRT40+Bb/VFmtg82TUCmqWBxqRTRj4DxeLZe9IKQyo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     zope-i18nmessageid
     zope-interface
   ];
 
-  meta = with lib; {
+  pythonImportsCheck = [ "zope.size" ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+    zope-component
+    zope-security
+  ];
+
+  unittestFlagsArray = [ "src/zope/size" ];
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.size";
     description = "Interfaces and simple adapter that give the size of an object";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.size/blob/${version}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
