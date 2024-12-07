From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylamarzocco: 1.2.11 -> 1.3.2
Date: Sat, 07 Dec 2024 00:16:45 +0000
Message-ID: <362631.patch.0631a11eede0@nixpkgs.nixlore.dev>
In-Reply-To: <362631@nixpkgs.nixlore.dev>
References: <362631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362631/commits/0631a11eede0340af3f3654c96fc441493f6dbef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/pylamarzocco/compare/refs/tags/v1.2.11...v1.3.2

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v1.3.2
---
 .../python-modules/pylamarzocco/default.nix      | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index c749212aa0b9..d3196bb45b64 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -1,21 +1,20 @@
 {
   lib,
-  authlib,
+  aiohttp,
+  aioresponses,
   bleak,
   buildPythonPackage,
   fetchFromGitHub,
-  httpx,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
   setuptools,
   syrupy,
-  websockets,
 }:
 
 buildPythonPackage rec {
   pname = "pylamarzocco";
-  version = "1.2.11";
+  version = "1.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,25 +23,24 @@ buildPythonPackage rec {
     owner = "zweckj";
     repo = "pylamarzocco";
     rev = "refs/tags/v${version}";
-    hash = "sha256-iRxn4xAP5b/2byeWbYm6mQwAu1TUmJgOVEqm/bZT9Xw=";
+    hash = "sha256-ngTVm1tfs42pXGIQh8Hy8d7UY3D/skCZkbKr6AACYH0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    authlib
+    aiohttp
     bleak
-    httpx
-    websockets
   ];
 
   nativeCheckInputs = [
+    aioresponses
     pytest-asyncio
     pytestCheckHook
     syrupy
   ];
 
-  pythonImportsCheck = [ "lmcloud" ];
+  pythonImportsCheck = [ "pylamarzocco" ];
 
   meta = with lib; {
     description = "Library to interface with La Marzocco's cloud";
