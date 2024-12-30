From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/49] nixos/boot.loader.grub.ipxe: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:20 +0000
Message-ID: <369420.patch.5d6208c43f0f@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/5d6208c43f0f2fd7246709c1dc9b7a46fa038408
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/ipxe.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/ipxe.nix b/nixos/modules/system/boot/loader/grub/ipxe.nix
index a988e15a20db..05ecc859f4c4 100644
--- a/nixos/modules/system/boot/loader/grub/ipxe.nix
+++ b/nixos/modules/system/boot/loader/grub/ipxe.nix
@@ -1,14 +1,10 @@
 # This module adds a scripted iPXE entry to the GRUB boot menu.
-
 {
   config,
   lib,
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   scripts = builtins.attrNames config.boot.loader.grub.ipxe;
 
@@ -29,14 +25,14 @@ let
 in
 {
   options = {
-    boot.loader.grub.ipxe = mkOption {
-      type = types.attrsOf (types.either types.path types.str);
+    boot.loader.grub.ipxe = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.either lib.types.path lib.types.str);
       description = ''
         Set of iPXE scripts available for
         booting from the GRUB boot menu.
       '';
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         { demo = '''
             #!ipxe
             dhcp
@@ -47,7 +43,7 @@ in
     };
   };
 
-  config = mkIf (builtins.length scripts != 0) {
+  config = lib.mkIf (builtins.length scripts != 0) {
 
     boot.loader.grub.extraEntries = toString (map grubEntry scripts);
 
