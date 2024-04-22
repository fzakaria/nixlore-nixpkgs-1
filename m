From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/vmagent: remove global `with lib;`
Date: Mon, 22 Apr 2024 18:11:43 +0000
Message-ID: <306074.patch.5f27e501a1bc@nixpkgs.nixlore.dev>
In-Reply-To: <306074@nixpkgs.nixlore.dev>
References: <306074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306074/commits/5f27e501a1bc170d08d6093544eeac29b4e0214a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/vmagent.nix | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
index cdcf1571154e..0ce23c5ec731 100644
--- a/nixos/modules/services/monitoring/vmagent.nix
+++ b/nixos/modules/services/monitoring/vmagent.nix
@@ -1,63 +1,63 @@
 { config, pkgs, lib, ... }:
-with lib;
+
 let
   cfg = config.services.vmagent;
   settingsFormat = pkgs.formats.json { };
 in {
   options.services.vmagent = {
-    enable = mkEnableOption "vmagent";
+    enable = lib.mkEnableOption "vmagent";
 
-    user = mkOption {
+    user = lib.mkOption {
       default = "vmagent";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         User account under which vmagent runs.
       '';
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = "vmagent";
       description = ''
         Group under which vmagent runs.
       '';
     };
 
-    package = mkPackageOption pkgs "vmagent" { };
+    package = lib.mkPackageOption pkgs "vmagent" { };
 
-    dataDir = mkOption {
-      type = types.str;
+    dataDir = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/vmagent";
       description = ''
         The directory where vmagent stores its data files.
       '';
     };
 
-    remoteWriteUrl = mkOption {
+    remoteWriteUrl = lib.mkOption {
       default = "http://localhost:8428/api/v1/write";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         The storage endpoint such as VictoriaMetrics
       '';
     };
 
-    prometheusConfig = mkOption {
+    prometheusConfig = lib.mkOption {
       type = lib.types.submodule { freeformType = settingsFormat.type; };
       description = ''
         Config for prometheus style metrics
       '';
     };
 
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to open the firewall for the default ports.
       '';
     };
 
-    extraArgs = mkOption {
-      type = types.listOf types.str;
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       description = ''
         Extra args to pass to `vmagent`. See the docs:
@@ -67,10 +67,10 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    users.groups = mkIf (cfg.group == "vmagent") { vmagent = { }; };
+  config = lib.mkIf cfg.enable {
+    users.groups = lib.mkIf (cfg.group == "vmagent") { vmagent = { }; };
 
-    users.users = mkIf (cfg.user == "vmagent") {
+    users.users = lib.mkIf (cfg.user == "vmagent") {
       vmagent = {
         group = cfg.group;
         description = "vmagent daemon user";
@@ -79,7 +79,7 @@ in {
       };
     };
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 8429 ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 8429 ];
 
     systemd.services.vmagent = let
       prometheusConfig = settingsFormat.generate "prometheusConfig.yaml" cfg.prometheusConfig;
@@ -93,7 +93,7 @@ in {
         Type = "simple";
         Restart = "on-failure";
         WorkingDirectory = cfg.dataDir;
-        ExecStart = "${cfg.package}/bin/vmagent -remoteWrite.url=${cfg.remoteWriteUrl} -promscrape.config=${prometheusConfig} ${escapeShellArgs cfg.extraArgs}";
+        ExecStart = "${cfg.package}/bin/vmagent -remoteWrite.url=${cfg.remoteWriteUrl} -promscrape.config=${prometheusConfig} ${lib.escapeShellArgs cfg.extraArgs}";
       };
     };
 
