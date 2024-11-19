From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] fbthrift: remove unnecessary inputs
Date: Tue, 19 Nov 2024 15:14:39 +0000
Message-ID: <357299.patch.9df44c4fdb11@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/9df44c4fdb11d4a91b47c34b2e8398cdff923f1e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c55b18d9158c6c163e5e5df2499e2445bdd9cf46)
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
