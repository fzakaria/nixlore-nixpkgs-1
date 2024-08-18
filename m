From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos/services.grafana_reporter: remove `with lib;`
Date: Sun, 18 Aug 2024 14:43:16 +0000
Message-ID: <335623.patch.8f9336460b3c@nixpkgs.nixlore.dev>
In-Reply-To: <335623@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623/commits/8f9336460b3cbfdb0859919fc73cb8c8ff40a1c2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/grafana-reporter.nix  | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana-reporter.nix b/nixos/modules/services/monitoring/grafana-reporter.nix
index 528041cab37a..91725206ea12 100644
--- a/nixos/modules/services/monitoring/grafana-reporter.nix
+++ b/nixos/modules/services/monitoring/grafana-reporter.nix
@@ -1,53 +1,50 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.grafana_reporter;
 
 in {
   options.services.grafana_reporter = {
-    enable = mkEnableOption "grafana_reporter";
+    enable = lib.mkEnableOption "grafana_reporter";
 
     grafana = {
-      protocol = mkOption {
+      protocol = lib.mkOption {
         description = "Grafana protocol.";
         default = "http";
-        type = types.enum ["http" "https"];
+        type = lib.types.enum ["http" "https"];
       };
-      addr = mkOption {
+      addr = lib.mkOption {
         description = "Grafana address.";
         default = "127.0.0.1";
-        type = types.str;
+        type = lib.types.str;
       };
-      port = mkOption {
+      port = lib.mkOption {
         description = "Grafana port.";
         default = 3000;
-        type = types.port;
+        type = lib.types.port;
       };
 
     };
-    addr = mkOption {
+    addr = lib.mkOption {
       description = "Listening address.";
       default = "127.0.0.1";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    port = mkOption {
+    port = lib.mkOption {
       description = "Listening port.";
       default = 8686;
-      type = types.port;
+      type = lib.types.port;
     };
 
-    templateDir = mkOption {
+    templateDir = lib.mkOption {
       description = "Optional template directory to use custom tex templates";
       default = pkgs.grafana_reporter;
-      defaultText = literalExpression "pkgs.grafana_reporter";
-      type = types.either types.str types.path;
+      defaultText = lib.literalExpression "pkgs.grafana_reporter";
+      type = lib.types.either lib.types.str lib.types.path;
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.grafana_reporter = {
       description = "Grafana Reporter Service Daemon";
       wantedBy = ["multi-user.target"];
