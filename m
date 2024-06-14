From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/alsa: add package option
Date: Fri, 14 Jun 2024 14:47:15 +0000
Message-ID: <319839.patch.f14b8b176986@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839/commits/f14b8b176986f4e8f742fd0b14e220fe14fa2be1
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index aacd1ce26c5d..0e5ea1df4e26 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -2,8 +2,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (pkgs) alsa-utils;
-
   cfg = config.hardware.alsa;
 
   pulseaudioEnabled = config.hardware.pulseaudio.enable;
@@ -30,6 +28,8 @@ in
 
       enableOSSEmulation = lib.mkEnableOption "ALSA OSS emulation (with certain cards sound mixing may not work!)";
 
+      package = lib.mkPackageOption pkgs "alsa-utils" { };
+
       extraConfig = lib.mkOption {
         type = lib.types.lines;
         default = "";
@@ -80,13 +80,13 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    environment.systemPackages = [ alsa-utils ];
+    environment.systemPackages = [ cfg.package ];
 
     environment.etc = lib.mkIf (!pulseaudioEnabled && cfg.extraConfig != "")
       { "asound.conf".text = cfg.extraConfig; };
 
     # ALSA provides a udev rule for restoring volume settings.
-    services.udev.packages = [ alsa-utils ];
+    services.udev.packages = [ cfg.package ];
 
     boot.kernelModules = lib.optional cfg.enableOSSEmulation "snd_pcm_oss";
 
@@ -99,8 +99,8 @@ in
           Type = "oneshot";
           RemainAfterExit = true;
           ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";
-          ExecStart = "${alsa-utils}/sbin/alsactl restore --ignore";
-          ExecStop = "${alsa-utils}/sbin/alsactl store --ignore";
+          ExecStart = "${cfg.package}/sbin/alsactl restore --ignore";
+          ExecStop = "${cfg.package}/sbin/alsactl store --ignore";
         };
       };
 
@@ -108,16 +108,16 @@ in
       enable = true;
       bindings = [
         # "Mute" media key
-        { keys = [ 113 ]; events = [ "key" ];       command = "${alsa-utils}/bin/amixer -q set Master toggle"; }
+        { keys = [ 113 ]; events = [ "key" ];       command = "${cfg.package}/bin/amixer -q set Master toggle"; }
 
         # "Lower Volume" media key
-        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}- unmute"; }
+        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${cfg.package}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}- unmute"; }
 
         # "Raise Volume" media key
-        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}+ unmute"; }
+        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${cfg.package}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}+ unmute"; }
 
         # "Mic Mute" media key
-        { keys = [ 190 ]; events = [ "key" ];       command = "${alsa-utils}/bin/amixer -q set Capture toggle"; }
+        { keys = [ 190 ]; events = [ "key" ];       command = "${cfg.package}/bin/amixer -q set Capture toggle"; }
       ];
     };
 
