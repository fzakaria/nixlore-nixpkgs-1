From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nixos/services.consul: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:37 +0000
Message-ID: <335631.patch.6c6b5e7f8067@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/6c6b5e7f8067725b2fab0326990b110d12a0dc1d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 92 ++++++++++----------
 1 file changed, 45 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 2d9b10514a72..855d3872aa62 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, utils, ... }:
-
-with lib;
 let
 
   dataDir = "/var/lib/consul";
@@ -16,8 +14,8 @@ let
   configFiles = [ "/etc/consul.json" "/etc/consul-addrs.json" ]
     ++ cfg.extraConfigFiles;
 
-  devices = attrValues (filterAttrs (_: i: i != null) cfg.interface);
-  systemdDevices = forEach devices
+  devices = lib.attrValues (lib.filterAttrs (_: i: i != null) cfg.interface);
+  systemdDevices = lib.forEach devices
     (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device");
 in
 {
@@ -25,26 +23,26 @@ in
 
     services.consul = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enables the consul daemon.
         '';
       };
 
-      package = mkPackageOption pkgs "consul" { };
+      package = lib.mkPackageOption pkgs "consul" { };
 
-      webUi = mkOption {
-        type = types.bool;
+      webUi = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enables the web interface on the consul http port.
         '';
       };
 
-      leaveOnStop = mkOption {
-        type = types.bool;
+      leaveOnStop = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If enabled, causes a leave action to be sent when closing consul.
@@ -57,16 +55,16 @@ in
 
       interface = {
 
-        advertise = mkOption {
-          type = types.nullOr types.str;
+        advertise = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The name of the interface to pull the advertise_addr from.
           '';
         };
 
-        bind = mkOption {
-          type = types.nullOr types.str;
+        bind = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The name of the interface to pull the bind_addr from.
@@ -74,16 +72,16 @@ in
         };
       };
 
-      forceAddrFamily = mkOption {
-        type = types.enum [ "any" "ipv4" "ipv6" ];
+      forceAddrFamily = lib.mkOption {
+        type = lib.types.enum [ "any" "ipv4" "ipv6" ];
         default = "any";
         description = ''
           Whether to bind ipv4/ipv6 or both kind of addresses.
         '';
       };
 
-      forceIpv4 = mkOption {
-        type = types.nullOr types.bool;
+      forceIpv4 = lib.mkOption {
+        type = lib.types.nullOr lib.types.bool;
         default = null;
         description = ''
           Deprecated: Use consul.forceAddrFamily instead.
@@ -91,26 +89,26 @@ in
         '';
       };
 
-      dropPrivileges = mkOption {
-        type = types.bool;
+      dropPrivileges = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether the consul agent should be run as a non-root consul user.
         '';
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = { };
-        type = types.attrsOf types.anything;
+        type = lib.types.attrsOf lib.types.anything;
         description = ''
           Extra configuration options which are serialized to json and added
           to the config.json file.
         '';
       };
 
-      extraConfigFiles = mkOption {
+      extraConfigFiles = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           Additional configuration files to pass to consul
           NOTE: These will not trigger the service to be restarted when altered.
@@ -118,32 +116,32 @@ in
       };
 
       alerts = {
-        enable = mkEnableOption "consul-alerts";
+        enable = lib.mkEnableOption "consul-alerts";
 
-        package = mkPackageOption pkgs "consul-alerts" { };
+        package = lib.mkPackageOption pkgs "consul-alerts" { };
 
-        listenAddr = mkOption {
+        listenAddr = lib.mkOption {
           description = "Api listening address.";
           default = "localhost:9000";
-          type = types.str;
+          type = lib.types.str;
         };
 
-        consulAddr = mkOption {
+        consulAddr = lib.mkOption {
           description = "Consul api listening address";
           default = "localhost:8500";
-          type = types.str;
+          type = lib.types.str;
         };
 
-        watchChecks = mkOption {
+        watchChecks = lib.mkOption {
           description = "Whether to enable check watcher.";
           default = true;
-          type = types.bool;
+          type = lib.types.bool;
         };
 
-        watchEvents = mkOption {
+        watchEvents = lib.mkOption {
           description = "Whether to enable event watcher.";
           default = true;
-          type = types.bool;
+          type = lib.types.bool;
         };
       };
 
@@ -151,8 +149,8 @@ in
 
   };
 
-  config = mkIf cfg.enable (
-    mkMerge [{
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [{
 
       users.users.consul = {
         description = "Consul agent daemon user";
@@ -182,18 +180,18 @@ in
         after = [ "network.target" ] ++ systemdDevices;
         bindsTo = systemdDevices;
         restartTriggers = [ config.environment.etc."consul.json".source ]
-          ++ mapAttrsToList (_: d: d.source)
-            (filterAttrs (n: _: hasPrefix "consul.d/" n) config.environment.etc);
+          ++ lib.mapAttrsToList (_: d: d.source)
+            (lib.filterAttrs (n: _: lib.hasPrefix "consul.d/" n) config.environment.etc);
 
         serviceConfig = {
           ExecStart = "@${lib.getExe cfg.package} consul agent -config-dir /etc/consul.d"
-            + concatMapStrings (n: " -config-file ${n}") configFiles;
+            + lib.concatMapStrings (n: " -config-file ${n}") configFiles;
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           PermissionsStartOnly = true;
           User = if cfg.dropPrivileges then "consul" else null;
           Restart = "on-failure";
           TimeoutStartSec = "infinity";
-        } // (optionalAttrs (cfg.leaveOnStop) {
+        } // (lib.optionalAttrs (cfg.leaveOnStop) {
           ExecStop = "${lib.getExe cfg.package} leave";
         });
 
@@ -231,8 +229,8 @@ in
           echo "{" > /etc/consul-addrs.json
           delim=" "
         ''
-        + concatStrings (flip mapAttrsToList cfg.interface (name: i:
-          optionalString (i != null) ''
+        + lib.concatStrings (lib.flip lib.mapAttrsToList cfg.interface (name: i:
+          lib.optionalString (i != null) ''
             echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
             delim=","
           ''))
@@ -243,11 +241,11 @@ in
     }
 
     # deprecated
-    (mkIf (cfg.forceIpv4 != null && cfg.forceIpv4) {
+    (lib.mkIf (cfg.forceIpv4 != null && cfg.forceIpv4) {
       services.consul.forceAddrFamily = "ipv4";
     })
 
-    (mkIf (cfg.alerts.enable) {
+    (lib.mkIf (cfg.alerts.enable) {
       systemd.services.consul-alerts = {
         wantedBy = [ "multi-user.target" ];
         after = [ "consul.service" ];
@@ -259,8 +257,8 @@ in
             ${lib.getExe cfg.alerts.package} start \
               --alert-addr=${cfg.alerts.listenAddr} \
               --consul-addr=${cfg.alerts.consulAddr} \
-              ${optionalString cfg.alerts.watchChecks "--watch-checks"} \
-              ${optionalString cfg.alerts.watchEvents "--watch-events"}
+              ${lib.optionalString cfg.alerts.watchChecks "--watch-checks"} \
+              ${lib.optionalString cfg.alerts.watchEvents "--watch-events"}
           '';
           User = if cfg.dropPrivileges then "consul" else null;
           Restart = "on-failure";
