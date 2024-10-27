From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/opnborg: init module
Date: Sun, 27 Oct 2024 11:29:23 +0000
Message-ID: <351630.patch.7b44b6b940d0@nixpkgs.nixlore.dev>
In-Reply-To: <351630@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630/commits/7b44b6b940d05c86c06b70da851af88c9f0a5af7
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/monitoring/opnborg.nix | 103 ++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/opnborg.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1874a3b336f4..c3f4f36f3289 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -162,6 +162,8 @@
 
 - [OpenGFW](https://github.com/apernet/OpenGFW), an implementation of the Great Firewall on Linux. Available as [services.opengfw](#opt-services.opengfw.enable).
 
+- [OPNBorg](https://github.com/paepckehh/opnborg), a Selfhost-able OPNSense Appliance Configuration Management & Backup Portal as [service.opnborg](#opt-services.opnborg.enable).
+
 - [Rathole](https://github.com/rapiz1/rathole), a lightweight and high-performance reverse proxy for NAT traversal. Available as [services.rathole](#opt-services.rathole.enable).
 
 - [Proton Mail bridge](https://proton.me/mail/bridge), a desktop application that runs in the background, encrypting and decrypting messages as they enter and leave your computer. It lets you add your Proton Mail account to your favorite email client via IMAP/SMTP by creating a local email server on your computer.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 98340036f7b6..5e891a0992e0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -912,6 +912,7 @@
   ./services/monitoring/nezha-agent.nix
   ./services/monitoring/ocsinventory-agent.nix
   ./services/monitoring/opentelemetry-collector.nix
+  ./services/monitoring/opnborg.nix
   ./services/monitoring/osquery.nix
   ./services/monitoring/parsedmarc.nix
   ./services/monitoring/prometheus/alertmanager-irc-relay.nix
diff --git a/nixos/modules/services/monitoring/opnborg.nix b/nixos/modules/services/monitoring/opnborg.nix
new file mode 100644
index 000000000000..17f07ce5e0a9
--- /dev/null
+++ b/nixos/modules/services/monitoring/opnborg.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+with lib;
+let
+  cfg = config.services.opnborg;
+in
+{
+  options.services.opnborg = {
+    enable = mkEnableOption "opnborg";
+
+    extraOptions = mkOption {
+      type = with types; attrsOf str;
+      default = { };
+      example = ''
+        # minimal config
+        "OPN_TARGETS" = "opn01.lan";
+        "OPN_APIKEY" = "+RIb6YWNdcDWMMM7W5ZYDkUvP4qx6e1r7e/Lg/Uh3aBH+veuWfKc7UvEELH/lajWtNxkOaOPjWR8uMcD";
+        "OPN_APISECRET" = "8VbjM3HKKqQW2ozOe5PTicMXOBVi9jZTSPCGfGrHp8rW6m+TeTxHyZyAI1GjERbuzjmz6jK/usMCWR/p";
+        # full example
+        "OPN_APIKEY" = "+RIb6YWNdcDWMMM7W5ZYDkUvP4qx6e1r7e/Lg/Uh3aBH+veuWfKc7UvEELH/lajWtNxkOaOPjWR8uMcD";
+        "OPN_APISECRET" = "8VbjM3HKKqQW2ozOe5PTicMXOBVi9jZTSPCGfGrHp8rW6m+TeTxHyZyAI1GjERbuzjmz6jK/usMCWR/p";
+        "OPN_TLSKEYPIN" = "8VbjM3HKKqQW2ozOe5PTicMXOBVi9jZTSPCGfGrHp8rW6m+TeTxHyZyAI1GjERbuzjmz6jK/usMCWR/p";
+        "OPN_MASTER" = "opn01.lan:8443";
+        "OPN_TARGETS_HOTSTANDBY" = "opn00.lan:8443";
+        "OPN_TARGETS_PRODUCTION" = "opn01.lan:8443,opn02.lan:8443";
+        "OPN_TARGETS_IMGURL_HOTSTANDBY" = "https://icon-library.com/images/freebsd-icon/freebsd-icon-16.jpg";
+        "OPN_TARGETS_IMGURL_PRODUCTION" = "https://icon-library.com/images/freebsd-icon/freebsd-icon-16.jpg";
+        "OPN_SLEEP" = "3600"; # seconds
+        "OPN_DEBUG" = "true";
+        "OPN_SYNC_PKG" = "true";
+        "OPN_HTTPD_ENABLE" = "true";
+        "OPN_HTTPD_SERVER" = "127.0.0.1:6464"; # port must be above 1024
+        "OPN_HTTPD_COLOR_FG" = "white";
+        "OPN_HTTPD_COLOR_BG" = "grey";
+        "OPN_RSYSLOG_ENABLE" = "true";
+        "OPN_RSYSLOG_SERVER" = "192.168.122.1:5140";
+        "OPN_GRAFANA_WEBUI" = "http://localhost:9090";
+        "OPN_GRAFANA_DASHBOARD_FREEBSD" = "Kczn-jPZz/node-exporter-freebsd";
+        "OPN_GRAFANA_DASHBOARD_HAPROXY" = "rEqu1u5ue/haproxy-2-full";
+        "OPN_WAZUH_WEBUI" = "http://localhost:9292";
+        "OPN_PROMETHEUS_WEBUI" = "http://localhost:9191";
+      '';
+      description = ''
+        Additional setup enviroment variables
+        Details and more examples: https://github.com/paepckehh/opnborg
+        - Keep opnborg services tcp port numbers > 1024.
+        - Storage Path: /var/lib/opnborg (do not set OPN_PATH)
+      '';
+    };
+  };
+
+  config = mkIf config.services.opnborg.enable {
+    users = {
+      users = {
+        opnborg = {
+          createHome = true;
+          description = "opnborg service account";
+          uid = 6464;
+          isSystemUser = true;
+          group = "opnborg";
+          home = "/var/lib/opnborg";
+        };
+      };
+      groups."opnborg" = {
+        name = "opnborg";
+        members = [ "opnborg" ];
+        gid = 6464;
+      };
+    };
+
+    environment.systemPackages = [ pkgs.opnborg ];
+
+    systemd.services.opnborg = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      description = "OPNBorg Service";
+      environment = cfg.extraOptions;
+      serviceConfig = {
+        ExecStart = "${pkgs.opnborg}/bin/opnborg";
+        KillMode = "process";
+        Restart = "always";
+        PreStart = "cd /var/lib/opnborg";
+        User = "opnborg";
+        StateDirectory = "opnborg";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = "/var/lib/opnborg";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ paepcke ];
+}
