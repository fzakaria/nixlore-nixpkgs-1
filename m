From: "Adrian G L" <adrian@lauterer.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: init module qbittorrentvvvvvv
Date: Mon, 18 Nov 2024 15:52:58 +0000
Message-ID: <357000.patch.1b7a75a9d2d3@nixpkgs.nixlore.dev>
In-Reply-To: <357000@nixpkgs.nixlore.dev>
References: <357000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357000/commits/1b7a75a9d2d395210c0910cf68fc0f2cfbc405f8
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/qbittorrent.nix  | 140 ++++++++++++++++++
 1 file changed, 140 insertions(+)
 create mode 100644 nixos/modules/services/torrent/qbittorrent.nix

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
new file mode 100644
index 000000000000..2dd6ff909be4
--- /dev/null
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.services.qbittorrent-nox;
+  settingsFormat = pkgs.formats.ini { };
+
+  confirmLegalNoticeString = if cfg.confirmLegalNotice then "--confirm-legal-notice" else "";
+
+in
+{
+  options = {
+    services.qbittorrent-nox = {
+      enable = lib.mkEnableOption "Enable qBittorrent-nox service";
+
+      settings = lib.mkOption {
+        type = lib.types.submodule { freeformType = settingsFormat.type; };
+        default = { };
+        description = lib.mdDoc ''
+          qBittorrent settings. These will be merged with the default settings.
+          Settings defined here will override the defaults.
+          Se https://github.com/qbittorrent/qBittorrent/wiki/Explanation-of-Options-in-qBittorrent
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8080;
+        description = "Port for the web UI.";
+      };
+
+      torrentPort = lib.mkOption {
+        type = lib.types.port;
+        default = 6881;
+        description = "Port for torrenting.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "qbittorrent";
+        description = "User to run the service.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "qbittorrent";
+        description = "Group to run the service.";
+      };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.qbittorrent-nox;
+        description = "Package to use for the service.";
+      };
+
+      stateDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/qbittorrent";
+        description = "Directory for qBittorrent-nox data.";
+      };
+
+      confirmLegalNotice = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          qBittorrent is a file sharing program. When you run a torrent, its data will be made available to others by means of upload. Any content you share is your sole responsibility.
+
+          If you confirm the legal notice you can enable this option.
+        '';
+      };
+
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.qbittorrent-nox = {
+      description = "qBittorrent-nox Service";
+      wants = [ "network-online.target" ];
+      after = [
+        "network.target"
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        cfg.package
+        cfg.stateDir
+      ];
+
+      preStart = ''
+        # Ensure proper permissions on directories
+        mkdir -p ${cfg.stateDir}
+        chown ${cfg.user}:${cfg.group} ${cfg.stateDir}
+
+        # Create config directory if it doesn't exist
+        mkdir -p ${cfg.stateDir}/qBittorrent/config
+        chown ${cfg.user}:${cfg.group} ${cfg.stateDir}/qBittorrent
+        chown ${cfg.user}:${cfg.group} ${cfg.stateDir}/qBittorrent/config
+
+        # Generate config file if settings are provided
+        ${lib.optionalString (cfg.settings != { }) ''
+          cp ${settingsFormat.generate "qBittorrent.conf" cfg.settings} ${cfg.stateDir}/qBittorrent/config/qBittorrent.conf
+          chown ${cfg.user}:${cfg.group} ${cfg.stateDir}/qBittorrent/config/qBittorrent.conf
+          chmod 600 ${cfg.stateDir}/qBittorrent/config/qBittorrent.conf
+        ''}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.stateDir;
+        Restart = "always";
+        RuntimeDirectory = "qbittorrent";
+        RuntimeDirectoryMode = "0755";
+        StateDirectory = "qbittorrent";
+        StateDirectoryMode = "0755";
+        ReadWritePaths = [ cfg.stateDir ];
+        ExecStart = "${cfg.package}/bin/qbittorrent-nox --profile=${cfg.stateDir} --webui-port=${builtins.toString cfg.port} --torrenting-port=${builtins.toString cfg.torrentPort} ${confirmLegalNoticeString}";
+      };
+
+    };
+
+    users.users = lib.mkIf (cfg.user == "qbittorrent") {
+      qbittorrent = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.stateDir;
+        useDefaultShell = true;
+        createHome = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "qbittorrent") { qbittorrent = { }; };
+
+  };
+}
