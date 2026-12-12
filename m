From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.21.3 -> 3.21.5
Date: Sat, 12 Dec 2026 03:22:22 +0000
Message-ID: <601149.patch.4adea64ad520@nixpkgs.nixlore.dev>
In-Reply-To: <601149@nixpkgs.nixlore.dev>
References: <601149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601149/commits/4adea64ad5209cf5010de7e364625efe3972a736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/niquests/compare/v3.21.3...v3.21.5

Changelog: https://github.com/jawah/niquests/blob/v3.21.5/HISTORY.md
---
 .../development/python-modules/niquests/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index f00ba20aeb59..deb078f951c7 100644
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
@@ -39,23 +39,24 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     inherit (urllib3-future.optional-dependencies)
       brotli
+      rtls
       socks
       ws
       ws-fast
       zstd
       ;
     full = [
-      orjson
+      meteorjson
     ]
     ++ urllib3-future.optional-dependencies.brotli
+    ++ urllib3-future.optional-dependencies.rtls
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
