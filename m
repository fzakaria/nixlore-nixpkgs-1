From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] python312Packages.zope-lifecycleevent: refactor
Date: Mon, 30 Dec 2024 09:22:59 +0000
Message-ID: <369331.patch.b8bcb1f21f38@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/b8bcb1f21f387a76bce6885f737cb033b3ae36e1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-lifecycleevent/default.nix           | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/zope-lifecycleevent/default.nix b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
index 03f1a5cf111e..05c8fc237b97 100644
--- a/pkgs/development/python-modules/zope-lifecycleevent/default.nix
+++ b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
@@ -2,10 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   setuptools,
   zope-event,
   zope-interface,
+  unittestCheckHook,
+  zope-component,
+  zope-testing,
 }:
 
 buildPythonPackage rec {
@@ -13,34 +15,39 @@ buildPythonPackage rec {
   version = "5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "zope.lifecycleevent";
     inherit version;
     hash = "sha256-6tP7SW52FPm1adFtrUt4BSsKwhh1utjWbKNQNS2bb50=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     zope-event
     zope-interface
   ];
 
-  # namespace colides with local directory
-  doCheck = false;
-
   pythonImportsCheck = [
     "zope.lifecycleevent"
     "zope.interface"
   ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    unittestCheckHook
+    zope-component
+    zope-testing
+  ];
+
+  unittestFlagsArray = [ "src/zope/lifecycleevent" ];
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.lifecycleevent";
     description = "Object life-cycle events";
     changelog = "https://github.com/zopefoundation/zope.lifecycleevent/blob/${version}/CHANGES.rst";
-    license = licenses.zpl21;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
