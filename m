From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] python312Packages.zope-schema: refactor
Date: Mon, 30 Dec 2024 09:22:49 +0000
Message-ID: <369331.patch.ac4d0ff3b6e3@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/ac4d0ff3b6e3508eb283bea178d2778ad715e848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-schema/default.nix    | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/zope-schema/default.nix b/pkgs/development/python-modules/zope-schema/default.nix
index a1f4a8f263f7..739e55795ced 100644
--- a/pkgs/development/python-modules/zope-schema/default.nix
+++ b/pkgs/development/python-modules/zope-schema/default.nix
@@ -1,38 +1,49 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  zope-location,
+  fetchFromGitHub,
+  setuptools,
   zope-event,
   zope-interface,
-  zope-testing,
+  unittestCheckHook,
+  zope-i18nmessageid,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.schema";
+  pname = "zope-schema";
   version = "7.0.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6tTbywM1TU5BDJo7kERR60TZAlR1Gxy97fSmGu3p+7k=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.schema";
+    tag = version;
+    hash = "sha256-aUjlSgMfoKQdE0ta8jxNjh+L7OKkfOVvUWnvhx+QRsI=";
   };
 
-  propagatedBuildInputs = [
-    zope-location
+  build-system = [ setuptools ];
+
+  dependencies = [
     zope-event
     zope-interface
-    zope-testing
   ];
 
-  # ImportError: No module named 'zope.event'
-  # even though zope-event has been included.
-  # Package seems to work fine.
-  doCheck = false;
+  pythonImportsCheck = [ "zope.schema" ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+    zope-i18nmessageid
+  ];
+
+  unittestFlagsArray = [ "src/zope/schema/tests" ];
+
+  pythonNamespaces = [ "zope" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.schema";
     description = "zope.interface extension for defining data schemas";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.schema/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
