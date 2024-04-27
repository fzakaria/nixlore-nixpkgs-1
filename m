From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python312Packages.aiogram: refactor
Date: Sat, 27 Apr 2024 20:10:59 +0000
Message-ID: <307295.patch.ef3a25a5f134@nixpkgs.nixlore.dev>
In-Reply-To: <307295@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295/commits/ef3a25a5f134ea1ab5fd9ddeb282a913fc828aa1
X-GitHub-Login: WGUNDERWOOD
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
