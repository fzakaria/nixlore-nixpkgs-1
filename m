From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nixos/hardware.i2c: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:52 +0000
Message-ID: <335603.patch.58e31e0c2600@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/58e31e0c2600557702885dac2789def907f9d4b1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/i2c.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/hardware/i2c.nix b/nixos/modules/hardware/i2c.nix
index b1e5cfd9e025..4dd7a8ccc531 100644
--- a/nixos/modules/hardware/i2c.nix
+++ b/nixos/modules/hardware/i2c.nix
@@ -1,21 +1,18 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.hardware.i2c;
 in
 
 {
   options.hardware.i2c = {
-    enable = mkEnableOption ''
+    enable = lib.mkEnableOption ''
       i2c devices support. By default access is granted to users in the "i2c"
       group (will be created if non-existent) and any user with a seat, meaning
       logged on the computer locally
     '';
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = "i2c";
       description = ''
         Grant access to i2c devices (/dev/i2c-*) to users in this group.
@@ -23,11 +20,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     boot.kernelModules = [ "i2c-dev" ];
 
-    users.groups = mkIf (cfg.group == "i2c") {
+    users.groups = lib.mkIf (cfg.group == "i2c") {
       i2c = { };
     };
 
@@ -42,6 +39,6 @@ in
 
   };
 
-  meta.maintainers = [ maintainers.rnhmjoj ];
+  meta.maintainers = [ lib.maintainers.rnhmjoj ];
 
 }
