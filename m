From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] fbthrift: remove unnecessary inputs
Date: Fri, 15 Nov 2024 16:39:01 +0000
Message-ID: <356219.patch.c55b18d9158c@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/c55b18d9158c6c163e5e5df2499e2445bdd9cf46
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbthrift/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 7a6189585ad4..084aa87c6659 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -5,8 +5,6 @@
   fetchFromGitHub,
 
   cmake,
-  bison,
-  flex,
 
   openssl,
   gflags,
@@ -17,10 +15,6 @@
   zlib,
   zstd,
   mvfst,
-  double-conversion,
-  libevent,
-  libiberty,
-  libsodium,
   apple-sdk_11,
   darwinMinVersionHook,
 }:
@@ -38,8 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    bison
-    flex
   ];
 
   buildInputs =
@@ -53,10 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
       zstd
       mvfst
-      double-conversion
-      libevent
-      libiberty
-      libsodium
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
