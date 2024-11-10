From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/quicktile: init module
Date: Sun, 10 Nov 2024 21:35:33 +0000
Message-ID: <355076.patch.19f12ed1938c@nixpkgs.nixlore.dev>
In-Reply-To: <355076@nixpkgs.nixlore.dev>
References: <355076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355076/commits/19f12ed1938c04db6d363ca7ee9ecb0986cb645b
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/x11/quicktile.nix      | 95 +++++++++++++++++++
 3 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/x11/quicktile.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 335618dbc48d..f6d855c9160c 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -131,6 +131,8 @@
 
 - [zeronsd](https://github.com/zerotier/zeronsd), a DNS server for ZeroTier users. Available with [services.zeronsd.servedNetworks](#opt-services.zeronsd.servedNetworks).
 
+- [QuickTile](https://ssokolow.com/quicktile), a keyboard-driven window tiling add-on for your existing X11 window manager. Available with [services.quicktile](#opt-services.quicktile.enable).
+
 - [Collabora Online](https://www.collaboraonline.com/), a collaborative online office suite based on LibreOffice technology. Available as [services.collabora-online](options.html#opt-services.collabora-online.enable).
 
 - [wg-access-server](https://github.com/freifunkMUC/wg-access-server/), an all-in-one WireGuard VPN solution with a WebUI for connecting devices. Available as [services.wg-access-server](#opt-services.wg-access-server.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..c768ed7f5f65 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1577,6 +1577,7 @@
   ./services/x11/hardware/wacom.nix
   ./services/x11/imwheel.nix
   ./services/x11/picom.nix
+  ./services/x11/quicktile.nix
   ./services/x11/redshift.nix
   ./services/x11/touchegg.nix
   ./services/x11/unclutter-xfixes.nix
diff --git a/nixos/modules/services/x11/quicktile.nix b/nixos/modules/services/x11/quicktile.nix
new file mode 100644
index 000000000000..be507e0b4e69
--- /dev/null
+++ b/nixos/modules/services/x11/quicktile.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.quicktile;
+  format = pkgs.formats.ini { };
+  configFile = format.generate "quicktile.cfg" cfg.settings;
+in
+{
+  options.services.quicktile = {
+    enable = lib.mkEnableOption "QuickTile, a keyboard-driven window tiling add-on for your existing X11 window manager";
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+      };
+      default = { };
+      example = {
+        general.ModMask = "<Super><Alt>";
+        keys.KP_0 = "maximize";
+      };
+      description = ''
+        Settings for QuickTile that should be written to {file}`$XDG_CONFIG_HOME/quicktile.cfg`.
+
+        Recognized keys and their values can be found at <https://ssokolow.com/quicktile/config.html>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackage = [ pkgs.quicktile ];
+
+    systemd.user.services.quicktile = {
+      description = "QuickTile - window tiling add-on for X11 window managers";
+      after = [ "graphical-session-pre.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+
+      preStart = ''
+        install -Dm644 ${configFile} ''${XDG_CONFIG_HOME:-$HOME/.config}/quicktile.cfg
+      '';
+
+      script = ''
+        ${lib.getExe pkgs.quicktile} --daemonize &
+      '';
+
+      restartTriggers = [ configFile ];
+
+      serviceConfig = {
+        Type = "forking";
+        Restart = "on-failure";
+
+        # Hardening
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectHome = false;
+        ProtectSystem = "full"; # strict will block Xlib
+        ProcSubset = "pid";
+
+        PrivateTmp = true;
+        PrivateNetwork = true;
+        PrivateUsers = true;
+        PrivateDevices = true;
+
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+        RestrictAddressFamilies = [ "AF_UNIX" ];
+        RestrictSUIDSGID = true;
+
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        IPAddressDeny = "any";
+        KeyringMode = "private";
+        NoNewPrivileges = true;
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+}
