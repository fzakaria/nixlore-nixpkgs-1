From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.txtorcon: switch to pypa builder
Date: Wed, 21 Aug 2024 03:08:53 +0000
Message-ID: <336229.patch.3134d8e0f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <336229@nixpkgs.nixlore.dev>
References: <336229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336229/commits/3134d8e0f9d43c53208b2f6fc1204f771a16be0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtorcon/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index 6fafeaaef938..c41d50e4e1df 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -6,11 +6,11 @@
   cryptography,
   fetchPypi,
   geoip,
-  incremental,
   lsof,
   mock,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   twisted,
   zope-interface,
 }:
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "txtorcon";
   version = "24.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -27,10 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-vv4ZE42cjFMHtu5tT+RG0MIB/9HMQErrJl7ZAwmXitA=";
   };
 
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
-    incremental
     twisted
     automat
     zope-interface
@@ -45,6 +45,8 @@ buildPythonPackage rec {
 
   doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
 
+  pythonImportsCheck = [ "txtorcon" ];
+
   meta = with lib; {
     description = "Twisted-based Tor controller client, with state-tracking and configuration abstractions";
     homepage = "https://github.com/meejah/txtorcon";
