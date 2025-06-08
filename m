From: "e0" <ebistry@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 16:14:15 +0000
Message-ID: <415055.patch.e5e3ea31be23@nixpkgs.nixlore.dev>
In-Reply-To: <415055@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055/commits/e5e3ea31be233df9e797f9ed066973373e7167c2
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |   7 +
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/web-apps/kutt.nix | 203 +++++++++++++++++++++++
 3 files changed, 211 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/kutt.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7837ef5e0448..9f4b6b32119e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6933,6 +6933,13 @@
     githubId = 757125;
     name = "Dzmitry Lahoda";
   };
+  e0 = {
+    email = "eliasoderso@riseup.net";
+    github = "e042";
+    githubId = 63226814;
+    name = "Elias";
+    keys = [ { fingerprint = "30E3 E009 E114 F95D F122 CD82 7AF8 8AB3 823A 5856"; } ];
+  };
   e1mo = {
     email = "nixpkgs@e1mo.de";
     matrix = "@e1mo:chaos.jetzt";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 57a164ea3935..f553e72ab3ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1587,6 +1587,7 @@
   ./services/web-apps/keycloak.nix
   ./services/web-apps/kimai.nix
   ./services/web-apps/komga.nix
+  ./services/web-apps/kutt.nix
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lemmy.nix
diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
new file mode 100644
index 000000000000..a78f73e862f4
--- /dev/null
+++ b/nixos/modules/services/web-apps/kutt.nix
@@ -0,0 +1,203 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.kutt;
+  kutt = pkgs.buildNpmPackage (finalAttrs: {
+    pname = "kutt";
+    version = "3.2.3";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "thedevs-network";
+      repo = "kutt";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-mBfwgSTyE8qGdPLrR0w9yBgs/KL+rJ/EmepHJMpGF6Y=";
+    };
+
+    npmDepsHash = "sha256-6TCPP8CNcDfVYFt0/dkL/TZ/H2ATJJDCbx8LiGCEvsc=";
+
+    dontNpmBuild = true;
+    npmPackFlags = [ "--ignore-scripts" ];
+
+    meta = {
+      description = "Free Modern URL Shortener.";
+      homepage = "https://kutt.it";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ e0 ];
+    };
+  });
+
+  settings = lib.mkMerge ([
+    cfg.settings
+    (lib.optionalAttrs cfg.configureRedis {
+      REDIS_ENABLED = "true";
+    })
+    (lib.optionalAttrs cfg.configureNginx {
+      TRUST_PROXY = "true";
+    })
+    (lib.optionalAttrs cfg.configurePostgres {
+      DB_CLIENT = "pg";
+      DB_HOST = "/run/postgresql";
+      DB_NAME = cfg.user;
+      DB_USER = cfg.user;
+    })
+  ]);
+
+in
+{
+  options.services.kutt =
+    let
+      inherit (lib)
+        mkEnableOption
+        mkOption
+        types
+        literalExpression
+        ;
+    in
+    {
+      enable = mkEnableOption "Kutt, a free modern URL shortener";
+
+      nodePackage = mkOption {
+        type = types.package;
+        default = pkgs.nodejs_24;
+        defaultText = literalExpression "pkgs.nodejs_24";
+        description = "Node.js package to use.";
+      };
+
+      environmentFile = mkOption {
+        type = types.path;
+        default = null;
+        description = "Environment file for configuration of Kutt. Add your JWT_SECRET here.";
+      };
+
+      environment = mkOption {
+        type = with types; attrsOf types.str;
+        default = { };
+        description = "Environment variables for Kutt.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "kutt";
+        description = "User account under which the Kutt service runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "kutt";
+        description = "Group account under which the Kutt service runs.";
+      };
+
+      configureRedis = mkEnableOption "Whether to configure kutt to use the a local redis server";
+      configurePostgres = mkEnableOption "Whether to configure kutt to use the the local postgresql server";
+      configureNginx = mkEnableOption "Whether to configure kutt to use nginx as reverse proxy";
+
+      settings = mkOption {
+        type = with types; attrsOf str;
+        default = { };
+        example = {
+          PORT = "3000";
+          SITE_NAME = "Kutt";
+          DEFAULT_DOMAIN = "kutt.example.org";
+          LINK_LENGTH = "6";
+        };
+        description = "Configuration for Kutt, see <https://github.com/thedevs-network/kutt?tab=readme-ov-file#configuration>";
+      };
+    };
+
+  config = lib.mkIf cfg.enable {
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = { };
+
+    services.kutt.settings = with lib; {
+      PORT = mkDefault "3000";
+      SITE_NAME = mkDefault "Kutt";
+      DEFAULT_DOMAIN = mkDefault "kutt.example.org";
+      LINK_LENGTH = mkDefault "6";
+    };
+
+    systemd.services.kutt = {
+      description = "Kutt URL Shortener Service";
+      after = [
+        "network.target"
+        "postgresql.service"
+      ];
+      wants = [ "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = "${kutt}/lib/node_modules/kutt/node_modules/.bin/knex migrate:latest";
+      script = "${cfg.nodePackage}/bin/node server/server.js --production";
+
+      environment = settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = "${kutt}/lib/node_modules/kutt";
+        EnvironmentFile = cfg.environmentFile;
+        Restart = "always";
+
+        # Hardening
+        CapabilityBoundingSet = [ "" ];
+        DevicePolicy = "closed";
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        MemoryDenyWriteExecute = "off";
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+      };
+    };
+
+    services.redis.servers.kutt = lib.mkIf cfg.configureRedis {
+      enable = true;
+      user = cfg.user;
+    };
+
+    services.postgresql = lib.mkIf cfg.configurePostgres {
+      enable = true;
+      ensureUsers = lib.singleton {
+        name = cfg.user;
+        ensureDBOwnership = true;
+      };
+      ensureDatabases = [ cfg.user ];
+    };
+
+    services.nginx.virtualHosts."${cfg.settings.DEFAULT_DOMAIN}" = lib.mkIf cfg.configureNginx {
+      locations."/" = {
+        proxyPass = "http://127.0.0.1:${toString cfg.settings.PORT}";
+        recommendedProxySettings = true;
+      };
+    };
+  };
+}
