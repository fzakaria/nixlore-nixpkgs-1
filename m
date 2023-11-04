From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python311Packages.zope-event: refactor
Date: Sat, 04 Nov 2023 05:38:00 +0000
Message-ID: <265392.patch.164663147ccd@nixpkgs.nixlore.dev>
In-Reply-To: <265392@nixpkgs.nixlore.dev>
References: <265392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265392/commits/164663147ccd5ab57ed76a6757ec29f78ac44d3c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-event/default.nix     | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-event/default.nix b/pkgs/development/python-modules/zope-event/default.nix
index 61fceb1f9764..8bca9e9e35e8 100644
--- a/pkgs/development/python-modules/zope-event/default.nix
+++ b/pkgs/development/python-modules/zope-event/default.nix
@@ -1,11 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zope-event";
   version = "4.6";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.event";
@@ -13,11 +16,31 @@ buildPythonPackage rec {
     hash = "sha256-gdmIEwRvyGzEE242mP7mKKMoL5wyDbGGWMIXSSNfzoA=";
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
+    "src/zope/event/tests.py"
+  ];
+
+  pythonImportsCheck = [
+    "zope.event"
+  ];
+
+  pythonNamespaces = [
+    "zope"
+  ];
+
   meta = with lib; {
     description = "An event publishing system";
     homepage = "https://pypi.org/project/zope.event/";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.event/blob/${src}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
