From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/53] nixos/services.sftpgo: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:24 +0000
Message-ID: <337799.patch.cdfeec8b0767@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/cdfeec8b076778c304b5b1242bf9869b74c6ddd3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/sftpgo.nix | 103 ++++++++++-----------
 1 file changed, 50 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
index 2a76ccc17977..9df64f9b3e81 100644
--- a/nixos/modules/services/web-apps/sftpgo.nix
+++ b/nixos/modules/services/web-apps/sftpgo.nix
@@ -6,16 +6,13 @@
   utils,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.sftpgo;
   defaultUser = "sftpgo";
   settingsFormat = pkgs.formats.json { };
   configFile = settingsFormat.generate "sftpgo.json" cfg.settings;
-  hasPrivilegedPorts = any (port: port > 0 && port < 1024) (
-    catAttrs "port" (
+  hasPrivilegedPorts = lib.any (port: port > 0 && port < 1024) (
+    lib.catAttrs "port" (
       cfg.settings.httpd.bindings
       ++ cfg.settings.ftpd.bindings
       ++ cfg.settings.sftpd.bindings
@@ -25,16 +22,16 @@ let
 in
 {
   options.services.sftpgo = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = "sftpgo";
     };
 
-    package = mkPackageOption pkgs "sftpgo" { };
+    package = lib.mkPackageOption pkgs "sftpgo" { };
 
-    extraArgs = mkOption {
-      type = with types; listOf str;
+    extraArgs = lib.mkOption {
+      type = with lib.types; listOf str;
       default = [ ];
       description = ''
         Additional command line arguments to pass to the sftpgo daemon.
@@ -45,41 +42,41 @@ in
       ];
     };
 
-    dataDir = mkOption {
-      type = types.path;
+    dataDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/sftpgo";
       description = ''
         The directory where SFTPGo stores its data files.
       '';
     };
 
-    extraReadWriteDirs = mkOption {
-      type = types.listOf types.path;
+    extraReadWriteDirs = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
       default = [ ];
       description = ''
         Extra directories where SFTPGo is allowed to write to.
       '';
     };
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       description = ''
         User account name under which SFTPGo runs.
       '';
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       description = ''
         Group name under which SFTPGo runs.
       '';
     };
 
-    loadDataFile = mkOption {
+    loadDataFile = lib.mkOption {
       default = null;
-      type = with types; nullOr path;
+      type = with lib.types; nullOr path;
       description = ''
         Path to a json file containing users and folders to load (or update) on startup.
         Check the [documentation](https://sftpgo.github.io/latest/config-file/)
@@ -87,7 +84,7 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       default = { };
       description = ''
         The primary sftpgo configuration. See the
@@ -95,11 +92,11 @@ in
         for possible values.
       '';
       type =
-        with types;
+        with lib.types;
         submodule {
           freeformType = settingsFormat.type;
           options = {
-            httpd.bindings = mkOption {
+            httpd.bindings = lib.mkOption {
               default = [ ];
               description = ''
                 Configure listen addresses and ports for httpd.
@@ -108,7 +105,7 @@ in
                 types.submodule {
                   freeformType = settingsFormat.type;
                   options = {
-                    address = mkOption {
+                    address = lib.mkOption {
                       type = types.str;
                       default = "127.0.0.1";
                       description = ''
@@ -117,7 +114,7 @@ in
                       '';
                     };
 
-                    port = mkOption {
+                    port = lib.mkOption {
                       type = types.port;
                       default = 8080;
                       description = ''
@@ -127,7 +124,7 @@ in
                       '';
                     };
 
-                    enable_web_admin = mkOption {
+                    enable_web_admin = lib.mkOption {
                       type = types.bool;
                       default = true;
                       description = ''
@@ -135,7 +132,7 @@ in
                       '';
                     };
 
-                    enable_web_client = mkOption {
+                    enable_web_client = lib.mkOption {
                       type = types.bool;
                       default = true;
                       description = ''
@@ -147,7 +144,7 @@ in
               );
             };
 
-            ftpd.bindings = mkOption {
+            ftpd.bindings = lib.mkOption {
               default = [ ];
               description = ''
                 Configure listen addresses and ports for ftpd.
@@ -156,7 +153,7 @@ in
                 types.submodule {
                   freeformType = settingsFormat.type;
                   options = {
-                    address = mkOption {
+                    address = lib.mkOption {
                       type = types.str;
                       default = "127.0.0.1";
                       description = ''
@@ -165,7 +162,7 @@ in
                       '';
                     };
 
-                    port = mkOption {
+                    port = lib.mkOption {
                       type = types.port;
                       default = 0;
                       description = ''
@@ -179,7 +176,7 @@ in
               );
             };
 
-            sftpd.bindings = mkOption {
+            sftpd.bindings = lib.mkOption {
               default = [ ];
               description = ''
                 Configure listen addresses and ports for sftpd.
@@ -188,7 +185,7 @@ in
                 types.submodule {
                   freeformType = settingsFormat.type;
                   options = {
-                    address = mkOption {
+                    address = lib.mkOption {
                       type = types.str;
                       default = "127.0.0.1";
                       description = ''
@@ -197,7 +194,7 @@ in
                       '';
                     };
 
-                    port = mkOption {
+                    port = lib.mkOption {
                       type = types.port;
                       default = 0;
                       description = ''
@@ -211,7 +208,7 @@ in
               );
             };
 
-            webdavd.bindings = mkOption {
+            webdavd.bindings = lib.mkOption {
               default = [ ];
               description = ''
                 Configure listen addresses and ports for webdavd.
@@ -220,7 +217,7 @@ in
                 types.submodule {
                   freeformType = settingsFormat.type;
                   options = {
-                    address = mkOption {
+                    address = lib.mkOption {
                       type = types.str;
                       default = "127.0.0.1";
                       description = ''
@@ -229,7 +226,7 @@ in
                       '';
                     };
 
-                    port = mkOption {
+                    port = lib.mkOption {
                       type = types.port;
                       default = 0;
                       description = ''
@@ -243,7 +240,7 @@ in
               );
             };
 
-            smtp = mkOption {
+            smtp = lib.mkOption {
               default = { };
               description = ''
                 SMTP configuration section.
@@ -251,7 +248,7 @@ in
               type = types.submodule {
                 freeformType = settingsFormat.type;
                 options = {
-                  host = mkOption {
+                  host = lib.mkOption {
                     type = types.str;
                     default = "";
                     description = ''
@@ -259,13 +256,13 @@ in
                     '';
                   };
 
-                  port = mkOption {
+                  port = lib.mkOption {
                     type = types.port;
                     default = 465;
                     description = "Port of the SMTP Server.";
                   };
 
-                  encryption = mkOption {
+                  encryption = lib.mkOption {
                     type = types.enum [
                       0
                       1
@@ -280,7 +277,7 @@ in
                     '';
                   };
 
-                  auth_type = mkOption {
+                  auth_type = lib.mkOption {
                     type = types.enum [
                       0
                       1
@@ -294,13 +291,13 @@ in
                     '';
                   };
 
-                  user = mkOption {
+                  user = lib.mkOption {
                     type = types.str;
                     default = "sftpgo";
                     description = "SMTP username.";
                   };
 
-                  from = mkOption {
+                  from = lib.mkOption {
                     type = types.str;
                     default = "SFTPGo <sftpgo@example.com>";
                     description = ''
@@ -315,9 +312,9 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.sftpgo.settings = (
-      mapAttrs (name: mkDefault) {
+      lib.mapAttrs (name: lib.mkDefault) {
         ftpd.bindings = [ { port = 0; } ];
         httpd.bindings = [ { port = 0; } ];
         sftpd.bindings = [ { port = 0; } ];
@@ -329,7 +326,7 @@ in
       }
     );
 
-    users = optionalAttrs (cfg.user == defaultUser) {
+    users = lib.optionalAttrs (cfg.user == defaultUser) {
       users = {
         ${defaultUser} = {
           description = "SFTPGo system user";
@@ -352,12 +349,12 @@ in
       wantedBy = [ "multi-user.target" ];
 
       environment = {
-        SFTPGO_CONFIG_FILE = mkDefault configFile;
-        SFTPGO_LOG_FILE_PATH = mkDefault ""; # log to journal
-        SFTPGO_LOADDATA_FROM = mkIf (cfg.loadDataFile != null) cfg.loadDataFile;
+        SFTPGO_CONFIG_FILE = lib.mkDefault configFile;
+        SFTPGO_LOG_FILE_PATH = lib.mkDefault ""; # log to journal
+        SFTPGO_LOADDATA_FROM = lib.mkIf (cfg.loadDataFile != null) cfg.loadDataFile;
       };
 
-      serviceConfig = mkMerge [
+      serviceConfig = lib.mkMerge [
         ({
           Type = "simple";
           User = cfg.user;
@@ -370,7 +367,7 @@ in
           ExecReload = "${pkgs.util-linux}/bin/kill -s HUP $MAINPID";
 
           # Service hardening
-          CapabilityBoundingSet = [ (optionalString hasPrivilegedPorts "CAP_NET_BIND_SERVICE") ];
+          CapabilityBoundingSet = [ (lib.optionalString hasPrivilegedPorts "CAP_NET_BIND_SERVICE") ];
           DevicePolicy = "closed";
           LockPersonality = true;
           NoNewPrivileges = true;
@@ -398,10 +395,10 @@ in
           ];
           UMask = "0077";
         })
-        (mkIf hasPrivilegedPorts {
+        (lib.mkIf hasPrivilegedPorts {
           AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         })
-        (mkIf (cfg.dataDir == options.services.sftpgo.dataDir.default) {
+        (lib.mkIf (cfg.dataDir == options.services.sftpgo.dataDir.default) {
           StateDirectory = baseNameOf cfg.dataDir;
         })
       ];
