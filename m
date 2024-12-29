From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/47] nixos/services.galene: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:35 +0000
Message-ID: <369234.patch.a4f0d70ef416@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/a4f0d70ef416a6919b7439db53d747f9bd480982
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/galene.nix | 86 +++++++++++-----------
 1 file changed, 42 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
index aec180702abc..2e2a75857dae 100644
--- a/nixos/modules/services/web-apps/galene.nix
+++ b/nixos/modules/services/web-apps/galene.nix
@@ -1,6 +1,4 @@
 { config, lib, options, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.galene;
   opt = options.services.galene;
@@ -12,11 +10,11 @@ in
 {
   options = {
     services.galene = {
-      enable = mkEnableOption "Galene Service";
+      enable = lib.mkEnableOption "Galene Service";
 
-      stateDir = mkOption {
+      stateDir = lib.mkOption {
         default = defaultstateDir;
-        type = types.str;
+        type = lib.types.str;
         description = ''
           The directory where Galene stores its internal state. If left as the default
           value this directory will automatically be created before the Galene server
@@ -25,20 +23,20 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "galene";
         description = "User account under which galene runs.";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "galene";
         description = "Group under which galene runs.";
       };
 
-      insecure = mkOption {
-        type = types.bool;
+      insecure = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether Galene should listen in http or in https. If left as the default
@@ -46,8 +44,8 @@ in
         '';
       };
 
-      certFile = mkOption {
-        type = types.nullOr types.str;
+      certFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "/path/to/your/cert.pem";
         description = ''
@@ -56,8 +54,8 @@ in
         '';
       };
 
-      keyFile = mkOption {
-        type = types.nullOr types.str;
+      keyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "/path/to/your/key.pem";
         description = ''
@@ -66,62 +64,62 @@ in
         '';
       };
 
-      httpAddress = mkOption {
-        type = types.str;
+      httpAddress = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = "HTTP listen address for galene.";
       };
 
-      httpPort = mkOption {
-        type = types.port;
+      httpPort = lib.mkOption {
+        type = lib.types.port;
         default = 8443;
         description = "HTTP listen port.";
       };
 
-      turnAddress = mkOption {
-        type = types.str;
+      turnAddress = lib.mkOption {
+        type = lib.types.str;
         default = "auto";
         example = "127.0.0.1:1194";
         description = "Built-in TURN server listen address and port. Set to \"\" to disable.";
       };
 
-      staticDir = mkOption {
-        type = types.str;
+      staticDir = lib.mkOption {
+        type = lib.types.str;
         default = "${cfg.package.static}/static";
-        defaultText = literalExpression ''"''${package.static}/static"'';
+        defaultText = lib.literalExpression ''"''${package.static}/static"'';
         example = "/var/lib/galene/static";
         description = "Web server directory.";
       };
 
-      recordingsDir = mkOption {
-        type = types.str;
+      recordingsDir = lib.mkOption {
+        type = lib.types.str;
         default = defaultrecordingsDir;
-        defaultText = literalExpression ''"''${config.${opt.stateDir}}/recordings"'';
+        defaultText = lib.literalExpression ''"''${config.${opt.stateDir}}/recordings"'';
         example = "/var/lib/galene/recordings";
         description = "Recordings directory.";
       };
 
-      dataDir = mkOption {
-        type = types.str;
+      dataDir = lib.mkOption {
+        type = lib.types.str;
         default = defaultdataDir;
-        defaultText = literalExpression ''"''${config.${opt.stateDir}}/data"'';
+        defaultText = lib.literalExpression ''"''${config.${opt.stateDir}}/data"'';
         example = "/var/lib/galene/data";
         description = "Data directory.";
       };
 
-      groupsDir = mkOption {
-        type = types.str;
+      groupsDir = lib.mkOption {
+        type = lib.types.str;
         default = defaultgroupsDir;
-        defaultText = literalExpression ''"''${config.${opt.stateDir}}/groups"'';
+        defaultText = lib.literalExpression ''"''${config.${opt.stateDir}}/groups"'';
         example = "/var/lib/galene/groups";
         description = "Web server directory.";
       };
 
-      package = mkPackageOption pkgs "galene" { };
+      package = lib.mkPackageOption pkgs "galene" { };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.insecure || (cfg.certFile != null && cfg.keyFile != null);
@@ -138,20 +136,20 @@ in
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
-        ${optionalString (cfg.insecure != true) ''
+        ${lib.optionalString (cfg.insecure != true) ''
            install -m 700 -o '${cfg.user}' -g '${cfg.group}' ${cfg.certFile} ${cfg.dataDir}/cert.pem
            install -m 700 -o '${cfg.user}' -g '${cfg.group}' ${cfg.keyFile} ${cfg.dataDir}/key.pem
         ''}
       '';
 
-      serviceConfig = mkMerge [
+      serviceConfig = lib.mkMerge [
         {
           Type = "simple";
           User = cfg.user;
           Group = cfg.group;
           WorkingDirectory = cfg.stateDir;
           ExecStart = ''${cfg.package}/bin/galene \
-          ${optionalString (cfg.insecure) "-insecure"} \
+          ${lib.optionalString (cfg.insecure) "-insecure"} \
           -http ${cfg.httpAddress}:${cfg.httpPort} \
           -turn ${cfg.turnAddress} \
           -data ${cfg.dataDir} \
@@ -162,10 +160,10 @@ in
           # Upstream Requirements
           LimitNOFILE = 65536;
           StateDirectory = [ ] ++
-            optional (cfg.stateDir == defaultstateDir) "galene" ++
-            optional (cfg.dataDir == defaultdataDir) "galene/data" ++
-            optional (cfg.groupsDir == defaultgroupsDir) "galene/groups" ++
-            optional (cfg.recordingsDir == defaultrecordingsDir) "galene/recordings";
+            lib.optional (cfg.stateDir == defaultstateDir) "galene" ++
+            lib.optional (cfg.dataDir == defaultdataDir) "galene/data" ++
+            lib.optional (cfg.groupsDir == defaultgroupsDir) "galene/groups" ++
+            lib.optional (cfg.recordingsDir == defaultrecordingsDir) "galene/recordings";
 
           # Hardening
           CapabilityBoundingSet = [ "" ];
@@ -199,7 +197,7 @@ in
       ];
     };
 
-    users.users = mkIf (cfg.user == "galene")
+    users.users = lib.mkIf (cfg.user == "galene")
       {
         galene = {
           description = "galene Service";
@@ -208,7 +206,7 @@ in
         };
       };
 
-    users.groups = mkIf (cfg.group == "galene") {
+    users.groups = lib.mkIf (cfg.group == "galene") {
       galene = { };
     };
   };
