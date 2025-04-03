From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/codeberg-pages: init
Date: Thu, 03 Apr 2025 11:06:21 +0000
Message-ID: <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
In-Reply-To: <395725@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725/commits/1d108073d9d02909cdf8784b00d574fb44b938af
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/codeberg-pages.nix      | 172 ++++++++++++++++++
 2 files changed, 173 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/codeberg-pages.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 616e9e6b3394..7367d3691372 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1506,6 +1506,7 @@
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/castopod.nix
   ./services/web-apps/coder.nix
+  ./services/web-apps/codeberg-pages.nix
   ./services/web-apps/changedetection-io.nix
   ./services/web-apps/chatgpt-retrieval-plugin.nix
   ./services/web-apps/cloudlog.nix
diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
new file mode 100644
index 000000000000..03576f26e723
--- /dev/null
+++ b/nixos/modules/services/web-apps/codeberg-pages.nix
@@ -0,0 +1,172 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    ;
+  inherit (lib) types;
+
+  cfg = config.services.codeberg-pages;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    NotAShelf
+  ];
+
+  options = {
+    services.codeberg-pages = {
+      enable = mkEnableOption "Codeberg pages server";
+      package = mkPackageOption pkgs "codeberg-pages" { };
+
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/codeberg-pages";
+        example = "/opt/codeberg-pages";
+        description = "Directory in which state will be stored.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "codeberg-pages";
+        description = "User account under which Codeberg Pages will run.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "codeberg-pages";
+        description = "Group under under which Codeberg Pages will run.";
+      };
+
+      settings = mkOption {
+        # XXX: Codeberg pages does not appear to have any other types than ints,strings or booleans
+        # in its configuration format. Though it *also* expects booleans as "bool" so we should only
+        # accept strings and ints (for ports, etc.) If the configuration gets more complex in the
+        # future, then additional types must be provided here.
+        type =
+          with types;
+          submodule {
+            freeformType = attrsOf (oneOf [
+              str
+              int
+            ]);
+          };
+        default = { };
+        example = {
+          ACME_ACCEPT_TERMS = "true";
+          ENABLE_HTTP_SERVER = "true";
+
+          HOST = "[::]";
+          PORT = "443";
+
+          GITEA_ROOT = "https://git.exampledomain.tld";
+        };
+
+        description = ''
+          Configuration values to be passed to the codeberg pages server as environment
+          variables.
+
+          [pages-server documentation]: https://codeberg.org/Codeberg/pages-server#environment-variables
+          See [pages-server documentation] for available options. For sensitive values,
+          prefer using {option}`services.codberg-pages.environmentFile`.
+        '';
+      };
+
+      environmentFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/secret/pages-server.env";
+        description = ''
+          An environment file as defined in {manpage}`systemd.exec(5)`.
+          Sensitive information, such as {env}`GITEA_API_TOKEN`, may be passed
+          to the service without adding them to the world-readable Nix store.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd = {
+      tmpfiles.settings = {
+        "10-codeberge-pages" = {
+          ${cfg.stateDir} = {
+            d = {
+              inherit (cfg) group user;
+              mode = "0750";
+            };
+          };
+        };
+      };
+
+      services.codeberg-pages = {
+        description = "Codeberg Pages Server";
+        documentation = [ "https://codeberg.org/Codeberg/pages-server" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = cfg.settings;
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          WorkingDirectory = cfg.stateDir;
+          ReadWritePaths = [ cfg.stateDir ];
+          ExecStart = "${lib.getExe cfg.package}";
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          Restart = "on-failure";
+          # Security section directly mimics the one of Forgejo module
+          # Capabilities
+          CapabilityBoundingSet = "";
+          # Security
+          NoNewPrivileges = true;
+          # Sandboxing
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          PrivateMounts = true;
+          # System Call Filtering
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid"
+            "setrlimit"
+          ];
+        };
+      };
+    };
+
+    # Create user and group if user uses the default user and group.
+    users.users = mkIf (cfg.user == "codeberg-pages") {
+      codeberg-pages = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "codeberg-pages") {
+      codeberg-pages = { };
+    };
+  };
+}
