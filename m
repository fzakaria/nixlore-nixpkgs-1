From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pywebpush: 1.14.1 -> 2.0.0
Date: Fri, 29 Mar 2024 17:10:28 +0000
Message-ID: <300038.patch.c782d7704c35@nixpkgs.nixlore.dev>
In-Reply-To: <300038@nixpkgs.nixlore.dev>
References: <300038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300038/commits/c782d7704c352258f0dec71fb8c2addfddd8fb8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/web-push-libs/pywebpush/releases/tag/2.0.0
---
 .../python-modules/pywebpush/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pywebpush/default.nix b/pkgs/development/python-modules/pywebpush/default.nix
index d5d057446ae9..ebb3313b20c5 100644
--- a/pkgs/development/python-modules/pywebpush/default.nix
+++ b/pkgs/development/python-modules/pywebpush/default.nix
@@ -1,13 +1,13 @@
 { lib
+, aiohttp
 , buildPythonPackage
-, coverage
 , cryptography
 , fetchPypi
-, flake8
 , http-ece
 , mock
 , py-vapid
 , pytestCheckHook
+, pythonOlder
 , requests
 , setuptools
 , six
@@ -15,12 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pywebpush";
-  version = "1.14.1";
+  version = "2.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.6";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+I1+K/XofGFt+wS4yVwRkjjFEWWbAvc17nfMFoQoVe4=";
+    hash = "sha256-A8zD6XW2A3S3Y0xJVZVha+Ujvyx9oNl26E/amsjGMwE=";
   };
 
   build-system = [
@@ -28,6 +30,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiohttp
     cryptography
     http-ece
     py-vapid
@@ -36,8 +39,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    coverage
-    flake8
     mock
     pytestCheckHook
   ];
