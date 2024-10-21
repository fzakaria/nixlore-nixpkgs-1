From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Stop using with lib
Date: Mon, 21 Oct 2024 11:26:58 +0000
Message-ID: <350219.patch.53eede8cfbde@nixpkgs.nixlore.dev>
In-Reply-To: <350219@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219/commits/53eede8cfbdee3bcb9578c0b3871a0325d6a5959
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/apple-touchbar.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index c60013686fb6..d1d041099421 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -5,7 +5,6 @@
   ...
 }:
 
-with lib;
 let
   cfg = config.hardware.apple.touchBar;
   format = pkgs.formats.toml { };
@@ -13,16 +12,16 @@ let
 in
 {
   options.hardware.apple.touchBar = {
-    enable = mkEnableOption "support for the Touch Bar on some Apple laptops using tiny-dfr";
+    enable = lib.mkEnableOption "support for the Touch Bar on some Apple laptops using tiny-dfr";
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = format.type;
       default = { };
       description = ''
         Configuration for tiny-dfr. See
         <https://github.com/WhatAmISupposedToPutHere/tiny-dfr/blob/master/share/tiny-dfr/config.toml>
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           MediaLayerDefault = true;
           ShowButtonOutlines = false;
@@ -32,7 +31,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.enable -> config.services.udev.enable;
