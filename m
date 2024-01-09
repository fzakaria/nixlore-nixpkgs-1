From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/qbittorrent-nox: init module
Date: Tue, 09 Jan 2024 00:11:19 +0000
Message-ID: <279716.patch.71095c739e8a@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/71095c739e8afae87b54c5ea26723f260d4aee56
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there is a qbittorrent-nox package, but no configurations to make it a systemd service.
I placed several basic options for this service, which should be good enough to start using the service.
---
 .../services/torrent/qbittorrent-nox.nix      | 144 ++++++++++++++++++
 1 file changed, 144 insertions(+)
 create mode 100644 nixos/modules/services/torrent/qbittorrent-nox.nix

diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
new file mode 100644
index 000000000000..235905223a00
--- /dev/null
+++ b/nixos/modules/services/torrent/qbittorrent-nox.nix
@@ -0,0 +1,144 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.qbittorrent-nox;
+  cfg_web = config.services.qbittorrent-nox.web;
+
+  listToRange = x: { from = elemAt x 0; to = elemAt x 1; };
+in {
+  options = {
+    services = {
+      qbittorrent-nox = {
+        enable = mkEnableOption (lib.mdDoc "qbittorrent-nox daemon");
+
+        web = {
+          port = mkOption {
+            type = types.port;
+            default = 8080;
+            description = lib.mdDoc ''
+              qbittorrent-nox web UI port.
+            '';
+          };
+          openFirewall = mkOption {
+            type = types.bool;
+            default = false;
+            description = lib.mdDoc ''
+              Whether to open the firewall for the ports in
+              {option}`services.qbittorrent-nox.web.port`.
+            '';
+          };
+        };
+
+        torrenting = {
+          port = mkOption {
+            type = types.port;
+            default = 48197;
+            description = lib.mdDoc ''
+              qbittorrent-nox web UI port.
+            '';
+          };
+
+          openFirewall = mkOption {
+            default = false;
+            type = types.bool;
+            description = lib.mdDoc ''
+              Whether to open the firewall for the ports in
+              {option}`services.qbittorrent-nox.torrenting.port`.
+            '';
+          };
+        };
+
+        dataDir = mkOption {
+          type = types.path;
+          default = "/var/lib/qbittorrent-nox";
+          description = lib.mdDoc ''
+            The directory where qbittorrent-nox will create files.
+          '';
+        };
+
+        user = mkOption {
+          type = types.str;
+          default = "qbittorrent";
+          description = lib.mdDoc ''
+            User account under which qbittorrent-nox runs.
+          '';
+        };
+
+        group = mkOption {
+          type = types.str;
+          default = "qbittorrent";
+          description = lib.mdDoc ''
+            Group under which qbittorrent-nox runs.
+          '';
+        };
+
+        package = mkPackageOption pkgs "qbittorrent-nox" { };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    services.qbittorrent-nox.package = mkDefault (pkgs.qbittorrent-nox);
+
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group}"
+      "d '${cfg.dataDir}/.config' 0770 ${cfg.user} ${cfg.group}"
+      "d '${cfg.dataDir}/.config/qBittorrent' 0770 ${cfg.user} ${cfg.group}"
+    ];
+
+    systemd.services.qbittorrent-nox = {
+      after = [ "network.target" "local-fs.target" "network-online.target" "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package ];
+      unitConfig = {
+        Description = "qBittorrent-nox Daemon";
+        Documentation = "man:qbittorrent-nox(1)";
+      };
+      serviceConfig = {
+        ExecStart = ''
+          ${cfg.package}/bin/qbittorrent-nox \
+            --profile=${cfg.dataDir} \
+            --webui-port=${toString cfg.web.port} \
+            --torrenting-port=${toString cfg.torrenting.port}
+        '';
+        Type = "exec";
+        User = cfg.user;
+        Group = cfg.group;
+        UMask = "0002";
+        PrivateTmp = "false";
+        TimeoutStopSec = 1800;
+      };
+      # preStart = preStart;
+    };
+
+    networking.firewall = mkMerge [
+      (mkIf (cfg.torrenting.openFirewall) {
+        allowedTCPPorts = [ cfg.torrenting.port ];
+        allowedUDPPorts = [ cfg.torrenting.port ];
+      })
+      (mkIf (cfg.web.openFirewall) {
+        allowedTCPPorts = [ cfg.web.port ];
+      })
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    users.users = mkIf (cfg.user == "qbittorrent") {
+      qbittorrent = {
+        group = cfg.group;
+        uid = config.ids.uids.qbittorrent-nox;
+        home = cfg.dataDir;
+        description = "qbittorrent daemon user";
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "qbittorrent") {
+      qbittorrent = {
+        gid = config.ids.gids.qbittorrent-nox;
+      };
+    };
+  };
+}
