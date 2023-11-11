From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zope-configuration: refactor
Date: Sat, 11 Nov 2023 18:16:55 +0000
Message-ID: <266888.patch.e5317b935259@nixpkgs.nixlore.dev>
In-Reply-To: <266888@nixpkgs.nixlore.dev>
References: <266888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266888/commits/e5317b9352594a61f0070f797f17974852e0cff7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-configuration/default.nix            | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zope-configuration/default.nix b/pkgs/development/python-modules/zope-configuration/default.nix
index ac2db40e0b13..c3593f46146c 100644
--- a/pkgs/development/python-modules/zope-configuration/default.nix
+++ b/pkgs/development/python-modules/zope-configuration/default.nix
@@ -1,8 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , zope-i18nmessageid
+, zope_interface
 , zope_schema
+, pytestCheckHook
+, zope_testing
 , zope_testrunner
 , manuel
 }:
@@ -10,6 +14,7 @@
 buildPythonPackage rec {
   pname = "zope-configuration";
   version = "4.4.1";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.configuration";
@@ -17,18 +22,39 @@ buildPythonPackage rec {
     hash = "sha256-giPqSvU5hmznqccwrH6xjlHRfrUVk6p3c7NZPI1tdgg=";
   };
 
-  nativeCheckInputs = [ zope_testrunner manuel ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ zope-i18nmessageid zope_schema ];
+  nativeCheckInputs = [
+    manuel
+    pytestCheckHook
+    zope_testing
+    zope_testrunner
+  ];
+
+  propagatedBuildInputs = [
+    zope-i18nmessageid
+    zope_interface
+    zope_schema
+  ];
 
   # Need to investigate how to run the tests with zope-testrunner
   doCheck = false;
 
+  pythonImportsCheck = [
+    "zope.configuration"
+  ];
+
+  pythonNamespaces = [
+    "zope"
+  ];
+
   meta = with lib; {
     description = "Zope Configuration Markup Language (ZCML)";
     homepage = "https://github.com/zopefoundation/zope.configuration";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.configuration/blob/${version}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
