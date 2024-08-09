From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/gdm: add package option
Date: Fri, 09 Aug 2024 12:25:26 +0000
Message-ID: <333437.patch.2d6d7f23e6dd@nixpkgs.nixlore.dev>
In-Reply-To: <333437@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437/commits/2d6d7f23e6ddce569bfd31ee4d47d77275369248
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/gdm.nix        | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index fde97c92d61a..7eb9d62a52d9 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -3,7 +3,7 @@
 let
 
   cfg = config.services.xserver.displayManager;
-  gdm = pkgs.gnome.gdm;
+  inherit (cfg.gdm) package;
   pamCfg = config.security.pam.services;
   settingsFormat = pkgs.formats.ini { };
   configFile = settingsFormat.generate "custom.conf" cfg.gdm.settings;
@@ -66,6 +66,8 @@ in
 
       enable = lib.mkEnableOption "GDM, the GNOME Display Manager";
 
+      package = lib.mkPackageOption pkgs [ "gnome" "gdm" ] { };
+
       debug = lib.mkEnableOption "debugging messages in GDM";
 
       # Auto login options specific to GDM
@@ -151,7 +153,7 @@ in
           GDM_X_SERVER_EXTRA_ARGS = toString
             (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);
           XDG_DATA_DIRS = lib.makeSearchPath "share" [
-            gdm # for gnome-login.session
+            package # for gnome-login.session
             config.services.displayManager.sessionData.desktops
             pkgs.gnome.gnome-control-center # for accessibility icon
             pkgs.adwaita-icon-theme
@@ -163,7 +165,7 @@ in
           # this environment variable.
           GDM_X_SESSION_WRAPPER = "${xSessionWrapper}";
         };
-        execCmd = "exec ${gdm}/bin/gdm";
+        execCmd = "exec ${package}/bin/gdm";
         preStart = lib.optionalString (defaultSessionName != null) ''
           # Set default session in session chooser to a specified values – basically ignore session history.
           ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
@@ -200,12 +202,12 @@ in
       "rc-local.service"
       "systemd-machined.service"
       "systemd-user-sessions.service"
-      "getty@tty${gdm.initialVT}.service"
+      "getty@tty${package.initialVT}.service"
       "plymouth-quit.service"
       "plymouth-start.service"
     ];
     systemd.services.display-manager.conflicts = [
-      "getty@tty${gdm.initialVT}.service"
+      "getty@tty${package.initialVT}.service"
       "plymouth-quit.service"
     ];
     systemd.services.display-manager.onFailure = [
@@ -237,7 +239,7 @@ in
     # Allow choosing an user account
     services.accounts-daemon.enable = true;
 
-    services.dbus.packages = [ gdm ];
+    services.dbus.packages = [ package ];
 
     systemd.user.services.dbus.wantedBy = [ "default.target" ];
 
@@ -253,7 +255,7 @@ in
         banner-message-enable = true;
         banner-message-text = cfg.gdm.banner;
       };
-    }] ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
+    }] ++ [ "${package}/share/gdm/greeter-dconf-defaults" ];
 
     # Use AutomaticLogin if delay is zero, because it's immediate.
     # Otherwise with TimedLogin with zero seconds the prompt is still
