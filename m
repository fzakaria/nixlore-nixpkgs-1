From: "Steffen Beyer" <steffen@beyer.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pushlog: init module
Date: Sat, 31 May 2025 14:22:16 +0000
Message-ID: <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
In-Reply-To: <412677@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677/commits/70503b142bd8277341c6908566375d167dc3c34a
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lightweight Python daemon that filters and forwards journald log messages
to Pushover

(incorporating changes suggested by @pluiedev)
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/logging/pushlog.md  |  65 ++++++++
 nixos/modules/services/logging/pushlog.nix | 175 +++++++++++++++++++++
 3 files changed, 241 insertions(+)
 create mode 100644 nixos/modules/services/logging/pushlog.md
 create mode 100644 nixos/modules/services/logging/pushlog.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0ec81e5bcb7b..f865c6aec087 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -714,6 +714,7 @@
   ./services/logging/logrotate.nix
   ./services/logging/logstash.nix
   ./services/logging/promtail.nix
+  ./services/logging/pushlog.nix
   ./services/logging/rsyslogd.nix
   ./services/logging/syslog-ng.nix
   ./services/logging/syslogd.nix
diff --git a/nixos/modules/services/logging/pushlog.md b/nixos/modules/services/logging/pushlog.md
new file mode 100644
index 000000000000..157bb933a710
--- /dev/null
+++ b/nixos/modules/services/logging/pushlog.md
@@ -0,0 +1,65 @@
+# Pushlog {#module-services-pushlog}
+
+A lightweight Python daemon that filters and forwards journald log messages
+to [Pushover](https://pushover.net/).
+
+## Features
+
+- Filter messages by systemd unit name with regex patterns
+- Filter messages by priority levels
+- Include/exclude messages based on content patterns
+- Deduplication with fuzzy matching to avoid notification spam
+- Configurable notification batching with timeout window
+- Map journald priorities to Pushover priorities
+
+## Configuration
+
+```nix
+services.pushlog = {
+  enable = true;
+  # Load Pushover credentials from an environment file
+  # Contains PUSHLOG_PUSHOVER_TOKEN and PUSHLOG_PUSHOVER_USER_KEY
+  environmentFile = "/path/to/pushlog.env";
+
+  settings = {
+    # Optional Pushover title for all notifications
+    title = "System Logs";
+
+    # Optional journald to Pushover priority mapping
+    priority-map = {
+      "0" = 2;  # emerg -> emergency (2)
+      "1" = 1;  # alert -> high (1)
+      "2" = 1;  # crit -> high (1)
+    };
+
+    # Units to monitor (first match wins, exclude wins over include)
+    # Match, include and exclude are regular expressions.
+    # Priorities: emerg (0), alert (1), crit (2), err (3),
+    #             warning (4), notice (5), info (6), debug (7)
+    units = [
+      {
+        match = "node-red";
+        priorities = [ 0 1 2 3 4 5 6 ];
+        include = [];
+        exclude = [ "[{}]" ];
+      }
+      {
+        match = ".*";
+        priorities = [ 0 1 2 3 4 5 6 ];
+        include = [ "error" "warning" "critical" ];
+        exclude = [];
+      }
+    ];
+  };
+};
+```
+
+If using agenix for secrets, you can use:
+
+```nix
+services.pushlog = {
+  enable = true;
+  environmentFile = config.age.secrets."pushlog.env".path;
+  # ... rest of configuration
+};
+```
diff --git a/nixos/modules/services/logging/pushlog.nix b/nixos/modules/services/logging/pushlog.nix
new file mode 100644
index 000000000000..0ed14b90bcae
--- /dev/null
+++ b/nixos/modules/services/logging/pushlog.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    literalExpression
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optionalAttrs
+    types
+    ;
+  cfg = config.services.pushlog;
+  settingsFormat = pkgs.formats.yaml { };
+  unitType = types.submodule {
+    options = {
+      match = mkOption {
+        type = types.str;
+        default = ".*";
+        description = "Regex pattern to match against the systemd unit name";
+      };
+      priorities = mkOption {
+        type = types.listOf types.int;
+        default = lib.lists.range 0 6; # exclude debug
+        description = "List of journald priorities to include (0-7)";
+      };
+      include = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "List of regex patterns to match in message content (empty matches all)";
+      };
+      exclude = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "List of regex patterns to exclude from matches";
+      };
+    };
+  };
+in
+{
+  options.services.pushlog = {
+    enable = mkEnableOption "pushlog service to forward journald logs to Pushover";
+
+    package = mkPackageOption pkgs "pushlog" { };
+
+    environmentFile = mkOption {
+      type = with types; nullOr str;
+      description = lib.mdDoc ''
+        File containing the Pushover API credentials, in the
+        format of an EnvironmentFile as described in systemd.exec(5)
+
+        PUSHLOG_PUSHOVER_TOKEN, PUSHLOG_PUSHOVER_USER_KEY
+      '';
+      default = null;
+    };
+
+    settings = mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          collect-timeout = mkOption {
+            type = types.int;
+            description = "Wait n seconds before sendings logs to bundle multiple messages";
+            default = 5;
+          };
+          deduplication-window = mkOption {
+            type = types.int;
+            description = "Remember messages for n minutes and avoid sending duplicates";
+            default = 30;
+          };
+          fuzzy-threshold = mkOption {
+            type = types.int;
+            description = "Use fuzzy matching with the given threshold (similarity in percent) to detect duplicates, set to 100 to disable";
+            default = 95;
+          };
+          title = mkOption {
+            type = with types; nullOr str;
+            description = "Optional title to use for all Pushover notifications";
+            default = null;
+          };
+          priority-map = mkOption {
+            type = with types; attrsOf (ints.between (-2) 2);
+            description = "Optional mapping from journald priorities (0-7) to Pushover priorities (-2, -1, 0, 1, 2), unmapped priorities will be mapped to 0";
+            default = { };
+            example = literalExpression ''
+              {
+                "0" = 2;  # emerg -> emergency (2)
+                "1" = 1;  # alert -> high (1)
+                "2" = 1;  # crit -> high (1)
+                "3" = 0;  # err -> normal (0)
+                "4" = -1; # warning -> low (-1)
+                "5" = -2; # notice -> lowest (-2)
+                "6" = -2; # info -> lowest (-2)
+                "7" = -2; # debug -> lowest (-2)
+              }
+            '';
+          };
+          units = mkOption {
+            type = types.listOf unitType;
+            description = "List of units to care about";
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (
+    let
+      format = pkgs.formats.yaml { };
+      configFile = format.generate "pushlog.yaml" cfg.settings;
+    in
+    {
+      systemd.services.pushlog = {
+        description = "Pushlog journal forwarder";
+        requires = [
+          "network-online.target"
+          "systemd-journald.service"
+        ];
+        after = [
+          "network-online.target"
+          "systemd-journald.service"
+        ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig =
+          {
+            ExecStart = "${getExe cfg.package} --config ${configFile}";
+            Type = "simple";
+            Restart = "always";
+            RestartSec = "5s";
+
+            # Hardening
+            CapabilityBoundingSet = "";
+            DynamicUser = true;
+            Group = "systemd-journal";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = true;
+            PrivateDevices = true;
+            PrivateTmp = true;
+            PrivateUsers = true;
+            ProtectControlGroups = true;
+            ProtectHome = true;
+            ProtectHostname = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectProc = "noaccess";
+            ProtectSystem = "strict";
+            RestrictAddressFamilies = [
+              "AF_INET"
+              "AF_INET6"
+            ];
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            SystemCallFilter = "~@aio @chown @clock @cpu-emulation @debug @keyring @ipc @module @mount @obsolete @raw-io @reboot @setuid @swap @privileged @resources";
+            UMask = "0077";
+          }
+          // optionalAttrs (cfg.environmentFile != null) {
+            EnvironmentFile = cfg.environmentFile;
+          };
+      };
+    }
+  );
+
+  meta = {
+    maintainers = with lib.maintainers; [ serpent213 ];
+    doc = ./pushlog.md;
+  };
+}
