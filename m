From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: 1.9.16 -> 1.9.16p2
Date: Sun, 01 Dec 2024 14:50:11 +0000
Message-ID: <360785.patch.c55b2597885e@nixpkgs.nixlore.dev>
In-Reply-To: <360785@nixpkgs.nixlore.dev>
References: <360785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360785/commits/c55b2597885e60b566b69cc3639dde0f02699af5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e98441f15fdb883b4d36765a7399c19e826bcc27)
---
 pkgs/by-name/su/sudo/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
index 1fecbceb98cb..dfa6b854727a 100644
--- a/pkgs/by-name/su/sudo/package.nix
+++ b/pkgs/by-name/su/sudo/package.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, fetchpatch
 , fetchurl
 , buildPackages
 , coreutils
@@ -17,13 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sudo";
   # be sure to check if nixos/modules/security/sudo.nix needs updating when bumping
   # e.g. links to man pages, value constraints etc.
-  version = "1.9.16";
+  version = "1.9.16p2";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.sudo.ws/dist/sudo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-wNhNeX8GtzL8Vz0LeYroMSjCvDMFIFfwW1YOxry/oD0=";
+    hash = "sha256-l2qlbT47KnVZMweGQoit23SMnBNuJdlanMaZqvp3I5w=";
   };
 
   prePatch = ''
@@ -31,14 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/Makefile.in --replace 04755 0755
   '';
 
-  patches = [
-    # Fix for https://github.com/NixOS/nixpkgs/issues/354544
-    (fetchpatch {
-      url = "https://www.sudo.ws/repos/sudo/raw-rev/71e3f5a288e1ac21151b1b9577f0fe3745671cf7";
-      hash = "sha256-L4AF1ee+qW9QKLrUzL5+hC5EznNC9k7sNeVGNBAJ6S4=";
-    })
-  ];
-
   configureFlags = [
     "--with-env-editor"
     "--with-editor=/run/current-system/sw/bin/nano"
