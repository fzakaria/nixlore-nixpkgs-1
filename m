From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/56] nixos/services.icecream.scheduler: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:25 +0000
Message-ID: <337780.patch.a581660d44fc@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/a581660d44fcf6bcfeb4e3a0c9aa97bc145f9d49
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/icecream/scheduler.nix         | 47 +++++++++----------
 1 file changed, 22 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/icecream/scheduler.nix b/nixos/modules/services/networking/icecream/scheduler.nix
index 69548f013a84..4c9074777905 100644
--- a/nixos/modules/services/networking/icecream/scheduler.nix
+++ b/nixos/modules/services/networking/icecream/scheduler.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.icecream.scheduler;
 in
@@ -17,10 +14,10 @@ in
   options = {
 
     services.icecream.scheduler = {
-      enable = mkEnableOption "Icecream Scheduler";
+      enable = lib.mkEnableOption "Icecream Scheduler";
 
-      netName = mkOption {
-        type = types.nullOr types.str;
+      netName = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Network name for the icecream scheduler.
@@ -29,41 +26,41 @@ in
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8765;
         description = ''
           Server port to listen for icecream daemon requests.
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Whether to automatically open the daemon port in the firewall.
         '';
       };
 
-      openTelnet = mkOption {
-        type = types.bool;
+      openTelnet = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the telnet TCP port on 8766.
         '';
       };
 
-      persistentClientConnection = mkOption {
-        type = types.bool;
+      persistentClientConnection = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to prevent clients from connecting to a better scheduler.
         '';
       };
 
-      package = mkPackageOption pkgs "icecream" { };
+      package = lib.mkPackageOption pkgs "icecream" { };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = "Additional command line parameters";
         example = [ "-v" ];
@@ -73,10 +70,10 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = mkMerge [
-      (mkIf cfg.openFirewall [ cfg.port ])
-      (mkIf cfg.openTelnet [ 8766 ])
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkMerge [
+      (lib.mkIf cfg.openFirewall [ cfg.port ])
+      (lib.mkIf cfg.openTelnet [ 8766 ])
     ];
 
     systemd.services.icecc-scheduler = {
@@ -85,17 +82,17 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = escapeShellArgs (
+        ExecStart = lib.escapeShellArgs (
           [
-            "${getBin cfg.package}/bin/icecc-scheduler"
+            "${lib.getBin cfg.package}/bin/icecc-scheduler"
             "-p"
             (toString cfg.port)
           ]
-          ++ optionals (cfg.netName != null) [
+          ++ lib.optionals (cfg.netName != null) [
             "-n"
             (toString cfg.netName)
           ]
-          ++ optional cfg.persistentClientConnection "-r"
+          ++ lib.optional cfg.persistentClientConnection "-r"
           ++ cfg.extraArgs
         );
 
