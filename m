From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gdm: add `xorg` option
Date: Tue, 11 Mar 2025 07:04:05 +0000
Message-ID: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902/commits/4bfed7f589a595526a47e3406eb16abf0a9ae581
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows toggling the Xorg session, similar to the `wayland` option.
It's primarily intended to allow for using the Wayland session
exclusively
---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 .../services/x11/display-managers/gdm.nix     | 33 ++++++++++++++++---
 2 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index da6b49ab689a..bd016d1ce5c6 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -501,6 +501,8 @@
 
 - `services.cloudflared` now uses a dynamic user, and its `user` and `group` options have been removed. If the user or group is still necessary, they can be created manually.
 
+- GNOME/GDM's X11 session can be disabled via the new [](#opt-services.xserver.displayManager.gdm.xorg) option.
+
 - The Home Assistant module has new options {option}`services.home-assistant.blueprints.automation`, `services.home-assistant.blueprints.script`, and {option}`services.home-assistant.blueprints.template` that allow for the declarative installation of [blueprints](https://www.home-assistant.io/docs/blueprint/) into the appropriate configuration directories.
 
 - `services.dovecot2.modules` have been removed, now need to use `environment.systemPackages` to load additional Dovecot modules.
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index d5bad47e52a4..39771c326673 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -105,6 +105,14 @@ in
         '';
       };
 
+      xorg = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Allow GDM to run on Xorg.
+        '';
+      };
+
       autoSuspend = lib.mkOption {
         default = true;
         description = ''
@@ -147,6 +155,13 @@ in
 
   config = lib.mkIf cfg.gdm.enable {
 
+    assertions = [
+      {
+        assertion = cfg.gdm.wayland || cfg.gdm.xorg;
+        message = "Either the Wayland or Xorg session must be enabled.";
+      }
+    ];
+
     services.xserver.displayManager.lightdm.enable = false;
 
     users.users.gdm = {
@@ -168,9 +183,8 @@ in
       # Enable desktop session data
       enable = true;
 
-      environment =
+      environment = lib.mkMerge [
         {
-          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);
           XDG_DATA_DIRS = lib.makeSearchPath "share" [
             gdm # for gnome-login.session
             config.services.displayManager.sessionData.desktops
@@ -179,12 +193,18 @@ in
             pkgs.hicolor-icon-theme # empty icon theme as a base
           ];
         }
-        // lib.optionalAttrs (xSessionWrapper != null) {
+
+        (lib.mkIf cfg.gdm.xorg {
+          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);
+        })
+
+        (lib.mkIf (cfg.gdm.xorg && xSessionWrapper != null) {
           # Make GDM use this wrapper before running the session, which runs the
           # configured setupCommands. This relies on a patched GDM which supports
           # this environment variable.
           GDM_X_SESSION_WRAPPER = "${xSessionWrapper}";
-        };
+        })
+      ];
       execCmd = "exec ${gdm}/bin/gdm";
       preStart = lib.optionalString (defaultSessionName != null) ''
         # Set default session in session chooser to a specified values – basically ignore session history.
@@ -297,6 +317,7 @@ in
     services.xserver.displayManager.gdm.settings = {
       daemon = lib.mkMerge [
         { WaylandEnable = cfg.gdm.wayland; }
+        { XorgEnable = cfg.gdm.xorg; }
         # nested if else didn't work
         (lib.mkIf (config.services.displayManager.autoLogin.enable && cfg.gdm.autoLogin.delay != 0) {
           TimedLoginEnable = true;
@@ -315,7 +336,9 @@ in
 
     environment.etc."gdm/custom.conf".source = configFile;
 
-    environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
+    environment.etc."gdm/Xsession" = lib.mkIf cfg.gdm.xorg {
+      source = config.services.displayManager.sessionData.wrapper;
+    };
 
     # GDM LFS PAM modules, adapted somehow to NixOS
     security.pam.services = {
