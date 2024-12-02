From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/48] nixos/services.resilio: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:44 +0000
Message-ID: <361257.patch.710544428c63@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/710544428c63e0c543116c748cceef606220dfe4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/resilio.nix | 89 +++++++++----------
 1 file changed, 43 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/networking/resilio.nix b/nixos/modules/services/networking/resilio.nix
index cae788a6c018..f55c4946cc77 100644
--- a/nixos/modules/services/networking/resilio.nix
+++ b/nixos/modules/services/networking/resilio.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.resilio;
 
@@ -27,13 +24,13 @@ let
     download_limit = cfg.downloadLimit;
     upload_limit = cfg.uploadLimit;
     lan_encrypt_data = cfg.encryptLAN;
-  } // optionalAttrs (cfg.directoryRoot != "") { directory_root = cfg.directoryRoot; }
-    // optionalAttrs cfg.enableWebUI {
+  } // lib.optionalAttrs (cfg.directoryRoot != "") { directory_root = cfg.directoryRoot; }
+    // lib.optionalAttrs cfg.enableWebUI {
     webui = { listen = "${cfg.httpListenAddr}:${toString cfg.httpListenPort}"; } //
-      (optionalAttrs (cfg.httpLogin != "") { login = cfg.httpLogin; }) //
-      (optionalAttrs (cfg.httpPass != "") { password = cfg.httpPass; }) //
-      (optionalAttrs (cfg.apiKey != "") { api_key = cfg.apiKey; });
-  } // optionalAttrs (sharedFoldersRecord != []) {
+      (lib.optionalAttrs (cfg.httpLogin != "") { login = cfg.httpLogin; }) //
+      (lib.optionalAttrs (cfg.httpPass != "") { password = cfg.httpPass; }) //
+      (lib.optionalAttrs (cfg.apiKey != "") { api_key = cfg.apiKey; });
+  } // lib.optionalAttrs (sharedFoldersRecord != []) {
     shared_folders = sharedFoldersRecord;
   }));
 
@@ -71,8 +68,8 @@ in
 {
   options = {
     services.resilio = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If enabled, start the Resilio Sync daemon. Once enabled, you can
@@ -81,20 +78,20 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "resilio-sync" { };
+      package = lib.mkPackageOption pkgs "resilio-sync" { };
 
-      deviceName = mkOption {
-        type = types.str;
+      deviceName = lib.mkOption {
+        type = lib.types.str;
         example = "Voltron";
         default = config.networking.hostName;
-        defaultText = literalExpression "config.networking.hostName";
+        defaultText = lib.literalExpression "config.networking.hostName";
         description = ''
           Name of the Resilio Sync device.
         '';
       };
 
-      listeningPort = mkOption {
-        type = types.int;
+      listeningPort = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         example = 44444;
         description = ''
@@ -102,8 +99,8 @@ in
         '';
       };
 
-      checkForUpdates = mkOption {
-        type = types.bool;
+      checkForUpdates = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Determines whether to check for updates and alert the user
@@ -111,16 +108,16 @@ in
         '';
       };
 
-      useUpnp = mkOption {
-        type = types.bool;
+      useUpnp = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Use Universal Plug-n-Play (UPnP)
         '';
       };
 
-      downloadLimit = mkOption {
-        type = types.int;
+      downloadLimit = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         example = 1024;
         description = ''
@@ -128,8 +125,8 @@ in
         '';
       };
 
-      uploadLimit = mkOption {
-        type = types.int;
+      uploadLimit = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         example = 1024;
         description = ''
@@ -137,8 +134,8 @@ in
         '';
       };
 
-      httpListenAddr = mkOption {
-        type = types.str;
+      httpListenAddr = lib.mkOption {
+        type = lib.types.str;
         default = "[::1]";
         example = "0.0.0.0";
         description = ''
@@ -146,16 +143,16 @@ in
         '';
       };
 
-      httpListenPort = mkOption {
-        type = types.int;
+      httpListenPort = lib.mkOption {
+        type = lib.types.int;
         default = 9000;
         description = ''
           HTTP port to bind on.
         '';
       };
 
-      httpLogin = mkOption {
-        type = types.str;
+      httpLogin = lib.mkOption {
+        type = lib.types.str;
         example = "allyourbase";
         default = "";
         description = ''
@@ -163,8 +160,8 @@ in
         '';
       };
 
-      httpPass = mkOption {
-        type = types.str;
+      httpPass = lib.mkOption {
+        type = lib.types.str;
         example = "arebelongtous";
         default = "";
         description = ''
@@ -172,14 +169,14 @@ in
         '';
       };
 
-      encryptLAN = mkOption {
-        type = types.bool;
+      encryptLAN = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Encrypt LAN data.";
       };
 
-      enableWebUI = mkOption {
-        type = types.bool;
+      enableWebUI = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable Web UI for administration. Bound to the specified
@@ -188,8 +185,8 @@ in
           '';
       };
 
-      storagePath = mkOption {
-        type = types.path;
+      storagePath = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/resilio-sync/";
         description = ''
           Where BitTorrent Sync will store it's database files (containing
@@ -198,22 +195,22 @@ in
         '';
       };
 
-      apiKey = mkOption {
-        type = types.str;
+      apiKey = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = "API key, which enables the developer API.";
       };
 
-      directoryRoot = mkOption {
-        type = types.str;
+      directoryRoot = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = "/media";
         description = "Default directory to add folders in the web UI.";
       };
 
-      sharedFolders = mkOption {
+      sharedFolders = lib.mkOption {
         default = [];
-        type = types.listOf (types.attrsOf types.anything);
+        type = lib.types.listOf (lib.types.attrsOf lib.types.anything);
         example =
           [ { secretFile     = "/run/resilio-secret";
               directory      = "/home/user/sync_test";
@@ -251,7 +248,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions =
       [ { assertion = cfg.deviceName != "";
           message   = "Device name cannot be empty.";
