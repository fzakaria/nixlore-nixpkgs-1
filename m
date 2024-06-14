From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/alsa: rename sound.* options to hardware.alsa.*
Date: Fri, 14 Jun 2024 14:47:12 +0000
Message-ID: <319839.patch.64003e91044d@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839/commits/64003e91044df2e5c93ffa106dd1ce97d188ca40
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../profiles/headless.section.md              |  2 +-
 .../configuration/profiles/minimal.section.md |  2 +-
 nixos/modules/config/pulseaudio.nix           |  2 +-
 nixos/modules/services/audio/alsa.nix         | 26 ++++++++++++-------
 nixos/modules/services/audio/jack.nix         |  4 +--
 nixos/modules/services/hardware/actkbd.nix    |  2 +-
 .../vagrant-virtualbox-image.nix              |  2 +-
 nixos/tests/domination.nix                    |  2 +-
 nixos/tests/firefox.nix                       |  4 +--
 nixos/tests/ft2-clone.nix                     |  2 +-
 nixos/tests/login.nix                         |  2 +-
 nixos/tests/mpd.nix                           |  2 +-
 nixos/tests/pt2-clone.nix                     |  2 +-
 nixos/tests/sfxr-qt.nix                       |  2 +-
 nixos/tests/shattered-pixel-dungeon.nix       |  2 +-
 nixos/tests/slimserver.nix                    |  2 +-
 nixos/tests/systemd-analyze.nix               |  2 +-
 17 files changed, 34 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/headless.section.md b/nixos/doc/manual/configuration/profiles/headless.section.md
index d185a9a774b7..e7571925cdae 100644
--- a/nixos/doc/manual/configuration/profiles/headless.section.md
+++ b/nixos/doc/manual/configuration/profiles/headless.section.md
@@ -2,7 +2,7 @@
 
 Common configuration for headless machines (e.g., Amazon EC2 instances).
 
-Disables [sound](#opt-sound.enable),
+Disables [ALSA](#opt-hardware.alsa.enable),
 [vesa](#opt-boot.vesa), serial consoles,
 [emergency mode](#opt-systemd.enableEmergencyMode),
 [grub splash images](#opt-boot.loader.grub.splashImage)
diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
index 02a3b65ae422..18829a9ab2e7 100644
--- a/nixos/doc/manual/configuration/profiles/minimal.section.md
+++ b/nixos/doc/manual/configuration/profiles/minimal.section.md
@@ -6,4 +6,4 @@ graphical stuff. It's a very short file that enables
 [](#opt-i18n.supportedLocales) to
 only support the user-selected locale,
 [disables packages' documentation](#opt-documentation.enable),
-and [disables sound](#opt-sound.enable).
+and [disables ALSA](#opt-hardware.alsa.enable).
diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 7c3a284e8780..3d57304db688 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -221,7 +221,7 @@ in {
 
       environment.systemPackages = [ overriddenPackage ];
 
-      sound.enable = true;
+      hardware.alsa.enable = true;
 
       environment.etc = {
         "asound.conf".source = alsaConf;
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index b002cb1274ac..607aeb89c37b 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -4,23 +4,29 @@
 with lib;
 
 let
-
   inherit (pkgs) alsa-utils;
 
+  cfg = config.hardware.alsa;
+
   pulseaudioEnabled = config.hardware.pulseaudio.enable;
 
 in
 
 {
   imports = [
-    (mkRenamedOptionModule [ "sound" "enableMediaKeys" ] [ "sound" "mediaKeys" "enable" ])
+    (mkRenamedOptionModule [ "sound" "enable" ] [ "hardware" "alsa" "enable" ])
+    (mkRenamedOptionModule [ "sound" "enableOSSEmulation" ] [ "hardware" "alsa" "enableOSSEmulation" ])
+    (mkRenamedOptionModule [ "sound" "extraConfig" ] [ "hardware" "alsa" "extraConfig" ])
+    (mkRenamedOptionModule [ "sound" "enableMediaKeys" ] [ "hardware" "alsa" "mediaKeys" "enable" ])
+    (mkRenamedOptionModule [ "sound" "mediaKeys" "enable" ] [ "hardware" "alsa" "mediaKeys" "enable" ])
+    (mkRenamedOptionModule [ "sound" "mediaKeys" "volumeStep" ] [ "hardware" "alsa" "mediaKeys" "volumeStep" ])
   ];
 
   ###### interface
 
   options = {
 
-    sound = {
+    hardware.alsa = {
 
       enable = mkOption {
         type = types.bool;
@@ -86,17 +92,17 @@ in
 
   ###### implementation
 
-  config = mkIf config.sound.enable {
+  config = mkIf cfg.enable {
 
     environment.systemPackages = [ alsa-utils ];
 
-    environment.etc = mkIf (!pulseaudioEnabled && config.sound.extraConfig != "")
-      { "asound.conf".text = config.sound.extraConfig; };
+    environment.etc = mkIf (!pulseaudioEnabled && cfg.extraConfig != "")
+      { "asound.conf".text = cfg.extraConfig; };
 
     # ALSA provides a udev rule for restoring volume settings.
     services.udev.packages = [ alsa-utils ];
 
-    boot.kernelModules = optional config.sound.enableOSSEmulation "snd_pcm_oss";
+    boot.kernelModules = optional cfg.enableOSSEmulation "snd_pcm_oss";
 
     systemd.services.alsa-store =
       { description = "Store Sound Card State";
@@ -112,17 +118,17 @@ in
         };
       };
 
-    services.actkbd = mkIf config.sound.mediaKeys.enable {
+    services.actkbd = mkIf cfg.mediaKeys.enable {
       enable = true;
       bindings = [
         # "Mute" media key
         { keys = [ 113 ]; events = [ "key" ];       command = "${alsa-utils}/bin/amixer -q set Master toggle"; }
 
         # "Lower Volume" media key
-        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}- unmute"; }
+        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}- unmute"; }
 
         # "Raise Volume" media key
-        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}+ unmute"; }
+        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${alsa-utils}/bin/amixer -q set Master ${cfg.mediaKeys.volumeStep}+ unmute"; }
 
         # "Mic Mute" media key
         { keys = [ 190 ]; events = [ "key" ];       command = "${alsa-utils}/bin/amixer -q set Capture toggle"; }
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index 20ba091542fe..6f1877d42036 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -122,7 +122,7 @@ in {
   config = mkMerge [
 
     (mkIf pcmPlugin {
-      sound.extraConfig = ''
+      hardware.alsa.extraConfig = ''
         pcm_type.jack {
           libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_jack.so ;
           ${lib.optionalString enable32BitAlsaPlugins
@@ -139,7 +139,7 @@ in {
     (mkIf loopback {
       boot.kernelModules = [ "snd-aloop" ];
       boot.kernelParams = [ "snd-aloop.index=${toString cfg.loopback.index}" ];
-      sound.extraConfig = cfg.loopback.config;
+      hardware.alsa.extraConfig = cfg.loopback.config;
     })
 
     (mkIf cfg.jackd.enable {
diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
index 335e9b2fdf5a..a7822343568e 100644
--- a/nixos/modules/services/hardware/actkbd.nix
+++ b/nixos/modules/services/hardware/actkbd.nix
@@ -83,7 +83,7 @@ in
 
           See {command}`actkbd` {file}`README` for documentation.
 
-          The example shows a piece of what {option}`sound.mediaKeys.enable` does when enabled.
+          The example shows a piece of what {option}`hardware.alsa.mediaKeys.enable` does when enabled.
         '';
       };
 
diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index 2a921894ab61..06ca00c4b896 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -15,7 +15,7 @@
     usb = "off";
     usbehci = "off";
   };
-  sound.enable = false;
+  hardware.alsa.enable = false;
   documentation.man.enable = false;
   documentation.nixos.enable = false;
 
diff --git a/nixos/tests/domination.nix b/nixos/tests/domination.nix
index 9e4badd2e369..0b5b0fb8bfd2 100644
--- a/nixos/tests/domination.nix
+++ b/nixos/tests/domination.nix
@@ -10,7 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     ];
 
     services.xserver.enable = true;
-    sound.enable = true;
+    hardware.alsa.enable = true;
     environment.systemPackages = [ pkgs.domination ];
   };
 
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 6418e029f80d..69bb75447b9f 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -21,8 +21,8 @@ import ./make-test-python.nix ({ lib, pkgs, firefoxPackage, ... }:
       # Create a virtual sound device, with mixing
       # and all, for recording audio.
       boot.kernelModules = [ "snd-aloop" ];
-      sound.enable = true;
-      sound.extraConfig = ''
+      hardware.alsa.enable = true;
+      hardware.alsa.extraConfig = ''
         pcm.!default {
           type plug
           slave.pcm pcm.dmixer
diff --git a/nixos/tests/ft2-clone.nix b/nixos/tests/ft2-clone.nix
index 5476b38c00bd..8c3f091d3e36 100644
--- a/nixos/tests/ft2-clone.nix
+++ b/nixos/tests/ft2-clone.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       ./common/x11.nix
     ];
 
-    sound.enable = true;
+    hardware.alsa.enable = true;
     environment.systemPackages = [ pkgs.ft2-clone ];
   };
 
diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index bcaee03175ad..607545c938a2 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }:
   nodes.machine =
     { pkgs, lib, ... }:
     { boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
-      sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
+      hardware.alsa.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
   testScript = ''
diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 52d9c7fd33a1..6c1d3d05f358 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -37,7 +37,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
     mkServer = { mpd, musicService, }:
       { boot.kernelModules = [ "snd-dummy" ];
-        sound.enable = true;
+        hardware.alsa.enable = true;
         services.mpd = mpd;
         systemd.services.musicService = musicService;
       };
diff --git a/nixos/tests/pt2-clone.nix b/nixos/tests/pt2-clone.nix
index ea4329c4a980..8c8be01c8cb5 100644
--- a/nixos/tests/pt2-clone.nix
+++ b/nixos/tests/pt2-clone.nix
@@ -10,7 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     ];
 
     services.xserver.enable = true;
-    sound.enable = true;
+    hardware.alsa.enable = true;
     environment.systemPackages = [ pkgs.pt2-clone ];
   };
 
diff --git a/nixos/tests/sfxr-qt.nix b/nixos/tests/sfxr-qt.nix
index 976b9b11fc66..cf71a377fcb0 100644
--- a/nixos/tests/sfxr-qt.nix
+++ b/nixos/tests/sfxr-qt.nix
@@ -10,7 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     ];
 
     services.xserver.enable = true;
-    sound.enable = true;
+    hardware.alsa.enable = true;
     environment.systemPackages = [ pkgs.sfxr-qt ];
   };
 
diff --git a/nixos/tests/shattered-pixel-dungeon.nix b/nixos/tests/shattered-pixel-dungeon.nix
index b4ac1670b5ca..9cd6445066ef 100644
--- a/nixos/tests/shattered-pixel-dungeon.nix
+++ b/nixos/tests/shattered-pixel-dungeon.nix
@@ -10,7 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     ];
 
     services.xserver.enable = true;
-    sound.enable = true;
+    hardware.alsa.enable = true;
     environment.systemPackages = [ pkgs.shattered-pixel-dungeon ];
   };
 
diff --git a/nixos/tests/slimserver.nix b/nixos/tests/slimserver.nix
index 95cbdcf4a2a1..24fd0d064092 100644
--- a/nixos/tests/slimserver.nix
+++ b/nixos/tests/slimserver.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       enable = true;
       extraArguments = "-s 127.0.0.1 -d slimproto=info";
     };
-    sound.enable = true;
+    hardware.alsa.enable = true;
     boot.initrd.kernelModules = ["snd-dummy"];
   };
 
diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
index 31588e2b41aa..0beec4b21f46 100644
--- a/nixos/tests/systemd-analyze.nix
+++ b/nixos/tests/systemd-analyze.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }:
   nodes.machine =
     { pkgs, lib, ... }:
     { boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
-      sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
+      hardware.alsa.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
   testScript = ''
