From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/53] nixos/services.nncp: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:43 +0000
Message-ID: <361256.patch.4a648559d75e@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/4a648559d75e8a593068c0a39dc071b37909829d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nncp.nix | 28 ++++++++++------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
index 5ea42905d86a..2b493f68e94b 100644
--- a/nixos/modules/services/networking/nncp.nix
+++ b/nixos/modules/services/networking/nncp.nix
@@ -4,8 +4,6 @@
   pkgs,
   ...
 }:
-with lib;
-
 let
   nncpCfgFile = "/run/nncp.hjson";
   programCfg = config.programs.nncp;
@@ -20,13 +18,13 @@ in
 
     services.nncp = {
       caller = {
-        enable = mkEnableOption ''
+        enable = lib.mkEnableOption ''
           cron'ed NNCP TCP daemon caller.
           The daemon will take configuration from
           [](#opt-programs.nncp.settings)
         '';
-        extraArgs = mkOption {
-          type = with types; listOf str;
+        extraArgs = lib.mkOption {
+          type = with lib.types; listOf str;
           description = "Extra command-line arguments to pass to caller.";
           default = [ ];
           example = [ "-autotoss" ];
@@ -34,15 +32,15 @@ in
       };
 
       daemon = {
-        enable = mkEnableOption ''
+        enable = lib.mkEnableOption ''
           NNCP TCP synronization daemon.
           The daemon will take configuration from
           [](#opt-programs.nncp.settings)
         '';
         socketActivation = {
-          enable = mkEnableOption "socket activation for nncp-daemon";
-          listenStreams = mkOption {
-            type = with types; listOf str;
+          enable = lib.mkEnableOption "socket activation for nncp-daemon";
+          listenStreams = lib.mkOption {
+            type = with lib.types; listOf str;
             description = ''
               TCP sockets to bind to.
               See [](#opt-systemd.sockets._name_.listenStreams).
@@ -50,8 +48,8 @@ in
             default = [ "5400" ];
           };
         };
-        extraArgs = mkOption {
-          type = with types; listOf str;
+        extraArgs = lib.mkOption {
+          type = with lib.types; listOf str;
           description = "Extra command-line arguments to pass to daemon.";
           default = [ ];
           example = [ "-autotoss" ];
@@ -61,7 +59,7 @@ in
     };
   };
 
-  config = mkIf (programCfg.enable or callerCfg.enable or daemonCfg.enable) {
+  config = lib.mkIf (programCfg.enable or callerCfg.enable or daemonCfg.enable) {
 
     assertions = [
       {
@@ -92,7 +90,7 @@ in
       };
     };
 
-    systemd.services."nncp-daemon" = mkIf daemonCfg.enable {
+    systemd.services."nncp-daemon" = lib.mkIf daemonCfg.enable {
       enable = !daemonCfg.socketActivation.enable;
       description = "NNCP TCP syncronization daemon.";
       documentation = [ "http://www.nncpgo.org/nncp_002ddaemon.html" ];
@@ -106,7 +104,7 @@ in
       };
     };
 
-    systemd.services."nncp-daemon@" = mkIf daemonCfg.socketActivation.enable {
+    systemd.services."nncp-daemon@" = lib.mkIf daemonCfg.socketActivation.enable {
       description = "NNCP TCP syncronization daemon.";
       documentation = [ "http://www.nncpgo.org/nncp_002ddaemon.html" ];
       after = [ "network.target" ];
@@ -120,7 +118,7 @@ in
       };
     };
 
-    systemd.sockets.nncp-daemon = mkIf daemonCfg.socketActivation.enable {
+    systemd.sockets.nncp-daemon = lib.mkIf daemonCfg.socketActivation.enable {
       inherit (daemonCfg.socketActivation) listenStreams;
       description = "socket for NNCP TCP syncronization.";
       conflicts = [ "nncp-daemon.service" ];
