From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/sddm: move option from services.xserver.displayManager.sddm to services.displayManager.sddm
Date: Tue, 27 Feb 2024 20:16:58 +0000
Message-ID: <291913.patch.0d3ab0d4ece5@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913/commits/0d3ab0d4ece5941c4a2e5a7db4d6897375b0c27f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is not just X anymore
---
 nixos/modules/module-list.nix                 |   2 +-
 .../services/display-managers/sddm.nix        | 382 ++++++++++++++++++
 .../services/x11/display-managers/sddm.nix    | 367 -----------------
 3 files changed, 383 insertions(+), 368 deletions(-)
 create mode 100644 nixos/modules/services/display-managers/sddm.nix
 delete mode 100644 nixos/modules/services/x11/display-managers/sddm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6f3153d3b7e..49948fce6f3f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -510,6 +510,7 @@
   ./services/development/zammad.nix
   ./services/display-managers/default.nix
   ./services/display-managers/greetd.nix
+  ./services/display-managers/sddm.nix
   ./services/editors/emacs.nix
   ./services/editors/haste.nix
   ./services/editors/infinoted.nix
@@ -1445,7 +1446,6 @@
   ./services/x11/display-managers/default.nix
   ./services/x11/display-managers/gdm.nix
   ./services/x11/display-managers/lightdm.nix
-  ./services/x11/display-managers/sddm.nix
   ./services/x11/display-managers/slim.nix
   ./services/x11/display-managers/startx.nix
   ./services/x11/display-managers/sx.nix
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
new file mode 100644
index 000000000000..cf8892a816bd
--- /dev/null
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -0,0 +1,382 @@
+{ config, lib, pkgs, ... }:
+
+let
+  xcfg = config.services.xserver;
+  dmcfg = xcfg.displayManager;
+  cfg = config.services.displayManager.sddm;
+  xEnv = config.systemd.services.display-manager.environment;
+
+  sddm = cfg.package.override (old: {
+    withWayland = cfg.wayland.enable;
+    extraPackages = old.extraPackages or [ ] ++ cfg.extraPackages;
+  });
+
+  iniFmt = pkgs.formats.ini { };
+
+  inherit (lib)
+    concatMapStrings concatStringsSep getExe
+    attrNames getAttr optionalAttrs optionalString
+    mkRemovedOptionModule mkRenamedOptionModule mkIf mkEnableOption mkOption mkPackageOption types
+    ;
+
+  xserverWrapper = pkgs.writeShellScript "xserver-wrapper" ''
+    ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
+    exec systemd-cat -t xserver-wrapper ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} "$@"
+  '';
+
+  Xsetup = pkgs.writeShellScript "Xsetup" ''
+    ${cfg.setupScript}
+    ${dmcfg.setupCommands}
+  '';
+
+  Xstop = pkgs.writeShellScript "Xstop" ''
+    ${cfg.stopScript}
+  '';
+
+  defaultConfig = {
+    General = {
+      HaltCommand = "/run/current-system/systemd/bin/systemctl poweroff";
+      RebootCommand = "/run/current-system/systemd/bin/systemctl reboot";
+      Numlock = if cfg.autoNumlock then "on" else "none"; # on, off none
+
+      # Implementation is done via pkgs/applications/display-managers/sddm/sddm-default-session.patch
+      DefaultSession = optionalString (dmcfg.defaultSession != null) "${dmcfg.defaultSession}.desktop";
+
+      DisplayServer = if cfg.wayland.enable then "wayland" else "x11";
+    } // optionalAttrs (cfg.wayland.compositor == "kwin") {
+      GreeterEnvironment = concatStringsSep " " [
+        "LANG=C.UTF-8"
+        "QT_WAYLAND_SHELL_INTEGRATION=layer-shell"
+      ];
+      InputMethod = ""; # needed if we are using --inputmethod with kwin
+    };
+
+    Theme = {
+      Current = cfg.theme;
+      ThemeDir = "/run/current-system/sw/share/sddm/themes";
+      FacesDir = "/run/current-system/sw/share/sddm/faces";
+    } // optionalAttrs (cfg.theme == "breeze") {
+      CursorTheme = "breeze_cursors";
+      CursorSize = 24;
+    };
+
+    Users = {
+      MaximumUid = config.ids.uids.nixbld;
+      HideUsers = concatStringsSep "," dmcfg.hiddenUsers;
+      HideShells = "/run/current-system/sw/bin/nologin";
+    };
+
+    X11 = {
+      MinimumVT = if xcfg.tty != null then xcfg.tty else 7;
+      ServerPath = toString xserverWrapper;
+      XephyrPath = "${pkgs.xorg.xorgserver.out}/bin/Xephyr";
+      SessionCommand = toString dmcfg.sessionData.wrapper;
+      SessionDir = "${dmcfg.sessionData.desktops}/share/xsessions";
+      XauthPath = "${pkgs.xorg.xauth}/bin/xauth";
+      DisplayCommand = toString Xsetup;
+      DisplayStopCommand = toString Xstop;
+      EnableHiDPI = cfg.enableHidpi;
+    };
+
+    Wayland = {
+      EnableHiDPI = cfg.enableHidpi;
+      SessionDir = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
+      CompositorCommand = lib.optionalString cfg.wayland.enable cfg.wayland.compositorCommand;
+    };
+  } // optionalAttrs dmcfg.autoLogin.enable {
+    Autologin = {
+      User = dmcfg.autoLogin.user;
+      Session = autoLoginSessionName;
+      Relogin = cfg.autoLogin.relogin;
+    };
+  };
+
+  cfgFile =
+    iniFmt.generate "sddm.conf" (lib.recursiveUpdate defaultConfig cfg.settings);
+
+  autoLoginSessionName =
+    "${dmcfg.sessionData.autologinSession}.desktop";
+
+  compositorCmds = {
+    kwin = concatStringsSep " " [
+      "${lib.getBin pkgs.kdePackages.kwin}/bin/kwin_wayland"
+      "--no-global-shortcuts"
+      "--no-kactivities"
+      "--no-lockscreen"
+      "--locale1"
+    ];
+    # This is basically the upstream default, but with Weston referenced by full path
+    # and the configuration generated from NixOS options.
+    weston =
+      let
+        westonIni = (pkgs.formats.ini { }).generate "weston.ini" {
+          libinput = {
+            enable-tap = xcfg.libinput.mouse.tapping;
+            left-handed = xcfg.libinput.mouse.leftHanded;
+          };
+          keyboard = {
+            keymap_model = xcfg.xkb.model;
+            keymap_layout = xcfg.xkb.layout;
+            keymap_variant = xcfg.xkb.variant;
+            keymap_options = xcfg.xkb.options;
+          };
+        };
+      in
+      "${getExe pkgs.weston} --shell=kiosk -c ${westonIni}";
+  };
+
+in
+{
+  imports = [
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "autoLogin" "minimumUid" ] [ "services" "displayManager" "sddm" "autoLogin" "minimumUid" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "autoLogin" "relogin" ] [ "services" "displayManager" "sddm" "autoLogin" "relogin" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "autoNumlock" ] [ "services" "displayManager" "sddm" "autoNumlock" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "enable" ]      [ "services" "displayManager" "sddm" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "enableHidpi" ] [ "services" "displayManager" "sddm" "enableHidpi" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "extraPackages" ] [ "services" "displayManager" "sddm" "extraPackages" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "package" ]     [ "services" "displayManager" "sddm" "package" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "settings" ]    [ "services" "displayManager" "sddm" "settings" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "setupScript" ] [ "services" "displayManager" "sddm" "setupScript" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "stopScript" ]  [ "services" "displayManager" "sddm" "stopScript" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "theme" ]       [ "services" "displayManager" "sddm" "theme" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "wayland" "enable" ] [ "services" "displayManager" "sddm" "wayland" "enable" ])
+
+    (mkRemovedOptionModule
+      [ "services" "displayManager" "sddm" "themes" ]
+      "Set the option `services.displayManager.sddm.package' instead.")
+    (mkRenamedOptionModule
+      [ "services" "displayManager" "sddm" "autoLogin" "enable" ]
+      [ "services" "displayManager" "autoLogin" "enable" ])
+    (mkRenamedOptionModule
+      [ "services" "displayManager" "sddm" "autoLogin" "user" ]
+      [ "services" "displayManager" "autoLogin" "user" ])
+    (mkRemovedOptionModule
+      [ "services" "displayManager" "sddm" "extraConfig" ]
+      "Set the option `services.displayManager.sddm.settings' instead.")
+  ];
+
+  options = {
+
+    services.displayManager.sddm = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to enable sddm as the display manager.
+        '';
+      };
+
+      package = mkPackageOption pkgs [ "plasma5Packages" "sddm" ] { };
+
+      enableHidpi = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether to enable automatic HiDPI mode.
+        '';
+      };
+
+      settings = mkOption {
+        type = iniFmt.type;
+        default = { };
+        example = {
+          Autologin = {
+            User = "john";
+            Session = "plasma.desktop";
+          };
+        };
+        description = lib.mdDoc ''
+          Extra settings merged in and overwriting defaults in sddm.conf.
+        '';
+      };
+
+      theme = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          Greeter theme to use.
+        '';
+      };
+
+      extraPackages = mkOption {
+        type = types.listOf types.package;
+        default = [ ];
+        defaultText = "[]";
+        description = lib.mdDoc ''
+          Extra Qt plugins / QML libraries to add to the environment.
+        '';
+      };
+
+      autoNumlock = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Enable numlock at login.
+        '';
+      };
+
+      setupScript = mkOption {
+        type = types.str;
+        default = "";
+        example = ''
+          # workaround for using NVIDIA Optimus without Bumblebee
+          xrandr --setprovideroutputsource modesetting NVIDIA-0
+          xrandr --auto
+        '';
+        description = lib.mdDoc ''
+          A script to execute when starting the display server. DEPRECATED, please
+          use {option}`services.xserver.displayManager.setupCommands`.
+        '';
+      };
+
+      stopScript = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          A script to execute when stopping the display server.
+        '';
+      };
+
+      # Configuration for automatic login specific to SDDM
+      autoLogin = {
+        relogin = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            If true automatic login will kick in again on session exit (logout), otherwise it
+            will only log in automatically when the display-manager is started.
+          '';
+        };
+
+        minimumUid = mkOption {
+          type = types.ints.u16;
+          default = 1000;
+          description = lib.mdDoc ''
+            Minimum user ID for auto-login user.
+          '';
+        };
+      };
+
+      # Experimental Wayland support
+      wayland = {
+        enable = mkEnableOption "experimental Wayland support";
+
+        compositor = mkOption {
+          description = lib.mdDoc "The compositor to use: ${lib.concatStringsSep ", " (builtins.attrNames compositorCmds)}";
+          type = types.enum (builtins.attrNames compositorCmds);
+          default = "weston";
+        };
+
+        compositorCommand = mkOption {
+          type = types.str;
+          internal = true;
+          default = compositorCmds.${cfg.wayland.compositor};
+          description = lib.mdDoc "Command used to start the selected compositor";
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = xcfg.enable;
+        message = ''
+          SDDM requires services.xserver.enable to be true
+        '';
+      }
+      {
+        assertion = dmcfg.autoLogin.enable -> autoLoginSessionName != null;
+        message = ''
+          SDDM auto-login requires that services.xserver.displayManager.defaultSession is set.
+        '';
+      }
+    ];
+
+    services.displayManager = {
+      enable = true;
+      execCmd = "exec /run/current-system/sw/bin/sddm";
+    };
+
+    security.pam.services = {
+      sddm.text = ''
+        auth      substack      login
+        account   include       login
+        password  substack      login
+        session   include       login
+      '';
+
+      sddm-greeter.text = ''
+        auth     required       pam_succeed_if.so audit quiet_success user = sddm
+        auth     optional       pam_permit.so
+
+        account  required       pam_succeed_if.so audit quiet_success user = sddm
+        account  sufficient     pam_unix.so
+
+        password required       pam_deny.so
+
+        session  required       pam_succeed_if.so audit quiet_success user = sddm
+        session  required       pam_env.so conffile=/etc/pam/environment readenv=0
+        session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
+        session  optional       pam_keyinit.so force revoke
+        session  optional       pam_permit.so
+      '';
+
+      sddm-autologin.text = ''
+        auth     requisite pam_nologin.so
+        auth     required  pam_succeed_if.so uid >= ${toString cfg.autoLogin.minimumUid} quiet
+        auth     required  pam_permit.so
+
+        account  include   sddm
+
+        password include   sddm
+
+        session  include   sddm
+      '';
+    };
+
+    users.users.sddm = {
+      createHome = true;
+      home = "/var/lib/sddm";
+      group = "sddm";
+      uid = config.ids.uids.sddm;
+    };
+
+    environment = {
+      etc."sddm.conf".source = cfgFile;
+      pathsToLink = [
+        "/share/sddm"
+      ];
+      systemPackages = [ sddm ];
+    };
+
+    users.groups.sddm.gid = config.ids.gids.sddm;
+
+    services = {
+      dbus.packages = [ sddm ];
+      xserver = {
+        # To enable user switching, allow sddm to allocate TTYs/displays dynamically.
+        tty = null;
+        display = null;
+      };
+    };
+
+    systemd = {
+      tmpfiles.packages = [ sddm ];
+
+      # We're not using the upstream unit, so copy these: https://github.com/sddm/sddm/blob/develop/services/sddm.service.in
+      services.display-manager = {
+        after = [
+          "systemd-user-sessions.service"
+          "getty@tty7.service"
+          "plymouth-quit.service"
+          "systemd-logind.service"
+        ];
+        conflicts = [
+          "getty@tty7.service"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
deleted file mode 100644
index 97351c5fd9fb..000000000000
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ /dev/null
@@ -1,367 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-let
-  xcfg = config.services.xserver;
-  dmcfg = xcfg.displayManager;
-  cfg = dmcfg.sddm;
-  xEnv = config.systemd.services.display-manager.environment;
-
-  sddm = cfg.package.override (old: {
-    withWayland = cfg.wayland.enable;
-    extraPackages = old.extraPackages or [ ] ++ cfg.extraPackages;
-  });
-
-  iniFmt = pkgs.formats.ini { };
-
-  inherit (lib)
-    concatMapStrings concatStringsSep getExe
-    attrNames getAttr optionalAttrs optionalString
-    mkRemovedOptionModule mkRenamedOptionModule mkIf mkEnableOption mkOption mkPackageOption types
-    ;
-
-  xserverWrapper = pkgs.writeShellScript "xserver-wrapper" ''
-    ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
-    exec systemd-cat -t xserver-wrapper ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} "$@"
-  '';
-
-  Xsetup = pkgs.writeShellScript "Xsetup" ''
-    ${cfg.setupScript}
-    ${dmcfg.setupCommands}
-  '';
-
-  Xstop = pkgs.writeShellScript "Xstop" ''
-    ${cfg.stopScript}
-  '';
-
-  defaultConfig = {
-    General = {
-      HaltCommand = "/run/current-system/systemd/bin/systemctl poweroff";
-      RebootCommand = "/run/current-system/systemd/bin/systemctl reboot";
-      Numlock = if cfg.autoNumlock then "on" else "none"; # on, off none
-
-      # Implementation is done via pkgs/applications/display-managers/sddm/sddm-default-session.patch
-      DefaultSession = optionalString (dmcfg.defaultSession != null) "${dmcfg.defaultSession}.desktop";
-
-      DisplayServer = if cfg.wayland.enable then "wayland" else "x11";
-    } // optionalAttrs (cfg.wayland.compositor == "kwin") {
-      GreeterEnvironment = concatStringsSep " " [
-        "LANG=C.UTF-8"
-        "QT_WAYLAND_SHELL_INTEGRATION=layer-shell"
-      ];
-      InputMethod = ""; # needed if we are using --inputmethod with kwin
-    };
-
-    Theme = {
-      Current = cfg.theme;
-      ThemeDir = "/run/current-system/sw/share/sddm/themes";
-      FacesDir = "/run/current-system/sw/share/sddm/faces";
-    } // optionalAttrs (cfg.theme == "breeze") {
-      CursorTheme = "breeze_cursors";
-      CursorSize = 24;
-    };
-
-    Users = {
-      MaximumUid = config.ids.uids.nixbld;
-      HideUsers = concatStringsSep "," dmcfg.hiddenUsers;
-      HideShells = "/run/current-system/sw/bin/nologin";
-    };
-
-    X11 = {
-      MinimumVT = if xcfg.tty != null then xcfg.tty else 7;
-      ServerPath = toString xserverWrapper;
-      XephyrPath = "${pkgs.xorg.xorgserver.out}/bin/Xephyr";
-      SessionCommand = toString dmcfg.sessionData.wrapper;
-      SessionDir = "${dmcfg.sessionData.desktops}/share/xsessions";
-      XauthPath = "${pkgs.xorg.xauth}/bin/xauth";
-      DisplayCommand = toString Xsetup;
-      DisplayStopCommand = toString Xstop;
-      EnableHiDPI = cfg.enableHidpi;
-    };
-
-    Wayland = {
-      EnableHiDPI = cfg.enableHidpi;
-      SessionDir = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
-      CompositorCommand = lib.optionalString cfg.wayland.enable cfg.wayland.compositorCommand;
-    };
-  } // optionalAttrs dmcfg.autoLogin.enable {
-    Autologin = {
-      User = dmcfg.autoLogin.user;
-      Session = autoLoginSessionName;
-      Relogin = cfg.autoLogin.relogin;
-    };
-  };
-
-  cfgFile =
-    iniFmt.generate "sddm.conf" (lib.recursiveUpdate defaultConfig cfg.settings);
-
-  autoLoginSessionName =
-    "${dmcfg.sessionData.autologinSession}.desktop";
-
-  compositorCmds = {
-    kwin = concatStringsSep " " [
-      "${lib.getBin pkgs.kdePackages.kwin}/bin/kwin_wayland"
-      "--no-global-shortcuts"
-      "--no-kactivities"
-      "--no-lockscreen"
-      "--locale1"
-    ];
-    # This is basically the upstream default, but with Weston referenced by full path
-    # and the configuration generated from NixOS options.
-    weston =
-      let
-        westonIni = (pkgs.formats.ini { }).generate "weston.ini" {
-          libinput = {
-            enable-tap = xcfg.libinput.mouse.tapping;
-            left-handed = xcfg.libinput.mouse.leftHanded;
-          };
-          keyboard = {
-            keymap_model = xcfg.xkb.model;
-            keymap_layout = xcfg.xkb.layout;
-            keymap_variant = xcfg.xkb.variant;
-            keymap_options = xcfg.xkb.options;
-          };
-        };
-      in
-      "${getExe pkgs.weston} --shell=kiosk -c ${westonIni}";
-  };
-
-in
-{
-  imports = [
-    (mkRemovedOptionModule
-      [ "services" "displayManager" "sddm" "themes" ]
-      "Set the option `services.displayManager.sddm.package' instead.")
-    (mkRenamedOptionModule
-      [ "services" "displayManager" "sddm" "autoLogin" "enable" ]
-      [ "services" "displayManager" "autoLogin" "enable" ])
-    (mkRenamedOptionModule
-      [ "services" "displayManager" "sddm" "autoLogin" "user" ]
-      [ "services" "displayManager" "autoLogin" "user" ])
-    (mkRemovedOptionModule
-      [ "services" "displayManager" "sddm" "extraConfig" ]
-      "Set the option `services.displayManager.sddm.settings' instead.")
-  ];
-
-  options = {
-
-    services.xserver.displayManager.sddm = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Whether to enable sddm as the display manager.
-        '';
-      };
-
-      package = mkPackageOption pkgs [ "plasma5Packages" "sddm" ] { };
-
-      enableHidpi = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          Whether to enable automatic HiDPI mode.
-        '';
-      };
-
-      settings = mkOption {
-        type = iniFmt.type;
-        default = { };
-        example = {
-          Autologin = {
-            User = "john";
-            Session = "plasma.desktop";
-          };
-        };
-        description = lib.mdDoc ''
-          Extra settings merged in and overwriting defaults in sddm.conf.
-        '';
-      };
-
-      theme = mkOption {
-        type = types.str;
-        default = "";
-        description = lib.mdDoc ''
-          Greeter theme to use.
-        '';
-      };
-
-      extraPackages = mkOption {
-        type = types.listOf types.package;
-        default = [ ];
-        defaultText = "[]";
-        description = lib.mdDoc ''
-          Extra Qt plugins / QML libraries to add to the environment.
-        '';
-      };
-
-      autoNumlock = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Enable numlock at login.
-        '';
-      };
-
-      setupScript = mkOption {
-        type = types.str;
-        default = "";
-        example = ''
-          # workaround for using NVIDIA Optimus without Bumblebee
-          xrandr --setprovideroutputsource modesetting NVIDIA-0
-          xrandr --auto
-        '';
-        description = lib.mdDoc ''
-          A script to execute when starting the display server. DEPRECATED, please
-          use {option}`services.xserver.displayManager.setupCommands`.
-        '';
-      };
-
-      stopScript = mkOption {
-        type = types.str;
-        default = "";
-        description = lib.mdDoc ''
-          A script to execute when stopping the display server.
-        '';
-      };
-
-      # Configuration for automatic login specific to SDDM
-      autoLogin = {
-        relogin = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            If true automatic login will kick in again on session exit (logout), otherwise it
-            will only log in automatically when the display-manager is started.
-          '';
-        };
-
-        minimumUid = mkOption {
-          type = types.ints.u16;
-          default = 1000;
-          description = lib.mdDoc ''
-            Minimum user ID for auto-login user.
-          '';
-        };
-      };
-
-      # Experimental Wayland support
-      wayland = {
-        enable = mkEnableOption "experimental Wayland support";
-
-        compositor = mkOption {
-          description = lib.mdDoc "The compositor to use: ${lib.concatStringsSep ", " (builtins.attrNames compositorCmds)}";
-          type = types.enum (builtins.attrNames compositorCmds);
-          default = "weston";
-        };
-
-        compositorCommand = mkOption {
-          type = types.str;
-          internal = true;
-          default = compositorCmds.${cfg.wayland.compositor};
-          description = lib.mdDoc "Command used to start the selected compositor";
-        };
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion = xcfg.enable;
-        message = ''
-          SDDM requires services.xserver.enable to be true
-        '';
-      }
-      {
-        assertion = dmcfg.autoLogin.enable -> autoLoginSessionName != null;
-        message = ''
-          SDDM auto-login requires that services.xserver.displayManager.defaultSession is set.
-        '';
-      }
-    ];
-
-    services.displayManager.execCmd = "exec /run/current-system/sw/bin/sddm";
-
-    security.pam.services = {
-      sddm.text = ''
-        auth      substack      login
-        account   include       login
-        password  substack      login
-        session   include       login
-      '';
-
-      sddm-greeter.text = ''
-        auth     required       pam_succeed_if.so audit quiet_success user = sddm
-        auth     optional       pam_permit.so
-
-        account  required       pam_succeed_if.so audit quiet_success user = sddm
-        account  sufficient     pam_unix.so
-
-        password required       pam_deny.so
-
-        session  required       pam_succeed_if.so audit quiet_success user = sddm
-        session  required       pam_env.so conffile=/etc/pam/environment readenv=0
-        session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
-        session  optional       pam_keyinit.so force revoke
-        session  optional       pam_permit.so
-      '';
-
-      sddm-autologin.text = ''
-        auth     requisite pam_nologin.so
-        auth     required  pam_succeed_if.so uid >= ${toString cfg.autoLogin.minimumUid} quiet
-        auth     required  pam_permit.so
-
-        account  include   sddm
-
-        password include   sddm
-
-        session  include   sddm
-      '';
-    };
-
-    users.users.sddm = {
-      createHome = true;
-      home = "/var/lib/sddm";
-      group = "sddm";
-      uid = config.ids.uids.sddm;
-    };
-
-    environment = {
-      etc."sddm.conf".source = cfgFile;
-      pathsToLink = [
-        "/share/sddm"
-      ];
-      systemPackages = [ sddm ];
-    };
-
-    users.groups.sddm.gid = config.ids.gids.sddm;
-
-    services = {
-      dbus.packages = [ sddm ];
-      xserver = {
-        displayManager.job.execCmd = "exec /run/current-system/sw/bin/sddm";
-        # To enable user switching, allow sddm to allocate TTYs/displays dynamically.
-        tty = null;
-        display = null;
-      };
-    };
-
-    systemd = {
-      tmpfiles.packages = [ sddm ];
-
-      # We're not using the upstream unit, so copy these: https://github.com/sddm/sddm/blob/develop/services/sddm.service.in
-      services.display-manager = {
-        after = [
-          "systemd-user-sessions.service"
-          "getty@tty7.service"
-          "plymouth-quit.service"
-          "systemd-logind.service"
-        ];
-        conflicts = [
-          "getty@tty7.service"
-        ];
-      };
-    };
-  };
-}
