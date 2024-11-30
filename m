From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] fizz: reorder inputs to match upstream file
Date: Sat, 30 Nov 2024 14:18:46 +0000
Message-ID: <360437.patch.d8f1c1555c9e@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/d8f1c1555c9e1b3bf2ccc2141837471f0d238ed4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 997d4edee5cc3d79b9530ee14e1ac913f928fc13)
(cherry picked from commit dd93de4c43270ba7634b6d88af47330e238f1fa6)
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
