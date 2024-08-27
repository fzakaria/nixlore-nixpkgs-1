From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/56] nixos/services.icecream.daemon: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:24 +0000
Message-ID: <337780.patch.039bbe4bce39@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/039bbe4bce39993026f5036944ae721ece11ef76
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/icecream/daemon.nix   | 73 +++++++++----------
 1 file changed, 35 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
index 789ff377bbaf..3e271a59aece 100644
--- a/nixos/modules/services/networking/icecream/daemon.nix
+++ b/nixos/modules/services/networking/icecream/daemon.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.icecream.daemon;
 in
@@ -18,48 +15,48 @@ in
 
     services.icecream.daemon = {
 
-      enable = mkEnableOption "Icecream Daemon";
+      enable = lib.mkEnableOption "Icecream Daemon";
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Whether to automatically open receive port in the firewall.
         '';
       };
 
-      openBroadcast = mkOption {
-        type = types.bool;
+      openBroadcast = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Whether to automatically open the firewall for scheduler discovery.
         '';
       };
 
-      cacheLimit = mkOption {
-        type = types.ints.u16;
+      cacheLimit = lib.mkOption {
+        type = lib.types.ints.u16;
         default = 256;
         description = ''
           Maximum size in Megabytes of cache used to store compile environments of compile clients.
         '';
       };
 
-      netName = mkOption {
-        type = types.str;
+      netName = lib.mkOption {
+        type = lib.types.str;
         default = "ICECREAM";
         description = ''
           Network name to connect to. A scheduler with the same name needs to be running.
         '';
       };
 
-      noRemote = mkOption {
-        type = types.bool;
+      noRemote = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Prevent jobs from other nodes being scheduled on this daemon.
         '';
       };
 
-      schedulerHost = mkOption {
-        type = types.nullOr types.str;
+      schedulerHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Explicit scheduler hostname, useful in firewalled environments.
@@ -68,8 +65,8 @@ in
         '';
       };
 
-      maxProcesses = mkOption {
-        type = types.nullOr types.ints.u16;
+      maxProcesses = lib.mkOption {
+        type = lib.types.nullOr lib.types.ints.u16;
         default = null;
         description = ''
           Maximum number of compile jobs started in parallel for this daemon.
@@ -78,16 +75,16 @@ in
         '';
       };
 
-      nice = mkOption {
-        type = types.int;
+      nice = lib.mkOption {
+        type = lib.types.int;
         default = 5;
         description = ''
           The level of niceness to use.
         '';
       };
 
-      hostname = mkOption {
-        type = types.nullOr types.str;
+      hostname = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Hostname of the daemon in the icecream infrastructure.
@@ -96,8 +93,8 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "icecc";
         description = ''
           User to run the icecream daemon as. Set to root to enable receive of
@@ -105,10 +102,10 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "icecream" { };
+      package = lib.mkPackageOption pkgs "icecream" { };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = "Additional command line parameters.";
         example = [ "-v" ];
@@ -118,9 +115,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 10245 ];
-    networking.firewall.allowedUDPPorts = mkIf cfg.openBroadcast [ 8765 ];
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 10245 ];
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openBroadcast [ 8765 ];
 
     systemd.services.icecc-daemon = {
       description = "Icecream compile daemon";
@@ -128,36 +125,36 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = escapeShellArgs (
+        ExecStart = lib.escapeShellArgs (
           [
-            "${getBin cfg.package}/bin/iceccd"
+            "${lib.getBin cfg.package}/bin/iceccd"
             "-b"
             "$STATE_DIRECTORY"
             "-u"
             "icecc"
             (toString cfg.nice)
           ]
-          ++ optionals (cfg.schedulerHost != null) [
+          ++ lib.optionals (cfg.schedulerHost != null) [
             "-s"
             cfg.schedulerHost
           ]
-          ++ optionals (cfg.netName != null) [
+          ++ lib.optionals (cfg.netName != null) [
             "-n"
             cfg.netName
           ]
-          ++ optionals (cfg.cacheLimit != null) [
+          ++ lib.optionals (cfg.cacheLimit != null) [
             "--cache-limit"
             (toString cfg.cacheLimit)
           ]
-          ++ optionals (cfg.maxProcesses != null) [
+          ++ lib.optionals (cfg.maxProcesses != null) [
             "-m"
             (toString cfg.maxProcesses)
           ]
-          ++ optionals (cfg.hostname != null) [
+          ++ lib.optionals (cfg.hostname != null) [
             "-N"
             (cfg.hostname)
           ]
-          ++ optional cfg.noRemote "--no-remote"
+          ++ lib.optional cfg.noRemote "--no-remote"
           ++ cfg.extraArgs
         );
         DynamicUser = true;
