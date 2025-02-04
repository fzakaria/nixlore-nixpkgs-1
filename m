From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.aiohttp: 3.11.11 -> 3.11.12
Date: Tue, 04 Feb 2025 23:33:19 +0000
Message-ID: <379441.patch.f4d78bac18c3@nixpkgs.nixlore.dev>
In-Reply-To: <379441@nixpkgs.nixlore.dev>
References: <379441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379441/commits/f4d78bac18c314c3c19fe8cbbffb7474603a613f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/aiohttp/blob/v3.11.12/CHANGES.rst
---
 pkgs/development/python-modules/aiohttp/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index b9f1f9e1c72a..bf6a0326ff4e 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   substituteAll,
   isPy310,
   isPyPy,
@@ -45,14 +46,14 @@
 
 buildPythonPackage rec {
   pname = "aiohttp";
-  version = "3.11.11";
+  version = "3.11.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp";
     tag = "v${version}";
-    hash = "sha256-a4h8oFJxo1TSuhIjdUC0wqJSsepmzq6vjn5mwjw4bIw=";
+    hash = "sha256-GveluMxw100ZllDF+MT4QkZVD9q7UWHwF7IBK85J/j0=";
   };
 
   patches = [
@@ -61,6 +62,12 @@ buildPythonPackage rec {
       llhttpDev = lib.getDev llhttp;
       llhttpLib = lib.getLib llhttp;
     })
+    (fetchpatch2 {
+      # https://github.com/aio-libs/aiohttp/issues/10421
+      # https://github.com/aio-libs/aiohttp/pull/10423
+      url = "https://github.com/aio-libs/aiohttp/commit/51daf7190e7674773c22011a4e443df8b5e66437.patch";
+      hash = "sha256-fADetk2tqg92J2sSgzKVTEhbQRSYl6430dxdVZuFx5I=";
+    })
   ];
 
   postPatch = ''
