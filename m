From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rubicon-objc: fix build
Date: Sun, 16 Feb 2025 01:46:48 +0000
Message-ID: <382465.patch.ce8f2f3e6642@nixpkgs.nixlore.dev>
In-Reply-To: <382465@nixpkgs.nixlore.dev>
References: <382465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382465/commits/ce8f2f3e66428c59bd8f093bfcb77129f47ab642
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rubicon-objc/default.nix         | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
index 4fac09c2cf04..83fe9636748c 100644
--- a/pkgs/development/python-modules/rubicon-objc/default.nix
+++ b/pkgs/development/python-modules/rubicon-objc/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  darwin,
   fetchFromGitHub,
   pythonOlder,
   setuptools,
   setuptools-scm,
-  unittestCheckHook,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -14,7 +13,7 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "beeware";
@@ -25,8 +24,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==69.5.1" "setuptools" \
-      --replace-fail "setuptools_scm==8.0.4" "setuptools_scm"
+      --replace-fail "setuptools==75.7.0" "setuptools" \
+      --replace-fail "setuptools_scm==8.1.0" "setuptools_scm"
   '';
 
   build-system = [
@@ -38,9 +37,7 @@ buildPythonPackage rec {
     make -C tests/objc
   '';
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  checkInputs = [ darwin.apple_sdk.frameworks.Foundation ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "rubicon.objc" ];
 
