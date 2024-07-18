From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add temp-throttle module
Date: Thu, 18 Jul 2024 15:57:52 +0000
Message-ID: <328210.patch.58f2041bf6fd@nixpkgs.nixlore.dev>
In-Reply-To: <328210@nixpkgs.nixlore.dev>
References: <328210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328210/commits/58f2041bf6fd127730facc83061c8aa5e042b471
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 66 ++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 nixos/modules/hardware/temp-throttle.nix

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
new file mode 100644
index 000000000000..b0c4c3d8c5a7
--- /dev/null
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -0,0 +1,66 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.temp-throttle;
+  configFile = pkgs.writeText "temp-throttle.conf" (''
+    MAX_TEMP=${toString cfg.max_temp}
+    INTERVAL=${toString cfg.interval}
+  '' + lib.optionalString (cfg.temp_file != null) ''
+    TEMP_FILE=${cfg.temp_file}
+  '' + lib.optionalString (cfg.core != null) ''
+    CORE=${toString cfg.core}
+  '' + lib.optionalString (cfg.log_file != null) ''
+    LOG_FILE=${cfg.log_file}
+  '');
+in {
+  meta.maintainers = [ lib.maintainers.Sepero ];
+
+  options.services.temp-throttle = let
+    mkOption = lib.mkOption;
+    nullOr = lib.types.nullOr;
+    str = lib.types.str;
+#    int = lib.types.int;
+    uint = lib.types.ints.unsigned;
+  in {
+    enable = lib.mkEnableOption "Whether to enable temp-throttle service";
+    package = lib.mkPackageOption pkgs "temp-throttle" { };
+    max_temp = mkOption {
+      type = uint;
+      default = 80;
+      description = "Maximum desired temperature in Celcius";
+    };
+    interval = mkOption {
+      type = uint;
+      default = 3;
+      description = "Seconds between checking temperature. Default 3";
+    };
+    temp_file = mkOption {
+      type = nullOr str;
+      default = null;
+      description =
+        "Force read CPU temperature from given file. Default auto detection";
+      example = "/sys/class/hwmon/hwmon1/device/temp1_input";
+    };
+    core = mkOption {
+      type = uint;
+#      type = nullOr int;
+      default = 0;
+      description =
+        "Force read frequency from given CPU Core. May be needed for big.little endian. Default 0";
+    };
+    log_file = mkOption {
+      type = nullOr str;
+      default = null;
+      description = "Log output to given file. Default stdout";
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.temp-throttle = {
+      description =
+        "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
+      wantedBy = [ "basic.target" ];
+      serviceConfig.ExecStart =
+        "${cfg.package}/bin/temp-throttle -c ${configFile}";
+    };
+  };
+}
