From: "Talleyrand-34" <talleyrand-34@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/quark: init module
Date: Mon, 01 Apr 2024 11:21:38 +0000
Message-ID: <300662.patch.b6a5b0b54e12@nixpkgs.nixlore.dev>
In-Reply-To: <300662@nixpkgs.nixlore.dev>
References: <300662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300662/commits/b6a5b0b54e12bdbf5943b148323af20f11840e6d
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now there is no options to deploy quark automatically
so i wrote this package to autmatiacally deploy a simple webserver
with nginx as  an option for webserver
---
 nixos/modules/services/misc/quark.nix | 96 +++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 nixos/modules/services/misc/quark.nix

diff --git a/nixos/modules/services/misc/quark.nix b/nixos/modules/services/misc/quark.nix
new file mode 100644
index 000000000000..d77490d9d3c8
--- /dev/null
+++ b/nixos/modules/services/misc/quark.nix
@@ -0,0 +1,96 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.quark;
+
+in
+
+{
+  options.services.quark = {
+    enable = mkEnableOption (lib.mdDoc "Enable quark webserver");
+
+    port = mkOption {
+      type = types.port;
+      default = 80;
+      description = lib.mdDoc "Port to run webserver";
+    };
+
+    dir = mkOption {
+      type = types.path;
+      default = /var/www/html;
+      description = lib.mdDoc "Directory to serve files";
+    };
+    host = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = lib.mdDoc ''
+        Domain name/ip for the service
+      '';
+    };
+    systemdServiceName = mkOption {
+      type = types.str;
+      default = "quark";
+      description = lib.mdDoc ''
+        Name for the systemd service
+      '';
+    };
+    openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Open the default ports in the firewall for the media server. The
+          HTTP/HTTPS ports can be changed in the Web UI, so this option should
+          only be used if they are unchanged.
+        '';
+      };
+    nginx = {
+      enable = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to configure nginx as a reverse proxy for quark.
+
+          It serves it under the domain specified in {option}`services.invidious
+          Further configuration can be done through {option}`services.nginx.virt
+          which can also be used to disable AMCE and TLS.
+      '';
+      };
+      url= lib.mkOption {
+        type = types.str;
+        default = "localhost";
+        description = ''
+        Domain name/ip for nginx to find quark, if port has not been changed it is localhost
+        (port 80) but if the port is modified or the ip is not localhost you should
+        change this
+        '';
+      };
+    };
+  };
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.quark ];
+    systemd.packages = [ pkgs.quark ];
+
+    systemd.services.${cfg.systemdServiceName} = {
+      description = "Quark Webserver";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "network-online.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.quark}/bin/quark -p ${toString cfg.port} -d ${cfg.dir} -h ${cfg.host}";
+      };
+    };
+    services.nginx = {
+      enable = cfg.nginx.enable;
+      virtualHosts.${cfg.nginx.url} = {
+        locations."/".proxyPass = "http://${cfg.host}:${toString cfg.port}";
+        enableACME = lib.mkDefault true;
+        forceSSL = lib.mkDefault true;
+      };
+
+  };
+    networking.firewall.allowedTCPPorts =
+      lib.optional (cfg.enable && cfg.openFirewall) cfg.port;
+  };
+}
