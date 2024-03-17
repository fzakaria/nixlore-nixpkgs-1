From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] premature module testing?
Date: Sun, 17 Mar 2024 16:38:40 +0000
Message-ID: <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
In-Reply-To: <296697@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697/commits/86235525c0b4ec3b2ac0c04d9c4e458fb85fef47
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/sharkey.md  | 64 +++++++++++++++++
 nixos/modules/services/networking/sharkey.nix | 70 +++++++++++++++++++
 3 files changed, 135 insertions(+)
 create mode 100644 nixos/modules/services/networking/sharkey.md
 create mode 100644 nixos/modules/services/networking/sharkey.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 627427262da6..adae874e0a53 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1103,6 +1103,7 @@
   ./services/networking/searx.nix
   ./services/networking/shadowsocks.nix
   ./services/networking/shairport-sync.nix
+  ./services/networking/sharkey.nix
   ./services/networking/shellhub-agent.nix
   ./services/networking/shorewall.nix
   ./services/networking/shorewall6.nix
diff --git a/nixos/modules/services/networking/sharkey.md b/nixos/modules/services/networking/sharkey.md
new file mode 100644
index 000000000000..0a28fc40a75f
--- /dev/null
+++ b/nixos/modules/services/networking/sharkey.md
@@ -0,0 +1,64 @@
+# Sharkey {#module-services-sharkey}
+
+[Sharkey](https://joinsharkey.org) is a feature-rich ActivityPub microblogging server forked from Misskey.
+
+## Service configuration {#modules-services-sharkey-service-configuration}
+
+The YAML configuration file required by Sharkey is generated automatically from
+[{option}`services.sharkey.settings`](options.html#opt-services.akkoma.settings).
+
+Here is how such a config can look:
+
+```nix
+{ config, ... }:
+
+{
+  services.misskey = {
+    enable = true;
+    settings = {
+      url = "https://fediverse.example.com/";
+      port = 11231;
+      id = "aid";
+      db = {
+        host = "/run/postgresql";
+        port = config.services.postgresql.port;
+        user = "sharkey";
+        db = "sharkey";
+      };
+      redis = {
+        host = "localhost";
+        port = config.services.redis.servers.sharkey.port;
+      };
+    };
+  };
+  services.postgresql = {
+    enable = true;
+    ensureDatabases = [ "sharkey" ];
+    ensureUsers = [
+      {
+        name = "sharkey;
+        ensurePermissions."DATABASE sharkey" = "ALL PRIVILEGES";
+      }
+    ];
+  };
+  services.redis.servers.sharkey = {
+    enable = true;
+    bind = "127.0.0.1";
+    port = 16434;
+  };
+  services.nginx.virtualHosts."fediverse.example.com" = {
+    enableACME = true;
+    forceSSL = true;
+    locations = {
+      "/" = {
+        proxyPass = "http://127.0.0.1:${toString config.services.sharkey.settings.port}/";
+        proxyWebsockets = true;
+      };
+    };
+  };
+}
+```
+
+Please refer to the [official docs](https://docs.joinsharkey.org/docs/)
+for additional configuration options.
+
diff --git a/nixos/modules/services/networking/sharkey.nix b/nixos/modules/services/networking/sharkey.nix
new file mode 100644
index 000000000000..8c79213b610e
--- /dev/null
+++ b/nixos/modules/services/networking/sharkey.nix
@@ -0,0 +1,70 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.sharkey;
+
+  settingsFormat = pkgs.formats.yaml {};
+  configFile = settingsFormat.generate "sharkey-config.yml" cfg.settings;
+in {
+  options = {
+    services.sharkey = with lib; {
+      enable = mkEnableOption "sharkey";
+
+      settings = mkOption {
+        type = settingsFormat.type;
+        default = {};
+        description = ''
+          Configuration for Sharkey, see
+          <link xlink:href="https://activitypub.software/TransFem-org/Sharkey/-/blob/develop/.config/example.yml"/>
+          for supported settings.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    documentation.enable = false;
+
+    systemd.services.sharkey = {
+      after = [ "network-online.target" "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /run/sharkey/default.yml
+        cd ${pkgs.sharkey}/data
+      '';
+      serviceConfig = {
+        StateDirectory = "sharkey";
+        StateDirectoryMode = "700";
+        RuntimeDirectory = "sharkey";
+        RuntimeDirectoryMode = "700";
+        ExecStart = "${pkgs.sharkey}/bin/sharkey";
+        TimeoutSec = 60;
+
+        # implies RemoveIPC=, PrivateTmp=, NoNewPrivileges=, RestrictSUIDSGID=,
+        # ProtectSystem=strict, ProtectHome=read-only
+        DynamicUser = true;
+        LockPersonality = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "invisible";
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        UMask = "0077";
+      };
+      environment.NODE_ENV = "production";
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ aprl ];
+  meta.doc = ./sharkey.md;
+}
+
