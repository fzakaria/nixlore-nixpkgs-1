From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/v2raya: add more options
Date: Thu, 15 Feb 2024 10:20:10 +0000
Message-ID: <289007.patch.94974555e76a@nixpkgs.nixlore.dev>
In-Reply-To: <289007@nixpkgs.nixlore.dev>
References: <289007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289007/commits/94974555e76a8c36d58b39f7f662844ef9297026
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2raya.nix | 138 ++++++++++++++-----
 1 file changed, 103 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index 0bea73798daf..57c8e1ae9184 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -1,49 +1,117 @@
 { config, pkgs, lib, ... }:
 
-with lib;
-
+let
+  cfg = config.services.v2raya;
+  inherit (lib.options) mkOption mkEnableOption mkPackageOption;
+  inherit (lib) types maintainers mkIf optionals getExe literalExpression;
+in
 {
   options = {
     services.v2raya = {
-      enable = options.mkEnableOption (mdDoc "the v2rayA service");
+      enable = mkEnableOption "the v2rayA service";
+
+      package = mkPackageOption pkgs "v2raya" { };
+
+      listenAddress = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        example = "127.0.0.1";
+        description = ''
+          The listening address of v2rayA.
+        '';
+      };
+
+      listenPort = mkOption {
+        type = types.port;
+        default = 2017;
+        description = ''
+          The listening port of v2rayA.
+        '';
+      };
+
+      configPath = mkOption {
+        type = types.path;
+        default = "/etc/v2raya";
+        description = ''
+          The directory containing the configuration file of
+          v2rayA.
+        '';
+      };
+
+      v2rayPath = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        example = literalExpression ''"''${pkgs.xray}/bin/xray"'';
+        description = ''
+          v2ray executable file path. If set to `null`, will
+          use v2ray provided in v2rayA wrapper. It can be
+          modified to the file path of other v2ray branches
+          such as xray.
+        '';
+      };
+
+      logFile = mkOption {
+        type = types.path;
+        default = "/var/log/v2raya/v2raya.log";
+        description = ''
+          The path of v2rayA log file.
+        '';
+      };
+
+      environment = mkOption {
+        type = types.attrsOf lib.types.str;
+        default = { };
+        example = literalExpression ''
+          {
+            V2RAYA_PLUGINLISTENPORT = "32346";
+            V2RAYA_PASSCHECKROOT = "1";
+            V2RAYA_FORCE_IPV6_ON = "1";
+          }
+        '';
+        description = ''
+          Environment variables added to v2raya systemd service.
+        '';
+      };
     };
   };
 
-  config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ pkgs.v2raya ];
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
 
-    systemd.services.v2raya =
-      let
-        nftablesEnabled = config.networking.nftables.enable;
-        iptablesServices = [
+    systemd.services.v2raya = {
+      unitConfig = {
+        Description = "v2rayA service";
+        Documentation = "https://github.com/v2rayA/v2rayA/wiki";
+        After = [
+          "network.target"
+          "network-online.target"
+          "nss-lookup.target"
           "iptables.service"
-        ] ++ optional config.networking.enableIPv6 "ip6tables.service";
-        tableServices = if nftablesEnabled then [ "nftables.service" ] else iptablesServices;
-      in
-      {
-        unitConfig = {
-          Description = "v2rayA service";
-          Documentation = "https://github.com/v2rayA/v2rayA/wiki";
-          After = [
-            "network.target"
-            "nss-lookup.target"
-          ] ++ tableServices;
-          Wants = [ "network.target" ];
-        };
-
-        serviceConfig = {
-          User = "root";
-          ExecStart = "${getExe pkgs.v2raya} --log-disable-timestamp";
-          Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
-          LimitNPROC = 500;
-          LimitNOFILE = 1000000;
-          Restart = "on-failure";
-          Type = "simple";
-        };
-
-        wantedBy = [ "multi-user.target" ];
-        path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality
+          "ip6tables.service"
+          "nftables.service"
+        ];
+        Wants = [ "network.target" ];
       };
+
+      serviceConfig = {
+        User = "root";
+        ExecStart = "${getExe cfg.package} --log-disable-timestamp";
+        LimitNPROC = 500;
+        LimitNOFILE = 1000000;
+        Restart = "on-failure";
+        Type = "simple";
+      };
+
+      environment = {
+        V2RAYA_ADDRESS = "${cfg.listenAddress}:${toString cfg.listenPort}";
+        V2RAYA_CONFIG = cfg.configPath;
+        V2RAYA_V2RAY_BIN = cfg.v2rayPath;
+        V2RAYA_LOG_FILE = cfg.logFile;
+      } // cfg.environment;
+
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality
+    };
   };
 
   meta.maintainers = with maintainers; [ elliot ];
