From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.unpoller: remove `with lib;`
Date: Mon, 02 Sep 2024 20:34:00 +0000
Message-ID: <339094.patch.f57a18881940@nixpkgs.nixlore.dev>
In-Reply-To: <339094@nixpkgs.nixlore.dev>
References: <339094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339094/commits/f57a188819407cf81b2881bcfce30815e118f87e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/unpoller.nix  | 153 +++++++++---------
 1 file changed, 75 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/services/monitoring/unpoller.nix b/nixos/modules/services/monitoring/unpoller.nix
index 1b4acb5d938f..1cdd8a78ea8f 100644
--- a/nixos/modules/services/monitoring/unpoller.nix
+++ b/nixos/modules/services/monitoring/unpoller.nix
@@ -1,11 +1,8 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.unpoller;
 
-  configFile = pkgs.writeText "unpoller.json" (generators.toJSON {} {
+  configFile = pkgs.writeText "unpoller.json" (lib.generators.toJSON {} {
     inherit (cfg) poller influxdb loki prometheus unifi;
   });
 
@@ -15,26 +12,26 @@ in {
   ];
 
   options.services.unpoller = {
-    enable = mkEnableOption "unpoller";
+    enable = lib.mkEnableOption "unpoller";
 
     poller = {
-      debug = mkOption {
-        type = types.bool;
+      debug = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Turns on line numbers, microsecond logging, and a per-device log.
           This may be noisy if you have a lot of devices. It adds one line per device.
         '';
       };
-      quiet = mkOption {
-        type = types.bool;
+      quiet = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Turns off per-interval logs. Only startup and error logs will be emitted.
         '';
       };
-      plugins = mkOption {
-        type = with types; listOf str;
+      plugins = lib.mkOption {
+        type = with lib.types; listOf str;
         default = [];
         description = ''
           Load additional plugins.
@@ -43,22 +40,22 @@ in {
     };
 
     prometheus = {
-      disable = mkOption {
-        type = types.bool;
+      disable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to disable the prometheus output plugin.
         '';
       };
-      http_listen = mkOption {
-        type = types.str;
+      http_listen = lib.mkOption {
+        type = lib.types.str;
         default = "[::]:9130";
         description = ''
           Bind the prometheus exporter to this IP or hostname.
         '';
       };
-      report_errors = mkOption {
-        type = types.bool;
+      report_errors = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to report errors.
@@ -67,53 +64,53 @@ in {
     };
 
     influxdb = {
-      disable = mkOption {
-        type = types.bool;
+      disable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to disable the influxdb output plugin.
         '';
       };
-      url = mkOption {
-        type = types.str;
+      url = lib.mkOption {
+        type = lib.types.str;
         default = "http://127.0.0.1:8086";
         description = ''
           URL of the influxdb host.
         '';
       };
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "unifipoller";
         description = ''
           Username for the influxdb.
         '';
       };
-      pass = mkOption {
-        type = types.path;
+      pass = lib.mkOption {
+        type = lib.types.path;
         default = pkgs.writeText "unpoller-influxdb-default.password" "unifipoller";
-        defaultText = literalExpression "unpoller-influxdb-default.password";
+        defaultText = lib.literalExpression "unpoller-influxdb-default.password";
         description = ''
           Path of a file containing the password for influxdb.
           This file needs to be readable by the unifi-poller user.
         '';
         apply = v: "file://${v}";
       };
-      db = mkOption {
-        type = types.str;
+      db = lib.mkOption {
+        type = lib.types.str;
         default = "unifi";
         description = ''
           Database name. Database should exist.
         '';
       };
-      verify_ssl = mkOption {
-        type = types.bool;
+      verify_ssl = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Verify the influxdb's certificate.
         '';
       };
-      interval = mkOption {
-        type = types.str;
+      interval = lib.mkOption {
+        type = lib.types.str;
         default = "30s";
         description = ''
           Setting this lower than the Unifi controller's refresh
@@ -123,22 +120,22 @@ in {
     };
 
     loki = {
-      url = mkOption {
-        type = types.str;
+      url = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           URL of the Loki host.
         '';
       };
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Username for Loki.
         '';
       };
-      pass = mkOption {
-        type = types.path;
+      pass = lib.mkOption {
+        type = lib.types.path;
         default = pkgs.writeText "unpoller-loki-default.password" "";
         defaultText = "unpoller-influxdb-default.password";
         description = ''
@@ -147,29 +144,29 @@ in {
         '';
         apply = v: "file://${v}";
       };
-      verify_ssl = mkOption {
-        type = types.bool;
+      verify_ssl = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Verify Loki's certificate.
         '';
       };
-      tenant_id = mkOption {
-        type = types.str;
+      tenant_id = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Tenant ID to use in Loki.
         '';
       };
-      interval = mkOption {
-        type = types.str;
+      interval = lib.mkOption {
+        type = lib.types.str;
         default = "2m";
         description = ''
           How often the events are polled and pushed to Loki.
         '';
       };
-      timeout = mkOption {
-        type = types.str;
+      timeout = lib.mkOption {
+        type = lib.types.str;
         default = "10s";
         description = ''
           Should be increased in case of timeout errors.
@@ -179,92 +176,92 @@ in {
 
     unifi = let
       controllerOptions = {
-        user = mkOption {
-          type = types.str;
+        user = lib.mkOption {
+          type = lib.types.str;
           default = "unifi";
           description = ''
             Unifi service user name.
           '';
         };
-        pass = mkOption {
-          type = types.path;
+        pass = lib.mkOption {
+          type = lib.types.path;
           default = pkgs.writeText "unpoller-unifi-default.password" "unifi";
-          defaultText = literalExpression "unpoller-unifi-default.password";
+          defaultText = lib.literalExpression "unpoller-unifi-default.password";
           description = ''
             Path of a file containing the password for the unifi service user.
             This file needs to be readable by the unifi-poller user.
           '';
           apply = v: "file://${v}";
         };
-        url = mkOption {
-          type = types.str;
+        url = lib.mkOption {
+          type = lib.types.str;
           default = "https://unifi:8443";
           description = ''
             URL of the Unifi controller.
           '';
         };
-        sites = mkOption {
-          type = with types; either (enum [ "default" "all" ]) (listOf str);
+        sites = lib.mkOption {
+          type = with lib.types; either (enum [ "default" "all" ]) (listOf str);
           default = "all";
           description = ''
             List of site names for which statistics should be exported.
             Or the string "default" for the default site or the string "all" for all sites.
           '';
-          apply = toList;
+          apply = lib.toList;
         };
-        save_ids = mkOption {
-          type = types.bool;
+        save_ids = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Collect and save data from the intrusion detection system to influxdb and Loki.
           '';
         };
-        save_events = mkOption {
-          type = types.bool;
+        save_events = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Collect and save data from UniFi events to influxdb and Loki.
           '';
         };
-        save_alarms = mkOption {
-          type = types.bool;
+        save_alarms = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Collect and save data from UniFi alarms to influxdb and Loki.
           '';
         };
-        save_anomalies = mkOption {
-          type = types.bool;
+        save_anomalies = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Collect and save data from UniFi anomalies to influxdb and Loki.
           '';
         };
-        save_dpi = mkOption {
-          type = types.bool;
+        save_dpi = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Collect and save data from deep packet inspection.
             Adds around 150 data points and impacts performance.
           '';
         };
-        save_sites = mkOption {
-          type = types.bool;
+        save_sites = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Collect and save site data.
           '';
         };
-        hash_pii = mkOption {
-          type = types.bool;
+        hash_pii = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Hash, with md5, client names and MAC addresses. This attempts
             to protect personally identifiable information.
           '';
         };
-        verify_ssl = mkOption {
-          type = types.bool;
+        verify_ssl = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Verify the Unifi controller's certificate.
@@ -273,8 +270,8 @@ in {
       };
 
     in {
-      dynamic = mkOption {
-        type = types.bool;
+      dynamic = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Let prometheus select which controller to poll when scraping.
@@ -284,18 +281,18 @@ in {
 
       defaults = controllerOptions;
 
-      controllers = mkOption {
-        type = with types; listOf (submodule { options = controllerOptions; });
+      controllers = lib.mkOption {
+        type = with lib.types; listOf (submodule { options = controllerOptions; });
         default = [];
         description = ''
           List of Unifi controllers to poll. Use defaults if empty.
         '';
-        apply = map (flip removeAttrs [ "_module" ]);
+        apply = map (lib.flip removeAttrs [ "_module" ]);
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.groups.unifi-poller = { };
     users.users.unifi-poller = {
       description = "unifi-poller Service User";
