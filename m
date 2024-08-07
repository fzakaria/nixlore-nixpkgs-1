From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.aioswitcher: 4.0.0 -> 4.0.3
Date: Wed, 07 Aug 2024 10:02:56 +0000
Message-ID: <332965.patch.4d07f844ab19@nixpkgs.nixlore.dev>
In-Reply-To: <332965@nixpkgs.nixlore.dev>
References: <332965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332965/commits/4d07f844ab1989eae517d983532db066fe77b593
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TomerFi/aioswitcher/compare/refs/tags/4.0.0...4.0.3

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/4.0.3
---
 .../python-modules/aioswitcher/default.nix         | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 88a3dbec27cb..e8a5c4e3ba29 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   assertpy,
   buildPythonPackage,
   fetchFromGitHub,
@@ -9,18 +10,15 @@
   pytest-asyncio,
   pytest-mockservers,
   pytest-resource-path,
-  pytest-sugar,
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
-  requests,
   time-machine,
-  types-requests,
 }:
 
 buildPythonPackage rec {
   pname = "aioswitcher";
-  version = "4.0.0";
+  version = "4.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,17 +27,18 @@ buildPythonPackage rec {
     owner = "TomerFi";
     repo = "aioswitcher";
     rev = "refs/tags/${version}";
-    hash = "sha256-a6Sl36X+r6mVqRAcO0C2f4CT/FDPF7r3VHnQp3328qo=";
+    hash = "sha256-QSnroxVHlfZd6QDaqUTMyoctiEsxWmGmFxzql1YIAD0=";
   };
 
   __darwinAllowLocalNetworking = true;
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   dependencies = [
+    aiohttp
     pycryptodome
-    requests
-    types-requests
   ];
 
   preCheck = ''
@@ -52,7 +51,6 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-mockservers
     pytest-resource-path
-    pytest-sugar
     pytestCheckHook
     time-machine
   ];
