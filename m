From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.plone-testing: 9.0.1 -> 9.0.3
Date: Wed, 01 Jan 2025 05:09:59 +0000
Message-ID: <369863.patch.17f61f920187@nixpkgs.nixlore.dev>
In-Reply-To: <369863@nixpkgs.nixlore.dev>
References: <369863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369863/commits/17f61f92018795d025b8789829297a2405f56132
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plone/plone.testing/compare/9.0.1...9.0.3
---
 .../python-modules/plone-testing/default.nix  | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/plone-testing/default.nix b/pkgs/development/python-modules/plone-testing/default.nix
index daa68e31afa1..85d9be0ef40b 100644
--- a/pkgs/development/python-modules/plone-testing/default.nix
+++ b/pkgs/development/python-modules/plone-testing/default.nix
@@ -1,33 +1,41 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  six,
+  fetchFromGitHub,
   zope-testing,
   setuptools,
 }:
 
 buildPythonPackage rec {
-  pname = "plone.testing";
-  version = "9.0.1";
+  pname = "plone-testing";
+  version = "9.0.3";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xdzm4LG/W5ziYXaXbCOfQbZYZvaUUih3lWhkLzWqeUc=";
+  src = fetchFromGitHub {
+    owner = "plone";
+    repo = "plone.testing";
+    tag = version;
+    hash = "sha256-EjKKwLUBhzjtk3stHkdUDsteXQGJcrwdu9EEA4FFK1w=";
   };
 
-  propagatedBuildInputs = [
-    six
+  build-system = [ setuptools ];
+
+  dependencies = [
     setuptools
     zope-testing
   ];
 
+  pythonImportsCheck = [ "plone.testing" ];
+
   # Huge amount of testing dependencies (including Zope2)
   doCheck = false;
 
+  pythonNamespaces = [ "plone" ];
+
   meta = {
     description = "Testing infrastructure for Zope and Plone projects";
     homepage = "https://github.com/plone/plone.testing";
+    changelog = "https://github.com/plone/plone.testing/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
   };
 }
