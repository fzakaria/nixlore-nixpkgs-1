From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] python312Packages.zope-configuration: 5.0.1 -> 6.0
Date: Mon, 30 Dec 2024 09:22:41 +0000
Message-ID: <369331.patch.4aa504148c5e@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/4aa504148c5e67f790c0b0b2ac73df68592b134a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.configuration/blob/6.0/CHANGES.rst
---
 .../zope-configuration/default.nix            | 47 +++++++++----------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/zope-configuration/default.nix b/pkgs/development/python-modules/zope-configuration/default.nix
index c658412f6b3d..bd10c096a65e 100644
--- a/pkgs/development/python-modules/zope-configuration/default.nix
+++ b/pkgs/development/python-modules/zope-configuration/default.nix
@@ -1,51 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  fetchFromGitHub,
+  python,
   setuptools,
   zope-i18nmessageid,
   zope-interface,
   zope-schema,
-  pytestCheckHook,
-  zope-testing,
-  zope-testrunner,
-  manuel,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "zope-configuration";
-  version = "5.0.1";
+  version = "6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "zope.configuration";
-    inherit version;
-    hash = "sha256-81h36tXpmANjhdLdxGkZ6ryZjmmcBZh5ZPFxrY3ZJxs=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.configuration";
+    tag = version;
+    hash = "sha256-dkEVIHaXk/oP4uYYzI1hgSnPZXBMDjDu97zmOXnj9NA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools < 74" "setuptools"
+  '';
 
-  nativeCheckInputs = [
-    manuel
-    pytestCheckHook
-    zope-testing
-    zope-testrunner
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     zope-i18nmessageid
     zope-interface
     zope-schema
   ];
 
-  # Need to investigate how to run the tests with zope-testrunner
-  doCheck = false;
-
   pythonImportsCheck = [ "zope.configuration" ];
 
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  preCheck = ''
+    cd $out/${python.sitePackages}/zope/
+  '';
+
+  unittestFlagsArray = [ "configuration/tests" ];
+
   pythonNamespaces = [ "zope" ];
 
   meta = with lib; {
