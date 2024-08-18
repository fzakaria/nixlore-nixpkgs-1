From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] nixos/powerManagement: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:28 +0000
Message-ID: <335603.patch.58258bd17096@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/58258bd1709649730216709642aaabcf23caea05
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/power-management.nix | 25 ++++++++++-------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index 70f2d199df10..524a23edab64 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -1,7 +1,4 @@
 { config, lib, ... }:
-
-with lib;
-
 let
 
   cfg = config.powerManagement;
@@ -16,8 +13,8 @@ in
 
     powerManagement = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
             Whether to enable power management.  This includes support
@@ -25,16 +22,16 @@ in
           '';
       };
 
-      resumeCommands = mkOption {
-        type = types.lines;
+      resumeCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "Commands executed after the system resumes from suspend-to-RAM.";
       };
 
-      powerUpCommands = mkOption {
-        type = types.lines;
+      powerUpCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
-        example = literalExpression ''
+        example = lib.literalExpression ''
           "''${pkgs.hdparm}/sbin/hdparm -B 255 /dev/sda"
         '';
         description = ''
@@ -44,10 +41,10 @@ in
           '';
       };
 
-      powerDownCommands = mkOption {
-        type = types.lines;
+      powerDownCommands = lib.mkOption {
+        type = lib.types.lines;
         default = "";
-        example = literalExpression ''
+        example = lib.literalExpression ''
           "''${pkgs.hdparm}/sbin/hdparm -B 255 /dev/sda"
         '';
         description = ''
@@ -64,7 +61,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.targets.post-resume = {
       description = "Post-Resume Actions";
