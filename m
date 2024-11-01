From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 01 Nov 2024 03:09:32 +0000
Message-ID: <352776.patch.ba113f1827af@nixpkgs.nixlore.dev>
In-Reply-To: <352776@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776/commits/ba113f1827afdf85fed48fc2cee7333f2cc24768
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockfrost-python/default.nix             |  3 +--
 .../python-modules/pycardano/default.nix      | 25 +++++++++++++------
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/blockfrost-python/default.nix b/pkgs/development/python-modules/blockfrost-python/default.nix
index 5ed77e624adb..4e62fa272d65 100644
--- a/pkgs/development/python-modules/blockfrost-python/default.nix
+++ b/pkgs/development/python-modules/blockfrost-python/default.nix
@@ -11,8 +11,7 @@
 buildPythonPackage rec {
   pname = "blockfrost-python";
   version = "0.6.0";
-
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blockfrost";
diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
index 973b84f4c035..10653f821193 100644
--- a/pkgs/development/python-modules/pycardano/default.nix
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytestCheckHook,
   # Python deps
   blockfrost-python,
   cachetools,
@@ -12,12 +13,15 @@
   frozendict,
   frozenlist,
   mnemonic,
+  ogmios,
   poetry-core,
   pprintpp,
   pynacl,
+  requests,
   setuptools,
   typeguard,
   websocket-client,
+  websockets,
 }:
 
 let
@@ -34,18 +38,21 @@ let
 in
 buildPythonPackage rec {
   pname = "pycardano";
-  version = "0.11.1";
-
-  format = "pyproject";
+  version = "0.12.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Cardano";
     repo = "pycardano";
     rev = "v${version}";
-    hash = "sha256-OWm6ztt3s3DUbxDZqpvwTO6XwdY/57AI6Bc6x6kxH7k=";
+    hash = "sha256-0r1UP0HE1mI1+Z0L0vd+eKC7ZPreZasuyv4FC9/pw0o=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     blockfrost-python
     cachetools
     cbor2
@@ -55,15 +62,19 @@ buildPythonPackage rec {
     frozendict
     frozenlist
     mnemonic
+    ogmios
     poetry-core
     pprintpp
     pynacl
-    setuptools
+    requests
     typeguard
     websocket-client
+    websockets
   ];
 
-  pythonRelaxDeps = [ "typeguard" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pycardano" ];
 
