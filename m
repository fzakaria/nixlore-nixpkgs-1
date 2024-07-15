From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos-alsa: remove `with lib;`, fix undefined references
Date: Mon, 15 Jul 2024 15:39:21 +0000
Message-ID: <327402.patch.c3391ff0010e@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/c3391ff0010eff82470a3ad2ca34068ff4526b88
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 47cf094d8c74..fac0012b666d 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -1,15 +1,13 @@
 # ALSA sound support.
 { config, lib, pkgs, ... }:
 
-with lib;
-
 {
   imports = [
-    (mkRemovedOptionModule [ "sound" ] "The option was heavily overloaded and can be removed from most configurations.")
+    (lib.mkRemovedOptionModule [ "sound" ] "The option was heavily overloaded and can be removed from most configurations.")
   ];
 
-  options.hardware.alsa.enablePersistence = mkOption {
-    type = types.bool;
+  options.hardware.alsa.enablePersistence = lib.mkOption {
+    type = lib.types.bool;
     default = false;
     description = ''
       Whether to enable ALSA sound card state saving on shutdown.
@@ -17,9 +15,9 @@ with lib;
     '';
   };
 
-  config = mkIf config.hardware.alsa.enablePersistence {
+  config = lib.mkIf config.hardware.alsa.enablePersistence {
     # ALSA provides a udev rule for restoring volume settings.
-    services.udev.packages = [ alsa-utils ];
+    services.udev.packages = [ pkgs.alsa-utils ];
 
     systemd.services.alsa-store = {
       description = "Store Sound Card State";
@@ -32,8 +30,8 @@ with lib;
         Type = "oneshot";
         RemainAfterExit = true;
         ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";
-        ExecStart = "${alsa-utils}/sbin/alsactl restore --ignore";
-        ExecStop = "${alsa-utils}/sbin/alsactl store --ignore";
+        ExecStart = "${pkgs.alsa-utils}/sbin/alsactl restore --ignore";
+        ExecStop = "${pkgs.alsa-utils}/sbin/alsactl store --ignore";
       };
     };
   };
