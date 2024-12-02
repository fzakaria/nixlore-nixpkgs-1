From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] nixos/services.teamspeak3: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:14 +0000
Message-ID: <361257.patch.e5b4af659ca2@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/e5b4af659ca2d73ba582a358d39ad00fe1430d5b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/teamspeak3.nix        | 71 +++++++++----------
 1 file changed, 34 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/networking/teamspeak3.nix b/nixos/modules/services/networking/teamspeak3.nix
index 17a0021ae111..f7b3e02fbdfe 100644
--- a/nixos/modules/services/networking/teamspeak3.nix
+++ b/nixos/modules/services/networking/teamspeak3.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   ts3 = pkgs.teamspeak_server;
   cfg = config.services.teamspeak3;
@@ -16,32 +13,32 @@ in
   options = {
 
     services.teamspeak3 = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to run the Teamspeak3 voice communication server daemon.
         '';
       };
 
-      dataDir = mkOption {
-        type = types.path;
+      dataDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/teamspeak3-server";
         description = ''
           Directory to store TS3 database and other state/data files.
         '';
       };
 
-      logPath = mkOption {
-        type = types.path;
+      logPath = lib.mkOption {
+        type = lib.types.path;
         default = "/var/log/teamspeak3-server/";
         description = ''
           Directory to store log files in.
         '';
       };
 
-      voiceIP = mkOption {
-        type = types.nullOr types.str;
+      voiceIP = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "[::]";
         description = ''
@@ -49,16 +46,16 @@ in
         '';
       };
 
-      defaultVoicePort = mkOption {
-        type = types.port;
+      defaultVoicePort = lib.mkOption {
+        type = lib.types.port;
         default = 9987;
         description = ''
           Default UDP port for clients to connect to virtual servers - used for first virtual server, subsequent ones will open on incrementing port numbers by default.
         '';
       };
 
-      fileTransferIP = mkOption {
-        type = types.nullOr types.str;
+      fileTransferIP = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "[::]";
         description = ''
@@ -66,16 +63,16 @@ in
         '';
       };
 
-      fileTransferPort = mkOption {
-        type = types.port;
+      fileTransferPort = lib.mkOption {
+        type = lib.types.port;
         default = 30033;
         description = ''
           TCP port opened for file transfers.
         '';
       };
 
-      queryIP = mkOption {
-        type = types.nullOr types.str;
+      queryIP = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "0.0.0.0";
         description = ''
@@ -83,38 +80,38 @@ in
         '';
       };
 
-      queryPort = mkOption {
-        type = types.port;
+      queryPort = lib.mkOption {
+        type = lib.types.port;
         default = 10011;
         description = ''
           TCP port opened for ServerQuery connections using the raw telnet protocol.
         '';
       };
 
-      querySshPort = mkOption {
-        type = types.port;
+      querySshPort = lib.mkOption {
+        type = lib.types.port;
         default = 10022;
         description = ''
           TCP port opened for ServerQuery connections using the SSH protocol.
         '';
       };
 
-      queryHttpPort = mkOption {
-        type = types.port;
+      queryHttpPort = lib.mkOption {
+        type = lib.types.port;
         default = 10080;
         description = ''
           TCP port opened for ServerQuery connections using the HTTP protocol.
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Open ports in the firewall for the TeamSpeak3 server.";
       };
 
-      openFirewallServerQuery = mkOption {
-        type = types.bool;
+      openFirewallServerQuery = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Open ports in the firewall for the TeamSpeak3 serverquery (administration) system. Requires openFirewall.";
       };
@@ -126,7 +123,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.teamspeak = {
       description = "Teamspeak3 voice communication server daemon";
       group = group;
@@ -143,9 +140,9 @@ in
       "d '${cfg.logPath}' - ${user} ${group} - -"
     ];
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.fileTransferPort ] ++ (map (port:
-        mkIf cfg.openFirewallServerQuery port
+        lib.mkIf cfg.openFirewallServerQuery port
       ) [cfg.queryPort cfg.querySshPort cfg.queryHttpPort]);
       # subsequent vServers will use the incremented voice port, let's just open the next 10
       allowedUDPPortRanges = [ { from = cfg.defaultVoicePort; to = cfg.defaultVoicePort + 10; } ];
@@ -167,11 +164,11 @@ in
             query_port=${toString cfg.queryPort} \
             query_ssh_port=${toString cfg.querySshPort} \
             query_http_port=${toString cfg.queryHttpPort} \
-            ${optionalString (cfg.voiceIP != null) "voice_ip=${cfg.voiceIP}"} \
-            ${optionalString (cfg.fileTransferIP != null) "filetransfer_ip=${cfg.fileTransferIP}"} \
-            ${optionalString (cfg.queryIP != null) "query_ip=${cfg.queryIP}"} \
-            ${optionalString (cfg.queryIP != null) "query_ssh_ip=${cfg.queryIP}"} \
-            ${optionalString (cfg.queryIP != null) "query_http_ip=${cfg.queryIP}"} \
+            ${lib.optionalString (cfg.voiceIP != null) "voice_ip=${cfg.voiceIP}"} \
+            ${lib.optionalString (cfg.fileTransferIP != null) "filetransfer_ip=${cfg.fileTransferIP}"} \
+            ${lib.optionalString (cfg.queryIP != null) "query_ip=${cfg.queryIP}"} \
+            ${lib.optionalString (cfg.queryIP != null) "query_ssh_ip=${cfg.queryIP}"} \
+            ${lib.optionalString (cfg.queryIP != null) "query_http_ip=${cfg.queryIP}"} \
         '';
         WorkingDirectory = cfg.dataDir;
         User = user;
