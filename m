From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python311Packages.cliff: use pyproject = true
Date: Sat, 27 Jul 2024 19:18:20 +0000
Message-ID: <330486.patch.d2aa861baf2f@nixpkgs.nixlore.dev>
In-Reply-To: <330486@nixpkgs.nixlore.dev>
References: <330486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330486/commits/d2aa861baf2fa5c611ac7ffa9280162dda1ab2f2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cliff/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index cca72fa51ef0..88c01daa680c 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -11,6 +11,7 @@
   prettytable,
   pyparsing,
   pyyaml,
+  setuptools,
   stevedore,
   sphinx,
   callPackage,
@@ -19,7 +20,7 @@
 buildPythonPackage rec {
   pname = "cliff";
   version = "4.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -32,13 +33,14 @@ buildPythonPackage rec {
     rm test-requirements.txt
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     installShellFiles
     openstackdocstheme
+    setuptools
     sphinx
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     autopage
     cmd2
     importlib-metadata
