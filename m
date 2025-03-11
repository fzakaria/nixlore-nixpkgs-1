From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python313Packages.pysmartthings: 2.7.0 -> 2.7.2
Date: Tue, 11 Mar 2025 17:24:17 +0000
Message-ID: <389025.patch.6945cee1fabb@nixpkgs.nixlore.dev>
In-Reply-To: <389025@nixpkgs.nixlore.dev>
References: <389025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389025/commits/6945cee1fabb04f97e471c661b1ee312744f7937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrewsayre/pysmartthings/compare/v2.7.0...v2.7.2

Changelog: https://github.com/andrewsayre/pysmartthings/releases/tag/v2.7.2
---
 pkgs/development/python-modules/pysmartthings/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
index 2dc9bd80fdc6..a900ab059c73 100644
--- a/pkgs/development/python-modules/pysmartthings/default.nix
+++ b/pkgs/development/python-modules/pysmartthings/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   aiohttp,
+  aiohttp-sse-client2,
   aioresponses,
-  aiosseclient,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pysmartthings";
-  version = "2.7.0";
+  version = "2.7.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,14 +27,14 @@ buildPythonPackage rec {
     owner = "andrewsayre";
     repo = "pysmartthings";
     rev = "v${version}";
-    hash = "sha256-ocLJWefXGq2gk6EBi5cKP8kdNBkPiF4I4NXFAaIkAjs=";
+    hash = "sha256-2MBm0I9dBr2N5iorN9BSKecHLnvmiTmcsIuGjDIWIKQ=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
     aiohttp
-    aiosseclient
+    aiohttp-sse-client2
     mashumaro
     orjson
     yarl
