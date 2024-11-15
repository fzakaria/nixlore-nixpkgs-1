From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] folly: bump to `fmt_11`
Date: Fri, 15 Nov 2024 16:37:54 +0000
Message-ID: <356219.patch.bba7126b2844@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/bba7126b28441f19eace48cd842d31799473ee82
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the version used upstream.
---
 pkgs/by-name/fo/folly/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 4716e53701f1..7d71c0c1d22f 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -25,7 +25,7 @@
   darwinMinVersionHook,
 
   boost,
-  fmt_8,
+  fmt_11,
   jemalloc,
 
   follyMobile ? false,
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
       zstd
       libiberty
       libunwind
-      fmt_8
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
@@ -86,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       # `folly-config.cmake` pulls these in.
       boost
-      fmt_8
+      fmt_11
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       # jemalloc headers are required in include/folly/portability/Malloc.h
@@ -138,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit boost;
-    fmt = fmt_8;
+    fmt = fmt_11;
 
     tests = {
       inherit watchman;
