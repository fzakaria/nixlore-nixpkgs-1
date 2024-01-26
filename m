From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.gnome.gnome-settings-daemon: allow disabling of arbitrary plugins
Date: Fri, 26 Jan 2024 21:59:19 +0000
Message-ID: <284118.patch.64a97296ebbe@nixpkgs.nixlore.dev>
In-Reply-To: <284118@nixpkgs.nixlore.dev>
References: <284118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284118/commits/64a97296ebbe6eb2af0ad6ea73bda6b0d1de4b39
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/gnome-settings-daemon.nix  | 44 +++++++++++++++----
 .../core/gnome-settings-daemon/default.nix    |  8 ++++
 .../disabled-plugins.patch                    | 11 +++++
 3 files changed, 54 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/desktops/gnome/core/gnome-settings-daemon/disabled-plugins.patch

diff --git a/nixos/modules/services/desktops/gnome/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome/gnome-settings-daemon.nix
index ca739b06a5a5..3522e981455a 100644
--- a/nixos/modules/services/desktops/gnome/gnome-settings-daemon.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-settings-daemon.nix
@@ -8,6 +8,8 @@ let
 
   cfg = config.services.gnome.gnome-settings-daemon;
 
+  pkg = pkgs.gnome.gnome-settings-daemon.override { inherit (cfg) disabled-plugins; };
+
 in
 
 {
@@ -36,6 +38,36 @@ in
 
       enable = mkEnableOption (lib.mdDoc "GNOME Settings Daemon");
 
+      disabled-plugins = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = lib.mdDoc ''
+          Which of the gnome-settings-daemon plugins to disable.
+          Each of those plugins runs a user-level systemd service
+          called "org.gnome.SettingsDaemon.<x>".
+
+          As of Gnome 45, the plugins were:
+
+            a11y-settings,       GNOME accessibility (impacts keyboard shortcuts)
+            color,               GNOME color management (impacts night shift)
+            datetime,            GNOME date & time
+            power,               GNOME power management
+            housekeeping,        GNOME maintenance of expirable data
+            keyboard,            GNOME keyboard configuration
+            media-keys,          GNOME keyboard shortcuts
+            screensaver-proxy,   GNOME FreeDesktop screensaver
+            sharing,             GNOME file sharing
+            sound,               GNOME sound sample caching
+            usb-protection,      GNOME USB protection
+            xsettings,           GNOME XSettings
+            smartcard,           GNOME smartcard
+            wacom,               GNOME Wacom tablet support
+            print-notifications, GNOME printer notifications
+            rfkill,              GNOME RFKill support
+            wwan,                GNOME WWan support
+        '';
+      };
+
     };
 
   };
@@ -45,17 +77,11 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [
-      pkgs.gnome.gnome-settings-daemon
-    ];
+    environment.systemPackages = [ pkg ];
 
-    services.udev.packages = [
-      pkgs.gnome.gnome-settings-daemon
-    ];
+    services.udev.packages = [ pkg ];
 
-    systemd.packages = [
-      pkgs.gnome.gnome-settings-daemon
-    ];
+    systemd.packages = [ pkg ];
 
     systemd.user.targets."gnome-session-x11-services".wants = [
       "org.gnome.SettingsDaemon.XSettings.service"
diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix
index 1719127a6cbc..f18976428aa6 100644
--- a/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix
@@ -36,6 +36,7 @@
 , tzdata
 , gcr_4
 , gnome-session-ctl
+, disabled-plugins ? []
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,13 @@ stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       inherit tzdata;
     })
+
+    # HACK: We want to be able to disable arbitrary gnome-settings-daemon plugins,
+    # but Meson does not support this, so we need to convince it to anyway.
+    (substituteAll {
+      src = ./disabled-plugins.patch;
+      disabled = lib.concatStringsSep ", " (map (x: "'" + x + "'") disabled-plugins);
+    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/disabled-plugins.patch b/pkgs/desktops/gnome/core/gnome-settings-daemon/disabled-plugins.patch
new file mode 100644
index 000000000000..9ce87a607557
--- /dev/null
+++ b/pkgs/desktops/gnome/core/gnome-settings-daemon/disabled-plugins.patch
@@ -0,0 +1,11 @@
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -18,6 +18,6 @@
+     ['wwan', 'Wwan', 'GNOME WWan support'],
+ ]
+
+-disabled_plugins = []
++disabled_plugins = [@disabled@]
+
+ if not enable_smartcard
+     disabled_plugins += ['smartcard']
\ No newline at end of file
