From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiopvpc: remove backports-zoneinfo
Date: Fri, 09 Aug 2024 14:00:33 +0000
Message-ID: <333459.patch.7b3b79460904@nixpkgs.nixlore.dev>
In-Reply-To: <333459@nixpkgs.nixlore.dev>
References: <333459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333459/commits/7b3b7946090469ebc510782ea6d7e9d58f870279
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopvpc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
index 82c5f0ab124b..2bfae84e1e76 100644
--- a/pkgs/development/python-modules/aiopvpc/default.nix
+++ b/pkgs/development/python-modules/aiopvpc/default.nix
@@ -2,7 +2,6 @@
   lib,
   aiohttp,
   async-timeout,
-  backports-zoneinfo,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
@@ -18,7 +17,7 @@ buildPythonPackage rec {
   version = "4.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "azogue";
@@ -37,7 +36,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     async-timeout
-  ] ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
