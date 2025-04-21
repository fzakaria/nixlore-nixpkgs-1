From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Nixos/modules: add `gammastep` module
Date: Mon, 21 Apr 2025 10:55:12 +0000
Message-ID: <400511.patch.9a31e9e419f5@nixpkgs.nixlore.dev>
In-Reply-To: <400511@nixpkgs.nixlore.dev>
References: <400511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400511/commits/9a31e9e419f59dc79d467d9836f98e4b0d344972
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/gammastep.nix | 150 +++++++++++++++++++
 1 file changed, 150 insertions(+)
 create mode 100644 nixos/modules/services/wayland/gammastep.nix

diff --git a/nixos/modules/services/wayland/gammastep.nix b/nixos/modules/services/wayland/gammastep.nix
new file mode 100644
index 000000000000..6cdcaada2a3c
--- /dev/null
+++ b/nixos/modules/services/wayland/gammastep.nix
@@ -0,0 +1,150 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.gammastep;
+  lcfg = config.location;
+
+in
+{
+
+  imports = [
+    (mkChangedOptionModule [ "services" "gammastep" "latitude" ] [ "location" "latitude" ] (
+      config:
+      let
+        value = getAttrFromPath [ "services" "gammastep" "latitude" ] config;
+      in
+      if value == null then
+        throw "services.gammastep.latitude is set to null, you can remove this"
+      else
+        builtins.fromJSON value
+    ))
+    (mkChangedOptionModule [ "services" "gammastep" "longitude" ] [ "location" "longitude" ] (
+      config:
+      let
+        value = getAttrFromPath [ "services" "gammastep" "longitude" ] config;
+      in
+      if value == null then
+        throw "services.gammastep.longitude is set to null, you can remove this"
+      else
+        builtins.fromJSON value
+    ))
+    (mkRenamedOptionModule [ "services" "gammastep" "provider" ] [ "location" "provider" ])
+  ];
+
+  options.services.gammastep = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable Gammastep to change your screen's colour temperature depending on
+        the time of day.
+      '';
+    };
+
+    temperature = {
+      day = mkOption {
+        type = types.int;
+        default = 5500;
+        description = ''
+          Colour temperature to use during the day, between
+          `1000` and `25000` K.
+        '';
+      };
+      night = mkOption {
+        type = types.int;
+        default = 3700;
+        description = ''
+          Colour temperature to use at night, between
+          `1000` and `25000` K.
+        '';
+      };
+    };
+
+    brightness = {
+      day = mkOption {
+        type = types.str;
+        default = "1";
+        description = ''
+          Screen brightness to apply during the day,
+          between `0.1` and `1.0`.
+        '';
+      };
+      night = mkOption {
+        type = types.str;
+        default = "1";
+        description = ''
+          Screen brightness to apply during the night,
+          between `0.1` and `1.0`.
+        '';
+      };
+    };
+
+    package = mkPackageOption pkgs "gammastep" { };
+
+    executable = mkOption {
+      type = types.str;
+      default = "/bin/gammastep";
+      example = "/bin/gammastep-indicator";
+      description = ''
+        Gammastep executable to use within the package.
+      '';
+    };
+
+    extraOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "-v"
+        "-m randr"
+      ];
+      description = ''
+        Additional command-line arguments to pass to
+        {command}`gammastep`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # needed so that .desktop files are installed, which geoclue cares about
+    environment.systemPackages = [ cfg.package ];
+
+    services.geoclue2.appConfig.gammastep = {
+      isAllowed = true;
+      isSystem = true;
+    };
+
+    systemd.user.services.gammastep =
+      let
+        providerString =
+          if lcfg.provider == "manual" then
+            "${toString lcfg.latitude}:${toString lcfg.longitude}"
+          else
+            lcfg.provider;
+      in
+      {
+        description = "Gammastep colour temperature adjuster";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        serviceConfig = {
+          ExecStart = ''
+            ${cfg.package}${cfg.executable} \
+              -l ${providerString} \
+              -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
+              -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
+              ${lib.strings.concatStringsSep " " cfg.extraOptions}
+          '';
+          RestartSec = 3;
+          Restart = "always";
+        };
+      };
+  };
+
+}
