From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/reactive-resume: Add options
Date: Mon, 30 Jun 2025 09:28:49 +0000
Message-ID: <421196.patch.48de80a726c7@nixpkgs.nixlore.dev>
In-Reply-To: <421196@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196/commits/48de80a726c7d0356ebc5ec18b10145bd4b742e1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/reactive-resume.nix     | 185 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/reactive-resume.nix               |  31 +++
 4 files changed, 218 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/reactive-resume.nix
 create mode 100644 nixos/tests/reactive-resume.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 38881059011b..68314dde224f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1669,6 +1669,7 @@
   ./services/web-apps/pretix.nix
   ./services/web-apps/privatebin.nix
   ./services/web-apps/prosody-filer.nix
+  ./services/web-apps/reactive-resume.nix
   ./services/web-apps/readeck.nix
   ./services/web-apps/reposilite.nix
   ./services/web-apps/rimgo.nix
diff --git a/nixos/modules/services/web-apps/reactive-resume.nix b/nixos/modules/services/web-apps/reactive-resume.nix
new file mode 100644
index 000000000000..313b24abdeca
--- /dev/null
+++ b/nixos/modules/services/web-apps/reactive-resume.nix
@@ -0,0 +1,185 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  ...
+}:
+{
+  options.services.reactive-resume = {
+    enable = lib.mkEnableOption "Reactive Resume";
+
+    package = lib.mkPackageOption pkgs "reactive-resume" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "TCP port number where the service will be available.";
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open {option}`services.reactive-resume.port` in the firewall.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "reactive-resume";
+      description = "User under which the service should run. Also used for the DB username and database name.";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "reactive-resume";
+      description = "User under which the service should run.";
+    };
+
+    storageBucket = lib.mkOption {
+      type = lib.types.str;
+      default = "reactive-resume";
+      description = "Bucket name";
+    };
+
+    chromeUrl = lib.mkOption {
+      type = lib.types.str;
+      description = "Chrome WebSocket URL";
+    };
+
+    secretsFile = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        File containing secrets necessary to run this service. This requires at a minimum:
+
+        ```
+        # Authentication
+        ACCESS_TOKEN_SECRET='my access token secret'
+        REFRESH_TOKEN_SECRET='my refresh token secret'
+
+        # Chrome
+        CHROME_TOKEN='my Chrome token'
+
+        # Storage
+        STORAGE_ACCESS_KEY='my storage access key'
+        STORAGE_SECRET_KEY='my storage secret key'
+        ```
+      '';
+      example = "/run/secrets/reactive-resume";
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Additional configuration values;
+        see [upstream example](https://github.com/AmruthPillai/Reactive-Resume/blob/master/.env.example).
+      '';
+      example = lib.literalExpression ''
+        {
+          MAIL_FROM = "noreply@localhost";
+        }
+      '';
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.reactive-resume;
+      databaseName = cfg.user;
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [ cfg.package ];
+
+      networking.firewall = lib.mkIf cfg.openFirewall {
+        allowedTCPPorts = [ cfg.port ];
+      };
+
+      services = {
+        postgresql = {
+          enable = true;
+          ensureUsers = [
+            {
+              name = databaseName;
+              ensureDBOwnership = true;
+            }
+          ];
+          ensureDatabases = [ databaseName ];
+        };
+      };
+
+      systemd.services.reactive-resume = {
+        description = "Reactive Resume server";
+        enable = true;
+        environment =
+          let
+            minioCfg = config.services.minio;
+            minioListenAddressHostAndPort = lib.strings.splitString ":" minioCfg.listenAddress;
+          in
+          assert (lib.lists.length minioListenAddressHostAndPort) == 2;
+          let
+            storageHost =
+              let
+                address = builtins.elemAt minioListenAddressHostAndPort 0;
+              in
+              if address == "" then "127.0.0.1" else address;
+            storagePort = builtins.elemAt minioListenAddressHostAndPort 1;
+          in
+          {
+            # Environment
+            NODE_ENV = "production";
+
+            # Ports
+            PORT = toString cfg.port;
+
+            # URLs
+            PUBLIC_URL = "http://127.0.0.1:${builtins.toString cfg.port}";
+            STORAGE_URL = "http://${storageHost}:${storagePort}/${cfg.storageBucket}";
+
+            # Database
+            DATABASE_URL = "postgresql://${cfg.user}@localhost:5432/${databaseName}?schema=public";
+
+            # Chrome Browser (for printing)
+            CHROME_URL = cfg.chromeUrl;
+
+            # Storage
+            STORAGE_ENDPOINT = storageHost;
+            STORAGE_PORT = storagePort;
+            STORAGE_BUCKET = cfg.storageBucket;
+          }
+          // cfg.extraConfig;
+        serviceConfig = {
+          ExecStart = "${lib.getExe pkgs.nodejs} ${cfg.package}/apps/server/main";
+          EnvironmentFile = cfg.secretsFile;
+          User = cfg.user;
+          Group = cfg.group;
+          Restart = "always";
+          # Hardening options
+          AmbientCapabilities = [ ];
+          CapabilityBoundingSet = [ ];
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateTmp = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          RestartSec = 5;
+          RestrictNamespaces = true;
+          RestrictSUIDSGID = true;
+          UMask = "0007";
+          WorkingDirectory = cfg.package;
+        };
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+      };
+      users = {
+        groups.${cfg.group} = { };
+        users.${cfg.user} = {
+          isSystemUser = true;
+          inherit (cfg) group;
+        };
+      };
+    };
+
+  meta.maintainers = with lib.maintainers; [ l0b0 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e1447d74579e..06d4f90b256b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1270,6 +1270,7 @@ in
   ragnarwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ragnarwm.nix;
   rasdaemon = runTest ./rasdaemon.nix;
   rathole = runTest ./rathole.nix;
+  reactive-resume = runTest ./reactive-resume.nix;
   readarr = runTest ./readarr.nix;
   realm = runTest ./realm.nix;
   readeck = runTest ./readeck.nix;
diff --git a/nixos/tests/reactive-resume.nix b/nixos/tests/reactive-resume.nix
new file mode 100644
index 000000000000..5e9af04db235
--- /dev/null
+++ b/nixos/tests/reactive-resume.nix
@@ -0,0 +1,31 @@
+{ lib, pkgs, ... }:
+let
+  nodeName = "machine";
+in
+{
+  name = "reactive-resume";
+
+  nodes.${nodeName}.services.reactive-resume = {
+    chromeUrl = "ws://127.0.0.1:8080";
+    enable = true;
+    secretsFile = pkgs.writeText "reactive-resume-secrets" ''
+      # Authentication
+      ACCESS_TOKEN_SECRET='my access token secret'
+      REFRESH_TOKEN_SECRET='my refresh token secret'
+
+      # Chrome
+      CHROME_TOKEN='my Chrome token'
+
+      # Storage
+      STORAGE_ACCESS_KEY='my storage access key'
+      STORAGE_SECRET_KEY='my storage secret key'
+    '';
+  };
+
+  testScript = ''
+    start_all()
+    ${nodeName}.wait_for_unit("reactive-resume")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ l0b0 ];
+}
