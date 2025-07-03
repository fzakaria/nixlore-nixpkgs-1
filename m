From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/backrest: init module
Date: Thu, 03 Jul 2025 13:30:55 +0000
Message-ID: <422093.patch.69f5afc9d1b2@nixpkgs.nixlore.dev>
In-Reply-To: <422093@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093/commits/69f5afc9d1b28291ad80dfb3f88d9f97b7375c38
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/backrest.nix | 178 +++++++++++++++++++++
 1 file changed, 178 insertions(+)
 create mode 100644 nixos/modules/services/backup/backrest.nix

diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
new file mode 100644
index 000000000000..852abcf68dbe
--- /dev/null
+++ b/nixos/modules/services/backup/backrest.nix
@@ -0,0 +1,178 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.backrest;
+in
+{
+  options.services.backrest = with lib; {
+    enable = mkEnableOption "Backrest Web UI";
+    package = mkPackageOption pkgs "backrest" { };
+    openFirewall = mkEnableOption "opening the ports in the firewall";
+    user = mkOption {
+      type = types.str;
+      description = "The user to run Backrest as";
+      default = "backrest";
+    };
+    group = mkOption {
+      type = types.str;
+      description = "The group to run Backrest as";
+      default = "backrest";
+    };
+    listen = mkOption {
+      type = types.submodule {
+        options = {
+          host = mkOption {
+            type = types.str;
+            description = "The host to listen to";
+            default = "127.0.0.1";
+          };
+          port = mkOption {
+            type = types.port;
+            description = "The port to listen to";
+            default = 9898;
+          };
+        };
+      };
+      description = "Listen options";
+      default = { };
+    };
+    resticBinary = mkPackageOption pkgs "restic" { };
+    rootDirectory = mkOption {
+      type = types.str;
+      description = "The main Backrest root directory";
+      default = "/var/lib/backrest";
+    };
+    configPath = mkOption {
+      type = types.oneOf [
+        types.str
+        types.path
+      ];
+      description = "The path of the Backrest config file";
+      default = "${cfg.rootDirectory}/config.json";
+    };
+    dataDirectory = mkOption {
+      type = types.str;
+      description = "The path of the Backrest data directory. This is not to be confused with the target repository location.";
+      default = "${cfg.rootDirectory}/data";
+    };
+    cacheDirectory = mkOption {
+      type = types.str;
+      description = "The path of the Backrest cache directory";
+      default = "${cfg.rootDirectory}/cache";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      cfg.resticBinary
+    ];
+
+    users.users.${cfg.user} = {
+      description = lib.mkDefault "Backrest service user";
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = { };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      cfg.listen.port
+    ];
+
+    systemd.tmpfiles.settings = {
+      "10-backrest" = {
+        "${cfg.rootDirectory}" = {
+          d = {
+            user = cfg.user;
+            group = cfg.group;
+            mode = "0750";
+            age = "-";
+          };
+        };
+        "${cfg.cacheDirectory}" = {
+          d = {
+            user = cfg.user;
+            group = cfg.group;
+            mode = "0750";
+            age = "-";
+          };
+        };
+        "${cfg.dataDirectory}" = {
+          d = {
+            user = cfg.user;
+            group = cfg.group;
+            mode = "0750";
+            age = "-";
+          };
+        };
+      };
+    };
+
+    systemd.services.backrest = {
+      description = "Web-accessible backup solution built on top of restic.";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      path = [ pkgs.bash ]; # Needed for the hooks to work
+      environment = {
+        BACKREST_PORT = "${cfg.listen.host}:${toString cfg.listen.port}";
+        BACKREST_CONFIG = cfg.configPath;
+        BACKREST_DATA = cfg.dataDirectory;
+        BACKREST_RESTIC_COMMAND = lib.getExe' cfg.resticBinary "restic";
+        XDG_CACHE_HOME = cfg.cacheDirectory;
+      };
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        Type = "simple";
+        RestartSec = 60;
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        UMask = "0077";
+        SystemCallFilter = [
+          " " # This is needed to clear the SystemCallFilter existing definitions
+          "~@reboot"
+          "~@swap"
+          "~@obsolete"
+          "~@mount"
+          "~@module"
+          "~@debug"
+          "~@cpu-emulation"
+          "~@clock"
+          "~@raw-io"
+          "~@privileged"
+          "~@resources"
+        ];
+        AmbientCapabilities = [
+          "CAP_DAC_READ_SEARCH"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_DAC_READ_SEARCH"
+        ];
+        RestrictAddressFamilies = [
+          " " # This is needed to clear the RestrictAddressFamilies existing definitions
+          "none" # Remove all addresses families
+          "AF_INET"
+          "AF_INET6"
+        ];
+        DevicePolicy = "closed";
+        ProtectKernelLogs = true;
+        SystemCallArchitectures = "native";
+        RestrictSUIDSGID = true;
+        ExecStart = [
+          "${lib.getExe' cfg.package "backrest"}"
+        ];
+      };
+    };
+  };
+  meta = {
+    maintainers = with lib.maintainers; [
+      m0ustach3
+    ];
+  };
+}
