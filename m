From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/services.freefall: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:48 +0000
Message-ID: <335603.patch.6c707fe30f92@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/6c707fe30f92e9df679de813ca3548d6ddcb05b3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/freefall.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/hardware/freefall.nix b/nixos/modules/services/hardware/freefall.nix
index 4ac7c54d4d8a..fe017bb17f7e 100644
--- a/nixos/modules/services/hardware/freefall.nix
+++ b/nixos/modules/services/hardware/freefall.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, utils, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.freefall;
@@ -10,18 +7,18 @@ in {
 
   options.services.freefall = {
 
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to protect HP/Dell laptop hard drives (not SSDs) in free fall.
       '';
     };
 
-    package = mkPackageOption pkgs "freefall" { };
+    package = lib.mkPackageOption pkgs "freefall" { };
 
-    devices = mkOption {
-      type = types.listOf types.str;
+    devices = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ "/dev/sda" ];
       description = ''
         Device paths to all internal spinning hard drives.
@@ -35,7 +32,7 @@ in {
     mkService = dev:
       assert dev != "";
       let dev' = utils.escapeSystemdPath dev; in
-      nameValuePair "freefall-${dev'}" {
+      lib.nameValuePair "freefall-${dev'}" {
         description = "Free-fall protection for ${dev}";
         after = [ "${dev'}.device" ];
         wantedBy = [ "${dev'}.device" ];
@@ -46,7 +43,7 @@ in {
         };
       };
 
-  in mkIf cfg.enable {
+  in lib.mkIf cfg.enable {
 
     environment.systemPackages = [ cfg.package ];
 
