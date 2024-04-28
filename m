From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.aiogram: refactor
Date: Sun, 28 Apr 2024 18:02:52 +0000
Message-ID: <307527.patch.b2559571414a@nixpkgs.nixlore.dev>
In-Reply-To: <307527@nixpkgs.nixlore.dev>
References: <307527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307527/commits/b2559571414a7c41f883ba0316520950005e47cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiogram/default.nix        | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index b3be6e4e17b9..04d415ca3d76 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -1,25 +1,25 @@
 { lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, pythonRelaxDepsHook
-, pytestCheckHook
+, aiofiles
 , aiohttp
 , aiohttp-socks
-, aiofiles
 , aresponses
 , babel
+, buildPythonPackage
 , certifi
+, fetchFromGitHub
+, gitUpdater
+, hatchling
 , magic-filter
 , pycryptodomex
+, pydantic
 , pytest-aiohttp
 , pytest-asyncio
 , pytest-lazy-fixture
-, redis
-, hatchling
-, pydantic
+, pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
 , pytz
-, gitUpdater
+, redis
 }:
 
 buildPythonPackage rec {
@@ -36,8 +36,11 @@ buildPythonPackage rec {
     hash = "sha256-NOaI01Lb969Lp/v38u2UipN9UbOQNJQEbN2JS3lmFno=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
+  ];
+
+  nativeBuildInputs = [
     pythonRelaxDepsHook
   ];
 
@@ -45,7 +48,7 @@ buildPythonPackage rec {
     "pydantic"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiofiles
     aiohttp
     babel
