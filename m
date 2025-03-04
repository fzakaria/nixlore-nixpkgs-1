From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: make notmuch optional
Date: Tue, 04 Mar 2025 18:09:13 +0000
Message-ID: <387060.patch.ee8e5f77d01f@nixpkgs.nixlore.dev>
In-Reply-To: <387060@nixpkgs.nixlore.dev>
References: <387060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387060/commits/ee8e5f77d01f23a4745fc94edd7de2e846b6eb24
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neomutt/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index a82d9f9a8f5e..3540be19f81d 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -33,6 +33,7 @@
   enableLua ? false,
   enableSmimeKeys ? true,
   withContrib ? true,
+  withNotmuch ? true,
 }:
 
 assert lib.warnIf (
@@ -58,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
       libkrb5
       libidn2
       ncurses
-      notmuch
       openssl
       perl
       lmdb
@@ -66,7 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
       sqlite
     ]
     ++ lib.optional enableZstd zstd
-    ++ lib.optional enableLua lua;
+    ++ lib.optional enableLua lua
+    ++ lib.optional withNotmuch notmuch;
 
   nativeBuildInputs = [
     docbook_xsl
@@ -108,7 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
       "--gpgme"
       "--gss"
       "--lmdb"
-      "--notmuch"
       "--ssl"
       "--sasl"
       "--with-homespool=mailbox"
@@ -119,7 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
       "--zlib"
     ]
     ++ lib.optional enableZstd "--zstd"
-    ++ lib.optional enableLua "--lua";
+    ++ lib.optional enableLua "--lua"
+    ++ lib.optional withNotmuch "--notmuch";
 
   postInstall =
     ''
