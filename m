From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] limine: enable BIOS support by default for x86
Date: Wed, 12 Mar 2025 16:08:16 +0000
Message-ID: <389272.patch.6d68944dd49b@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272/commits/6d68944dd49b4fded9fc1e72bb0da0e278f26690
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to #386368. This patch enables BIOS support by
default for i686 and x86_64 licenses and redoes some logic around BIOS
and PXE support.
---
 pkgs/by-name/li/limine/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index bf6de9f7d80d..6fdce0219ac0 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -10,7 +10,7 @@
   buildCDs ? false,
   targets ? [ ],
   # x86 specific flags
-  biosSupport ? false,
+  biosSupport ? true,
   pxeSupport ? false,
 }:
 
@@ -19,13 +19,13 @@ let
 
   version = "9.2.0";
 
-  hasI686 =
+  hasX86 =
     (if targets == [ ] then stdenv.hostPlatform.isx86_32 else (builtins.elem "i686" targets))
+    || (if targets == [ ] then stdenv.hostPlatform.isx86_64 else (builtins.elem "x86_64" targets))
     || enableAll;
 
-  hasX86_64 =
-    (if targets == [ ] then stdenv.hostPlatform.isx86_64 else (builtins.elem "x86_64" targets))
-    || enableAll;
+  biosSupport' = biosSupport && hasX86;
+  pxeSupport' = pxeSupport && hasX86;
 
   uefiFlags =
     target:
@@ -40,10 +40,10 @@ let
 
   configureFlags =
     lib.optionals enableAll [ "--enable-all" ]
-    ++ lib.optionals biosSupport [ "--enable-bios" ]
-    ++ lib.optionals (buildCDs && biosSupport) [ "--enable-bios-cd" ]
+    ++ lib.optionals biosSupport' [ "--enable-bios" ]
+    ++ lib.optionals (buildCDs && biosSupport') [ "--enable-bios-cd" ]
     ++ lib.optionals buildCDs [ "--enable-uefi-cd" ]
-    ++ lib.optionals pxeSupport [ "--enable-bios-pxe" ]
+    ++ lib.optionals pxeSupport' [ "--enable-bios-pxe" ]
     ++ lib.concatMap uefiFlags (
       if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
     )
@@ -55,10 +55,6 @@ let
     ];
 in
 
-assert lib.assertMsg (!biosSupport || hasI686) "BIOS builds are possible only for x86";
-
-assert lib.assertMsg (!pxeSupport || hasI686) "PXE builds are possible only for x86";
-
 # The output of the derivation is a tool to create bootable images using Limine
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation {
@@ -84,7 +80,7 @@ stdenv.mkDerivation {
     ++ lib.optionals (enableAll || buildCDs) [
       mtools
     ]
-    ++ lib.optionals (hasI686 || hasX86_64) [ nasm ];
+    ++ lib.optionals hasX86 [ nasm ];
 
   outputs = [
     "out"
