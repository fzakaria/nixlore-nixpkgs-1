From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/53] nixos/services.nats: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:33 +0000
Message-ID: <361256.patch.b531c785f1d5@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/b531c785f1d50437e1739cc5fe81d109e6826910
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nats.nix | 43 ++++++++++------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index 0ab9d9f015c2..85bd1fe7ff53 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.nats;
@@ -32,42 +29,42 @@ in
 
   options = {
     services.nats = {
-      enable = mkEnableOption "NATS messaging system";
+      enable = lib.mkEnableOption "NATS messaging system";
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "nats";
         description = "User account under which NATS runs.";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "nats";
         description = "Group under which NATS runs.";
       };
 
-      serverName = mkOption {
+      serverName = lib.mkOption {
         default = "nats";
         example = "n1-c3";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Name of the NATS server, must be unique if clustered.
         '';
       };
 
-      jetstream = mkEnableOption "JetStream";
+      jetstream = lib.mkEnableOption "JetStream";
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 4222;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           Port on which to listen.
         '';
       };
 
-      dataDir = mkOption {
+      dataDir = lib.mkOption {
         default = "/var/lib/nats";
-        type = types.path;
+        type = lib.types.path;
         description = ''
           The NATS data directory. Only used if JetStream is enabled, for
           storing stream metadata and messages.
@@ -79,10 +76,10 @@ in
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         default = { };
         type = format.type;
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             jetstream = {
               max_mem = "1G";
@@ -101,11 +98,11 @@ in
 
   ### Implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.nats.settings = {
       server_name = cfg.serverName;
       port = cfg.port;
-      jetstream = optionalAttrs cfg.jetstream { store_dir = cfg.dataDir; };
+      jetstream = lib.optionalAttrs cfg.jetstream { store_dir = cfg.dataDir; };
     };
 
     systemd.services.nats = {
@@ -113,8 +110,8 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      serviceConfig = mkMerge [
-        (mkIf (cfg.dataDir == "/var/lib/nats") {
+      serviceConfig = lib.mkMerge [
+        (lib.mkIf (cfg.dataDir == "/var/lib/nats") {
           StateDirectory = "nats";
           StateDirectoryMode = "0750";
         })
@@ -165,7 +162,7 @@ in
       ];
     };
 
-    users.users = mkIf (cfg.user == "nats") {
+    users.users = lib.mkIf (cfg.user == "nats") {
       nats = {
         description = "NATS daemon user";
         isSystemUser = true;
@@ -174,7 +171,7 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "nats") { nats = { }; };
+    users.groups = lib.mkIf (cfg.group == "nats") { nats = { }; };
   };
 
 }
