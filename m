From: "Soispha" <soispha@vhack.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xdg-desktop-portal-termfilechooser: init module
Date: Fri, 29 Dec 2023 12:47:22 +0000
Message-ID: <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
In-Reply-To: <277531@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531/commits/727bfcd1e1ffba0f4f58c9eea91087703025670a
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nani8ot <git@wiedemer.xyz>
---
 .../config/xdg/portals/termfilechooser.nix    | 97 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/config/xdg/portals/termfilechooser.nix

diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix
new file mode 100644
index 000000000000..468767277d6f
--- /dev/null
+++ b/nixos/modules/config/xdg/portals/termfilechooser.nix
@@ -0,0 +1,97 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.xdg.portal.termfilechooser;
+  settingsFormat = pkgs.formats.ini { };
+  configFile = settingsFormat.generate "xdg-desktop-portal-termfilechooser.ini" cfg.settings;
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.soispha ];
+  };
+
+  options.xdg.portal.termfilechooser = {
+    enable = (lib.mkEnableOption "") // {
+      description = ''
+        Whether to enable the Termfilechooser desktop portal.
+
+        ::: {.warning}
+        Beware that this option only generates the systemd service and the config file.
+        It does not enable the module for your wm/de of choice, as this is not possible.
+        Refer to the code below, to enable this portal, replacing `my-wm` with
+        your wm/de name.
+        :::
+
+        ```nix
+        xdg.portal.config = {
+          my-wm = {
+            "org.freedesktop.impl.portal.FileChooser" = ["xdg-desktop-portal-termfilechooser"];
+          };
+        };
+        ```
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "xdg-desktop-portal-termfilechooser" {
+      extraDescription = ''
+        If you would like to use a fork of the portal, add it here.
+      '';
+    };
+
+    logLevel = lib.mkOption {
+      description = ''
+        Which log level to use
+      '';
+      type = lib.types.enum [
+        "QUIET"
+        "ERROR"
+        "WARN"
+        "INFO"
+        "DEBUG"
+        "TRACE"
+      ];
+      default = "ERROR";
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Configuration for `xdg-desktop-portal-termfilechooser`.
+
+        See `xdg-desktop-portal-termfilechooser(5)` for supported values.
+      '';
+      type = lib.types.submodule { freeformType = settingsFormat.type; };
+      default = { };
+      # Example taken from the manpage
+      example = lib.literalExpression ''
+        {
+          filechooser = {
+            # Beware that the script will be executed from a systemd service, thus, none
+            # of your enviroment variables will be set including PATH
+            cmd = ./your/command/ranger-wrapper.sh;
+            default_dir = "/tmp";
+          };
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    xdg.portal = {
+      enable = true;
+      extraPortals = [ cfg.package ];
+    };
+
+    environment.etc."xdg/xdg-desktop-portal-termfilechooser/config".source = configFile;
+
+    systemd.user.services.xdg-desktop-portal-termfilechooser = {
+      serviceConfig.ExecStart = [
+        ""
+        "${cfg.package}/libexec/xdg-desktop-portal-termfilechooser --loglevel=${cfg.logLevel}"
+      ];
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad7f075788be..8afee655fe1e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -43,6 +43,7 @@
   ./config/xdg/mime.nix
   ./config/xdg/portal.nix
   ./config/xdg/portals/lxqt.nix
+  ./config/xdg/portals/termfilechooser.nix
   ./config/xdg/portals/wlr.nix
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
