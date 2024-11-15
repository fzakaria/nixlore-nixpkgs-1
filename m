From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] fizz: reorder inputs to match upstream file
Date: Fri, 15 Nov 2024 16:38:04 +0000
Message-ID: <356219.patch.997d4edee5cc@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/997d4edee5cc3d79b9530ee14e1ac913f928fc13
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/package.nix | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 05705dfeb234..5a6579918d4e 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -1,21 +1,25 @@
 {
+  lib,
   stdenv,
+
   fetchFromGitHub,
+
   cmake,
-  libevent,
-  double-conversion,
+
+  folly,
+  openssl,
   glog,
-  lib,
+  double-conversion,
   zstd,
-  gflags,
-  libiberty,
-  openssl,
-  folly,
   libsodium,
-  gtest,
+  gflags,
   zlib,
+  libevent,
+  libiberty,
   apple-sdk_11,
   darwinMinVersionHook,
+
+  gtest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,16 +37,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      double-conversion
       folly
+      openssl
       glog
+      double-conversion
+      zstd
+      libsodium
       gflags
+      zlib
       libevent
       libiberty
-      libsodium
-      openssl
-      zlib
-      zstd
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
