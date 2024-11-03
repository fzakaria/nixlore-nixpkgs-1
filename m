From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] treewide: migrate to autoStart for units that want default.target
Date: Sun, 03 Nov 2024 13:15:21 +0000
Message-ID: <353371.patch.d7fce9c98ec8@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371/commits/d7fce9c98ec8ca4d49891b4761ef8ed6668a5173
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/programs/gamemode.nix                     | 2 +-
 nixos/modules/programs/ssh.nix                          | 2 +-
 nixos/modules/security/acme/default.nix                 | 2 +-
 nixos/modules/services/desktops/espanso.nix             | 2 +-
 nixos/modules/services/desktops/geoclue2.nix            | 2 +-
 nixos/modules/services/desktops/playerctld.nix          | 2 +-
 nixos/modules/services/desktops/profile-sync-daemon.nix | 4 ++--
 nixos/modules/services/development/livebook.nix         | 2 +-
 nixos/modules/services/hardware/bluetooth.nix           | 2 +-
 nixos/modules/services/mail/offlineimap.nix             | 2 +-
 nixos/modules/services/misc/ananicy.nix                 | 2 +-
 nixos/modules/services/misc/canto-daemon.nix            | 2 +-
 nixos/modules/services/misc/devmon.nix                  | 2 +-
 nixos/modules/services/misc/spice-autorandr.nix         | 2 +-
 nixos/modules/services/network-filesystems/kbfs.nix     | 4 ++--
 nixos/modules/services/network-filesystems/kubo.nix     | 2 +-
 nixos/modules/services/networking/jotta-cli.nix         | 2 +-
 nixos/modules/services/networking/keybase.nix           | 2 +-
 nixos/modules/services/networking/onedrive.nix          | 2 +-
 nixos/modules/services/security/yubikey-agent.nix       | 2 +-
 nixos/modules/services/system/automatic-timezoned.nix   | 4 ++--
 nixos/modules/services/system/systemd-lock-handler.nix  | 2 +-
 nixos/modules/services/x11/display-managers/gdm.nix     | 2 +-
 nixos/modules/system/activation/activation-script.nix   | 2 +-
 nixos/modules/tasks/filesystems/zfs.nix                 | 2 +-
 nixos/modules/virtualisation/docker-rootless.nix        | 2 +-
 nixos/tests/ergochat.nix                                | 2 +-
 nixos/tests/inspircd.nix                                | 2 +-
 nixos/tests/maestral.nix                                | 2 +-
 nixos/tests/mpd.nix                                     | 2 +-
 nixos/tests/pam/pam-oath-login.nix                      | 2 +-
 nixos/tests/solanum.nix                                 | 2 +-
 nixos/tests/sysinit-reactivation.nix                    | 2 +-
 nixos/tests/systemd-journal-upload.nix                  | 2 +-
 nixos/tests/systemd.nix                                 | 2 +-
 nixos/tests/xrdp-with-audio-pulseaudio.nix              | 2 +-
 36 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index bd3248c1c5a2..80a84783fcea 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -67,7 +67,7 @@ in
       user.services.gamemoded = {
         # The upstream service already defines this, but doesn't get applied.
         # See https://github.com/NixOS/nixpkgs/issues/81138
-        wantedBy = [ "default.target" ];
+        autoStart = true;
 
         # Use pkexec from the security wrappers to allow users to
         # run libexec/cpugovctl & libexec/gpuclockctl as root with
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index f2ef248d7866..85bbb88410f7 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -311,7 +311,7 @@ in
     # FIXME: this should really be socket-activated for über-awesomeness.
     systemd.user.services.ssh-agent = lib.mkIf cfg.startAgent
       { description = "SSH Agent";
-        wantedBy = [ "default.target" ];
+        autoStart = true;
         unitConfig.ConditionUser = "!@system";
         serviceConfig =
           { ExecStartPre = "${pkgs.coreutils}/bin/rm -f %t/ssh-agent";
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index a9cb396f13fd..667ebc161728 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -1002,7 +1002,7 @@ in {
       systemd.targets = let
         # Create some targets which can be depended on to be "active" after cert renewals
         finishedTargets = lib.mapAttrs' (cert: conf: lib.nameValuePair "acme-finished-${cert}" {
-          wantedBy = [ "default.target" ];
+          autoStart = true;
           requires = [ "acme-${cert}.service" ];
           after = [ "acme-${cert}.service" ];
         }) certConfigs;
diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
index 4a9bff9267a4..01b46d0c8d0f 100644
--- a/nixos/modules/services/desktops/espanso.nix
+++ b/nixos/modules/services/desktops/espanso.nix
@@ -22,7 +22,7 @@ in {
         ExecStart = "${lib.getExe cfg.package} daemon";
         Restart = "on-failure";
       };
-      wantedBy = [ "default.target" ];
+      autoStart = true;
     };
 
     environment.systemPackages = [ cfg.package ];
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 72a26933b222..41909e1f89ea 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -217,7 +217,7 @@ in
         # this should really be `partOf = [ "geoclue.service" ]`, but
         # we can't be part of a system service, and the agent should
         # be okay with the main service coming and going
-        wantedBy = [ "default.target" ];
+        autoStart = true;
         wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
         after = lib.optionals cfg.enableWifi [ "network-online.target" ];
         unitConfig.ConditionUser = "!@system";
diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
index ef4866d75715..f4e2e206c9e5 100644
--- a/nixos/modules/services/desktops/playerctld.nix
+++ b/nixos/modules/services/desktops/playerctld.nix
@@ -19,7 +19,7 @@ in
     environment.systemPackages = [ cfg.package ];
     systemd.user.services.playerctld = {
       description = "Playerctld daemon to track media player activity";
-      wantedBy = [ "default.target" ];
+      autoStart = true;
 
       serviceConfig = {
         Type = "exec";
diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 48b29a59135c..b43df1bc1a9d 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -32,7 +32,7 @@ in {
             enable = true;
             description = "Profile Sync daemon";
             wants = [ "psd-resync.service" ];
-            wantedBy = [ "default.target" ];
+            autoStart = true;
             path = with pkgs; [ rsync kmod gawk nettools util-linux profile-sync-daemon ];
             unitConfig = {
               RequiresMountsFor = [ "/home/" ];
@@ -51,7 +51,7 @@ in {
             after = [ "psd.service" ];
             wants = [ "psd-resync.timer" ];
             partOf = [ "psd.service" ];
-            wantedBy = [ "default.target" ];
+            autoStart = true;
             path = with pkgs; [ rsync kmod gawk nettools util-linux profile-sync-daemon ];
             serviceConfig = {
               Type = "oneshot";
diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
index ca227e2ad22c..123b4ecddb40 100644
--- a/nixos/modules/services/development/livebook.nix
+++ b/nixos/modules/services/development/livebook.nix
@@ -99,7 +99,7 @@ in
         if lib.isBool value then lib.boolToString value else toString value)
         cfg.environment;
       path = [ pkgs.bash ] ++ cfg.extraPackages;
-      wantedBy = [ "default.target" ];
+      autoStart = true;
     };
   };
 
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index a73cc970576a..e01975f866f2 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -145,7 +145,7 @@ in
     }
     // optionalAttrs cfg.hsphfpd.enable {
       telephony_client = {
-        wantedBy = [ "default.target" ];
+        autoStart = true;
 
         description = "telephony_client for hsphfpd";
         serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/telephony_client.pl";
diff --git a/nixos/modules/services/mail/offlineimap.nix b/nixos/modules/services/mail/offlineimap.nix
index 6566a3cee11e..6e58a5de490e 100644
--- a/nixos/modules/services/mail/offlineimap.nix
+++ b/nixos/modules/services/mail/offlineimap.nix
@@ -59,6 +59,6 @@ in {
         # start immediately after computer is started:
         Persistent = "true";
       };
-    } // lib.optionalAttrs cfg.enable { wantedBy = [ "default.target" ]; };
+    } // lib.optionalAttrs cfg.enable { autoStart = true; };
   };
 }
diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 2129868a2919..ab1d9ba2988a 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -167,7 +167,7 @@ in
     systemd = {
       packages = [ finalPackage ];
       services."${servicename}" = {
-        wantedBy = [ "default.target" ];
+        autoStart = true;
       };
     };
   };
diff --git a/nixos/modules/services/misc/canto-daemon.nix b/nixos/modules/services/misc/canto-daemon.nix
index c5a702b79e44..08d114480039 100644
--- a/nixos/modules/services/misc/canto-daemon.nix
+++ b/nixos/modules/services/misc/canto-daemon.nix
@@ -26,7 +26,7 @@ in {
     systemd.user.services.canto-daemon = {
       description = "Canto RSS Daemon";
       after = [ "network.target" ];
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       serviceConfig.ExecStart = "${pkgs.canto-daemon}/bin/canto-daemon";
     };
   };
diff --git a/nixos/modules/services/misc/devmon.nix b/nixos/modules/services/misc/devmon.nix
index 13e2ab7f31c2..58be675dd1c2 100644
--- a/nixos/modules/services/misc/devmon.nix
+++ b/nixos/modules/services/misc/devmon.nix
@@ -12,7 +12,7 @@ in {
   config = lib.mkIf cfg.enable {
     systemd.user.services.devmon = {
       description = "devmon automatic device mounting daemon";
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       path = [ pkgs.udevil pkgs.procps pkgs.udisks2 pkgs.which ];
       serviceConfig.ExecStart = "${pkgs.udevil}/bin/devmon";
     };
diff --git a/nixos/modules/services/misc/spice-autorandr.nix b/nixos/modules/services/misc/spice-autorandr.nix
index 92b8a15e93c5..11162856fe9d 100644
--- a/nixos/modules/services/misc/spice-autorandr.nix
+++ b/nixos/modules/services/misc/spice-autorandr.nix
@@ -15,7 +15,7 @@ in
     environment.systemPackages = [ cfg.package ];
 
     systemd.user.services.spice-autorandr = {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       after = [ "spice-vdagentd.service" ];
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/spice-autorandr";
diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index 034fc9576506..5cff319d71ae 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -80,7 +80,7 @@ in {
           Restart = "on-failure";
           PrivateTmp = true;
         };
-        wantedBy = [ "default.target" ];
+        autoStart = true;
       };
 
       services.keybase.enable = true;
@@ -115,7 +115,7 @@ in {
           PrivateTmp = true;
         };
 
-        wantedBy = [ "default.target" ];
+        autoStart = true;
       };
     })
   ]);
diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index 35efd2ba0a57..754cb2bfebf9 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -369,7 +369,7 @@ in
         Sockets = [ "ipfs-gateway.socket" "ipfs-api.socket" ];
       } // lib.optionalAttrs (cfg.serviceFdlimit != null) { LimitNOFILE = cfg.serviceFdlimit; };
     } // lib.optionalAttrs (!cfg.startWhenNeeded) {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
     };
 
     systemd.sockets.ipfs-gateway = {
diff --git a/nixos/modules/services/networking/jotta-cli.nix b/nixos/modules/services/networking/jotta-cli.nix
index 566e7fc503a6..1c8af712e48c 100644
--- a/nixos/modules/services/networking/jotta-cli.nix
+++ b/nixos/modules/services/networking/jotta-cli.nix
@@ -28,7 +28,7 @@ in {
         Restart = "on-failure";
       };
 
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
     };
diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
index 9bb7ad3844a0..043c5105979c 100644
--- a/nixos/modules/services/networking/keybase.nix
+++ b/nixos/modules/services/networking/keybase.nix
@@ -37,7 +37,7 @@ in {
         Restart = "on-failure";
         PrivateTmp = true;
       };
-      wantedBy = [ "default.target" ];
+      autoStart = true;
     };
 
     environment.systemPackages = [ pkgs.keybase ];
diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
index 0c4e27507c1c..7e5f464ea562 100644
--- a/nixos/modules/services/networking/onedrive.nix
+++ b/nixos/modules/services/networking/onedrive.nix
@@ -57,7 +57,7 @@ in {
     };
 
     systemd.user.services.onedrive-launcher = {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       serviceConfig = {
         Type = "oneshot";
         ExecStart = "${onedriveLauncher}/bin/onedrive-launcher";
diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
index 6a4dc7014970..dc3d8c0d810c 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -39,7 +39,7 @@ in
     # yubikey-agent package
     systemd.user.services.yubikey-agent = mkIf (config.programs.gnupg.agent.pinentryPackage != null) {
       path = [ config.programs.gnupg.agent.pinentryPackage ];
-      wantedBy = [ "default.target" ];
+      autoStart = true;
     };
 
     # Yubikey-agent expects pcsd to be running in order to function.
diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index 50f84f39af7d..6d8a7e893716 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -55,18 +55,19 @@ in
       automatic-timezoned = {
         description = "Automatically update system timezone based on location";
         requires = [ "automatic-timezoned-geoclue-agent.service" ];
+        autoStart = true;
         after = [ "automatic-timezoned-geoclue-agent.service" ];
         serviceConfig = {
           Type = "exec";
           User = "automatic-timezoned";
           ExecStart = "${cfg.package}/bin/automatic-timezoned";
         };
-        wantedBy = [ "default.target" ];
       };
 
       automatic-timezoned-geoclue-agent = {
         description = "Geoclue agent for automatic-timezoned";
         requires = [ "geoclue.service" ];
+        autoStart = true;
         after = [ "geoclue.service" ];
         serviceConfig = {
           Type = "exec";
@@ -75,7 +76,6 @@ in
           Restart = "on-failure";
           PrivateTmp = true;
         };
-        wantedBy = [ "default.target" ];
       };
 
     };
diff --git a/nixos/modules/services/system/systemd-lock-handler.nix b/nixos/modules/services/system/systemd-lock-handler.nix
index 0d3e33236adb..0273cd86213e 100644
--- a/nixos/modules/services/system/systemd-lock-handler.nix
+++ b/nixos/modules/services/system/systemd-lock-handler.nix
@@ -17,7 +17,7 @@ in
     systemd.packages = [ cfg.package ];
 
     # https://github.com/NixOS/nixpkgs/issues/81138
-    systemd.user.services.systemd-lock-handler.wantedBy = [ "default.target" ];
+    systemd.user.services.systemd-lock-handler.autoStart = true;
   };
 
   meta = {
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index c454b110776b..fadbb590e566 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -243,7 +243,7 @@ in
 
     services.dbus.packages = [ gdm ];
 
-    systemd.user.services.dbus.wantedBy = [ "default.target" ];
+    systemd.user.services.dbus.autoStart = true;
 
     programs.dconf.profiles.gdm.databases = lib.optionals (!cfg.gdm.autoSuspend) [{
       settings."org/gnome/settings-daemon/plugins/power" = {
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 14e7769ca8fe..c7f4b00eb0c0 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -279,7 +279,7 @@ in
         script = config.system.userActivationScripts.script;
         unitConfig.ConditionUser = "!@system";
         serviceConfig.Type = "oneshot";
-        wantedBy = [ "default.target" ];
+        autoStart = true;
       };
     };
   };
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 87876867c572..52ec8e085a7c 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -823,7 +823,7 @@ in
         in
         {
           description = "Expand specified ZFS pools";
-          wantedBy = [ "default.target" ];
+          autoStart = true;
           after = [ "zfs.target" ];
 
           serviceConfig = {
diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
index 15b9f16eefef..d3590a5390a9 100644
--- a/nixos/modules/virtualisation/docker-rootless.nix
+++ b/nixos/modules/virtualisation/docker-rootless.nix
@@ -60,7 +60,7 @@ in
 
     # Taken from https://github.com/moby/moby/blob/master/contrib/dockerd-rootless-setuptool.sh
     systemd.user.services.docker = {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       description = "Docker Application Container Engine (Rootless)";
       # needs newuidmap from pkgs.shadow
       path = [ "/run/wrappers" ];
diff --git a/nixos/tests/ergochat.nix b/nixos/tests/ergochat.nix
index 2e9dc55e648e..b4416560f487 100644
--- a/nixos/tests/ergochat.nix
+++ b/nixos/tests/ergochat.nix
@@ -29,7 +29,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     systemd.services.ii = {
       requires = [ "network.target" ];
-      wantedBy = [ "default.target" ];
+      autoStart = true;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/tests/inspircd.nix b/nixos/tests/inspircd.nix
index f4d82054011c..f43fe59da2cc 100644
--- a/nixos/tests/inspircd.nix
+++ b/nixos/tests/inspircd.nix
@@ -30,7 +30,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     systemd.services.ii = {
       requires = [ "network.target" ];
-      wantedBy = [ "default.target" ];
+      autoStart = true;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/tests/maestral.nix b/nixos/tests/maestral.nix
index 52cc32cd0f4b..904ae67ac0ec 100644
--- a/nixos/tests/maestral.nix
+++ b/nixos/tests/maestral.nix
@@ -21,7 +21,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     {
       cli = { ... }: common {
         systemd.user.services.maestral = {
-          wantedBy = [ "default.target" ];
+          autoStart = true;
           serviceConfig.ExecStart = "${pkgs.maestral}/bin/maestral start --foreground";
         };
       };
diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index e268eb573808..b71d2eb9f1a8 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -37,7 +37,7 @@ import ./make-test-python.nix (
         description = "Sets up the music file(s) for MPD to use.";
         requires = [ "mpd.service" ];
         after = [ "mpd.service" ];
-        wantedBy = [ "default.target" ];
+        autoStart = true;
         script = ''
           cp ${track} ${musicDirectory}
         '';
diff --git a/nixos/tests/pam/pam-oath-login.nix b/nixos/tests/pam/pam-oath-login.nix
index dd6ef4a0abcb..c1b1beabe7d2 100644
--- a/nixos/tests/pam/pam-oath-login.nix
+++ b/nixos/tests/pam/pam-oath-login.nix
@@ -40,7 +40,7 @@ in
 
 
       systemd.services.setupOathSnakeoilFile = {
-        wantedBy = [ "default.target" ];
+        autoStart = true;
         before = [ "default.target" ];
         unitConfig = {
           type = "oneshot";
diff --git a/nixos/tests/solanum.nix b/nixos/tests/solanum.nix
index 1ecf91bce40b..b1665042db7b 100644
--- a/nixos/tests/solanum.nix
+++ b/nixos/tests/solanum.nix
@@ -29,7 +29,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     systemd.services.ii = {
       requires = [ "network.target" ];
-      wantedBy = [ "default.target" ];
+      autoStart = true;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/tests/sysinit-reactivation.nix b/nixos/tests/sysinit-reactivation.nix
index 1a0caecb610a..ab05d8126c93 100644
--- a/nixos/tests/sysinit-reactivation.nix
+++ b/nixos/tests/sysinit-reactivation.nix
@@ -65,7 +65,7 @@ in
     };
 
     systemd.services.post-sysinit = {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       serviceConfig.Type = "oneshot";
       serviceConfig.RemainAfterExit = true;
       environment = {
diff --git a/nixos/tests/systemd-journal-upload.nix b/nixos/tests/systemd-journal-upload.nix
index 0cbde379aee9..949bda3e6e63 100644
--- a/nixos/tests/systemd-journal-upload.nix
+++ b/nixos/tests/systemd-journal-upload.nix
@@ -34,7 +34,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     # Wait for the PEMs to arrive
     systemd.services.systemd-journal-upload.wantedBy = lib.mkForce [];
     systemd.paths.systemd-journal-upload = {
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       # This file must be copied last
       pathConfig.PathExists = [ "/run/secrets/ca.cert.pem" ];
     };
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index 63c52227e7fd..e56fb5077739 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -60,7 +60,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     systemd.user.services.testservice2 = {
       description = "Test Service 2";
-      wantedBy = [ "default.target" ];
+      autoStart = true;
       serviceConfig.Type = "oneshot";
       script = ''
         if [ "$XXX_USER" = bar ]; then
diff --git a/nixos/tests/xrdp-with-audio-pulseaudio.nix b/nixos/tests/xrdp-with-audio-pulseaudio.nix
index 27da7c457c49..04f60e5c4555 100644
--- a/nixos/tests/xrdp-with-audio-pulseaudio.nix
+++ b/nixos/tests/xrdp-with-audio-pulseaudio.nix
@@ -40,7 +40,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
           ${pkgs.pulseaudio}/bin/pactl get-default-sink | tee /tmp/pulseaudio-sink
 
         '';
-        wantedBy = [ "default.target" ];
+        autoStart = true;
       };
 
       networking.firewall.allowedTCPPorts = [ 3389 ];
