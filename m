From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.21.3 -> 3.21.5
Date: Sat, 12 Dec 2026 03:22:22 +0000
Message-ID: <601149.patch.b5b688168ad2@nixpkgs.nixlore.dev>
In-Reply-To: <601149@nixpkgs.nixlore.dev>
References: <601149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601149/commits/b5b688168ad2c69af57cca9a922b79946b545b2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/niquests/compare/v3.21.3...v3.21.5

Changelog: https://github.com/jawah/niquests/blob/v3.21.5/HISTORY.md
---
 pkgs/development/python-modules/niquests/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index f00ba20aeb59..8bebb3f8088d 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   hatchling,
   lib,
-  orjson,
+  meteorjson,
   pytest-asyncio,
   pytest-httpbin,
   pytestCheckHook,
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "niquests";
-  version = "3.21.3";
+  version = "3.21.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "niquests";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UzT2fUuhFxjGHsNFH3v8DZisrByHpgqGp7M6BjG3nVY=";
+    hash = "sha256-lOEuQpMJSzgKt8jw4swgxpmYoZAMROdF964/4nyxr6U=";
   };
 
   build-system = [ hatchling ];
@@ -45,17 +45,16 @@ buildPythonPackage (finalAttrs: {
       zstd
       ;
     full = [
-      orjson
+      meteorjson
     ]
     ++ urllib3-future.optional-dependencies.brotli
     ++ urllib3-future.optional-dependencies.socks
-    ++ urllib3-future.optional-dependencies.qh3
     ++ urllib3-future.optional-dependencies.ws
     ++ urllib3-future.optional-dependencies.zstd;
     http3 = urllib3-future.optional-dependencies.qh3;
     ocsp = urllib3-future.optional-dependencies.qh3;
     speedups = [
-      orjson
+      meteorjson
     ]
     ++ urllib3-future.optional-dependencies.brotli
     ++ urllib3-future.optional-dependencies.zstd;
