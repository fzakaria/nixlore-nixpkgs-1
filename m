From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] python312Packages.zope-component: refactor
Date: Mon, 30 Dec 2024 09:22:53 +0000
Message-ID: <369331.patch.72591df33c69@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/72591df33c690d08ac71b9719f5ddd6270b3d1ce
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-component/default.nix | 54 ++++++++++++++-----
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zope-component/default.nix b/pkgs/development/python-modules/zope-component/default.nix
index db6a96e7fd62..81f90593b528 100644
--- a/pkgs/development/python-modules/zope-component/default.nix
+++ b/pkgs/development/python-modules/zope-component/default.nix
@@ -2,19 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  zope-configuration,
-  zope-deferredimport,
-  zope-deprecation,
+  setuptools,
   zope-event,
   zope-hookable,
-  zope-i18nmessageid,
   zope-interface,
+  persistent,
+  zope-configuration,
+  zope-i18nmessageid,
+  zope-location,
+  zope-proxy,
+  zope-security,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "zope-component";
   version = "6.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.component";
@@ -22,26 +26,48 @@ buildPythonPackage rec {
     hash = "sha256-mgoEcq0gG5S0/mdBzprCwwuLsixRYHe/A2kt7E37aQY=";
   };
 
-  propagatedBuildInputs = [
-    zope-configuration
-    zope-deferredimport
-    zope-deprecation
+  build-system = [ setuptools ];
+
+  dependencies = [
     zope-event
     zope-hookable
-    zope-i18nmessageid
     zope-interface
   ];
 
-  # ignore tests because of a circular dependency on zope-security
-  doCheck = false;
+  optional-dependencies = {
+    persistentregistry = [ persistent ];
+    security = [
+      zope-location
+      zope-proxy
+      zope-security
+    ];
+    zcml = [
+      zope-configuration
+      zope-i18nmessageid
+    ];
+  };
 
   pythonImportsCheck = [ "zope.component" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    unittestCheckHook
+    zope-configuration
+  ];
+
+  unittestFlagsArray = [ "src/zope/component/tests" ];
+
+  # AssertionError: 'test_interface.IFoo' != 'zope.component.tests.test_interface.IFoo'
+  preCheck = ''
+    rm src/zope/component/tests/test_interface.py
+  '';
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.component";
     description = "Zope Component Architecture";
     changelog = "https://github.com/zopefoundation/zope.component/blob/${version}/CHANGES.rst";
-    license = licenses.zpl20;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
