From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/seasonpackarr: init module
Date: Sun, 13 Apr 2025 15:47:03 +0000
Message-ID: <398394.patch.921a1bb95ade@nixpkgs.nixlore.dev>
In-Reply-To: <398394@nixpkgs.nixlore.dev>
References: <398394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398394/commits/921a1bb95ade7b2b2518988078cb2494cf1f20d6
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/seasonpackarr.nix | 165 ++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 nixos/modules/services/misc/seasonpackarr.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 238f42652849..3e1ba43dbafd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -889,6 +889,7 @@
   ./services/misc/rshim.nix
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
+  ./services/misc/seasonpackarr.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
   ./services/misc/servarr/radarr.nix
diff --git a/nixos/modules/services/misc/seasonpackarr.nix b/nixos/modules/services/misc/seasonpackarr.nix
new file mode 100644
index 000000000000..e70af56ddea0
--- /dev/null
+++ b/nixos/modules/services/misc/seasonpackarr.nix
@@ -0,0 +1,165 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.seasonpackarr;
+  settingsFormat = pkgs.formats.yaml { };
+  stateDir = "/var/lib/seasonpackarr";
+in
+{
+  meta.maintainers = with lib.maintainers; [ ambroisie ];
+
+  options.services.seasonpackarr = {
+    enable = lib.mkEnableOption "seasonpackarr service";
+
+    package = lib.mkPackageOption pkgs "seasonpackarr" { };
+
+    settings = lib.mkOption {
+      default = { };
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 42069;
+            example = 8000;
+            description = "Port the seasonpackarr daemon listens on.";
+          };
+        };
+      };
+
+      example = {
+        apiToken = {
+          _secret = "/run/credentials/seasonpackarr.service/apiToken";
+        };
+
+        clients = {
+          default = {
+            host = "127.0.0.1";
+            port = 8080;
+            username = "admin";
+            password = {
+              _secret = "/run/credentials/seasonpackarr.service/qbittorentPassword";
+            };
+            preImportPath = "/data/torrents/tv-hd";
+          };
+        };
+      };
+      description = ''
+        Configuration options for seasonpackarr.
+
+        The configuration is processed using [utils.genJqSecretsReplacementSnippet](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.
+
+        To avoid permission issues, secrets should be provided via systemd's credential mechanism:
+
+        ```nix
+        systemd.services.seasonpackarr.serviceConfig.LoadCredential = [
+          "apiToken:''${config.sops.secrets.apiToken.path}"
+          "qbittorentPassword:''${config.sops.secrets.qbittorentPassword.path}"
+        ];
+        ```
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "seasonpackarr";
+      description = "User account under which seasonpackarr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "seasonpackarr";
+      description = "Group under which seasonpackarr runs.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.seasonpackarr = {
+      description = "seasonpackarr";
+      wantedBy = [ "multi-user.target" ];
+
+      # YAML is a JSON super-set
+      preStart = utils.genJqSecretsReplacementSnippet cfg.settings "${stateDir}/config.yaml";
+
+      serviceConfig = {
+        Type = "simple";
+        # `--config` expects a directory which contains `config.yaml`...
+        ExecStart = "${lib.getExe cfg.package} start --config ${stateDir}";
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+
+        StateDirectory = "seasonpackarr";
+
+        # Only allow binding to the specified port.
+        SocketBindDeny = "any";
+        SocketBindAllow = cfg.settings.port;
+
+        # Security options:
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateNetwork = false;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@clock"
+          "~@aio"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@keyring"
+          "~@memlock"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@privileged"
+          "~@raw-io"
+          "~@reboot"
+          "~@setuid"
+          "~@swap"
+        ];
+        SystemCallErrorNumber = "EPERM";
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "seasonpackarr") {
+      seasonpackarr = {
+        isSystemUser = true;
+        description = "seasonpackarr user";
+        home = stateDir;
+        group = cfg.group;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "seasonpackarr") {
+      ${cfg.group} = { };
+    };
+  };
+}
