From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] nixos/spliit: init module
Date: Sun, 30 Mar 2025 14:08:20 +0000
Message-ID: <394621.patch.4903276bdf6c@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/4903276bdf6ca41594a4fdf8948b9e0a9dcfb987
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/spliit.md  |  65 ++++++
 nixos/modules/services/web-apps/spliit.nix | 243 +++++++++++++++++++++
 2 files changed, 308 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/spliit.md
 create mode 100644 nixos/modules/services/web-apps/spliit.nix

diff --git a/nixos/modules/services/web-apps/spliit.md b/nixos/modules/services/web-apps/spliit.md
new file mode 100644
index 000000000000..3eefa6db156f
--- /dev/null
+++ b/nixos/modules/services/web-apps/spliit.md
@@ -0,0 +1,65 @@
+# Spliit {#module-services-spliit}
+
+A webapp to share expenses with your friends and family.
+Free and Open Source Alternative to Splitwise.
+
+## Basic usage {#module-services-spliit-basic-usage}
+
+By default the module will run spliit on port `3000` and configure the required postgres database.
+
+```nix
+{ ... }:
+
+{
+  services.spliit = {
+    enable = true;
+  };
+}
+```
+
+It runs in the systemd service named `spliit`.
+
+## External database {#module-services-spliit-external-database}
+
+If you want to connect to an external database, set the connection options:
+
+```nix
+{ ... }:
+
+{
+  services.spliit = {
+    enable = true;
+    database = {
+      createLocally = false;
+      hostname = "localhost";
+      name = "postgres";
+      user = "postgres";
+      passwordFile = /run/secrets/spliit-postgres-password;
+    };
+  };
+}
+```
+
+## Extra config and secrets {#module-services-spliit-extra-config-and-secrets}
+
+To configure additional features of split as described [here](https://github.com/spliit-app/spliit?tab=readme-ov-file#opt-in-features)
+you can add the config:
+
+```nix
+{ ... }:
+
+{
+  services.spliit = {
+    enable = true;
+
+    settings = {
+      NEXT_PUBLIC_ENABLE_EXPENSE_DOCUMENTS = true;
+      S3_UPLOAD_BUCKET = "name-of-s3-bucket";
+      S3_UPLOAD_REGION = "us-east-1";
+    };
+
+    # A .env file with your secrets (S3_UPLOAD_KEY, etc)
+    secretFile = /run/secrets/spliit-secret-settings;
+  };
+}
+```
diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
new file mode 100644
index 000000000000..e9261d4bb61c
--- /dev/null
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -0,0 +1,243 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.spliit;
+in
+{
+  options.services.spliit = with lib; {
+    enable = mkEnableOption (mdDoc "Spliit bill-splitting web application");
+    package = mkPackageOption pkgs "spliit" { };
+
+    port = mkOption {
+      type = types.port;
+      default = 3000;
+      description = mdDoc "Port to listen on.";
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "spliit";
+      description = mdDoc "User account under which Spliit runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "spliit";
+      description = mdDoc "Group under which Spliit runs.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = mdDoc "Whether to open the firewall for the specified port.";
+    };
+
+    configureNginx = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Configure nginx as a reverse proxy for Spliit.";
+    };
+
+    host = mkOption {
+      type = lib.types.str;
+      description = "Domain on which nginx will serve Spliit";
+    };
+
+    secretFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        A secret file to be sourced for the environment variables settings.
+        Place `S3_UPLOAD_KEY`, `OPENAI_API_KEY` and other settings that should not end up in the Nix store here.
+      '';
+    };
+
+    settings = mkOption {
+      type =
+        with types;
+        (attrsOf (oneOf [
+          bool
+          int
+          str
+        ]));
+      default = { };
+      description = ''
+        Environment variables settings for spliit.
+        Secrets should use `secretFile` option instead.
+      '';
+      example = {
+        NEXT_PUBLIC_ENABLE_RECEIPT_EXTRACT = true;
+      };
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Create the PostgreSQL database and database user locally.
+        '';
+      };
+      hostname = mkOption {
+        type = types.str;
+        default = "/run/postgresql";
+        description = "Database hostname.";
+      };
+      port = mkOption {
+        type = types.port;
+        default = 5432;
+        description = "Database port.";
+      };
+      name = mkOption {
+        type = types.str;
+        default = "spliit";
+        description = "Database name.";
+      };
+      user = mkOption {
+        type = types.str;
+        default = "spliit";
+        description = "Database user.";
+      };
+      passwordFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/keys/spliit-dbpassword";
+        description = ''
+          A file containing the password corresponding to
+          [](#opt-services.spliit.database.user).
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.spliit = {
+      description = "Spliit bill-splitting web application";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.service";
+      requires = lib.mkIf cfg.database.createLocally [ "postgresql.service" ];
+
+      environment = lib.mkMerge [
+        (lib.mkIf cfg.database.createLocally {
+          POSTGRES_PRISMA_URL = "postgresql://${cfg.database.user}@${cfg.database.name}/${cfg.database.name}?host=/var/run/postgresql/";
+          POSTGRES_URL_NON_POOLING = "postgresql://${cfg.database.user}@${cfg.database.name}/${cfg.database.name}?host=/var/run/postgresql/";
+        })
+        {
+          PORT = toString cfg.port;
+        }
+        cfg.settings
+      ];
+
+      preStart = lib.mkIf (cfg.database.passwordFile != null) ''
+        DATABASE_PASSWORD="$(cat ${cfg.database.passwordFile})"
+
+        POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.name}?host=${cfg.database.hostname}:${toString cfg.database.port}";
+
+        echo -n "POSTGRES_PRISMA_URL=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
+        echo -n "POSTGRES_URL_NON_POOLING=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
+      '';
+
+      serviceConfig = {
+        EnvironmentFile = lib.mkIf (cfg.database.passwordFile != null) "/run/spliit/.env";
+        Type = "simple";
+
+        StateDirectory = "spliit";
+        ExecStart = lib.getExe cfg.package;
+        Restart = "always";
+        User = cfg.user;
+        Group = cfg.group;
+        LoadCredential = lib.mkIf (cfg.secretFile != null) "env-secrets:${cfg.secretFile}";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # required for Node.js JIT
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          # Required for connecting to database sockets,
+          # and listening to unix socket at `cfg.settings.path`
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@pkey"
+        ];
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+        UMask = "0077";
+      };
+    };
+
+    assertions = [
+      {
+        assertion =
+          cfg.database.createLocally -> cfg.database.user == cfg.user && cfg.database.name == cfg.user;
+        message = "<option>services.spliit.database.user</option> and <option>services.spliit.database.name</option> must be
+        the same as <option>services.spliit.user</option> if <option>services.spliit.database.createLocally</option> is set to true";
+      }
+      {
+        assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
+        message = "a password cannot be specified if <option>services.spliit.database.createLocally</option> is set to true";
+      }
+    ];
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.nginx = lib.mkIf cfg.configureNginx {
+      enable = true;
+      virtualHosts = {
+        ${cfg.host} = {
+          locations = {
+            "/" = {
+              proxyPass = "http://localhost:${toString cfg.port}";
+            };
+          };
+        };
+      };
+    };
+
+    users.groups = {
+      ${cfg.group} = { };
+    };
+
+    users.users = {
+      ${cfg.user} = {
+        group = cfg.group;
+        isSystemUser = true;
+        description = "Spliit daemon user";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+}
