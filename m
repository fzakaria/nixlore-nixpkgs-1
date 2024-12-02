From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] nixos/services.syncthing: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:10 +0000
Message-ID: <361257.patch.b1f3e16202e9@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/b1f3e16202e9f1021cffef635040eb8a6d4b8cf3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix | 209 +++++++++---------
 1 file changed, 103 insertions(+), 106 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 2d32cf451706..e00183c89cc4 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -1,14 +1,11 @@
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.syncthing;
   opt = options.services.syncthing;
   defaultUser = "syncthing";
   defaultGroup = defaultUser;
   settingsFormat = pkgs.formats.json { };
-  cleanedConfig = converge (filterAttrsRecursive (_: v: v != null && v != {})) cfg.settings;
+  cleanedConfig = lib.converge (lib.filterAttrsRecursive (_: v: v != null && v != {})) cfg.settings;
 
   isUnixGui = (builtins.substring 0 1 cfg.guiAddress) == "/";
 
@@ -25,12 +22,12 @@ let
     else "${cfg.guiAddress}${path}"
     ;
 
-  devices = mapAttrsToList (_: device: device // {
+  devices = lib.mapAttrsToList (_: device: device // {
     deviceID = device.id;
   }) cfg.settings.devices;
 
-  folders = mapAttrsToList (_: folder: folder //
-    throwIf (folder?rescanInterval || folder?watch || folder?watchDelay) ''
+  folders = lib.mapAttrsToList (_: folder: folder //
+    lib.throwIf (folder?rescanInterval || folder?watch || folder?watchDelay) ''
       The options services.syncthing.settings.folders.<name>.{rescanInterval,watch,watchDelay}
       were removed. Please use, respectively, {rescanIntervalS,fsWatcherEnabled,fsWatcherDelayS} instead.
     '' {
@@ -40,7 +37,7 @@ let
       else
         device
     ) folder.devices;
-  }) (filterAttrs (_: folder:
+  }) (lib.filterAttrs (_: folder:
     folder.enable
   ) cfg.settings.folders);
 
@@ -89,7 +86,7 @@ let
   } [
     # Now for each of these attributes, write the curl commands that are
     # identical to both folders and devices.
-    (mapAttrs (conf_type: s:
+    (lib.mapAttrs (conf_type: s:
       # We iterate the `conf` list now, and run a curl -X POST command for each, that
       # should update that device/folder only.
       lib.pipe s.conf [
@@ -147,10 +144,10 @@ in {
   options = {
     services.syncthing = {
 
-      enable = mkEnableOption "Syncthing, a self-hosted open-source alternative to Dropbox and Bittorrent Sync";
+      enable = lib.mkEnableOption "Syncthing, a self-hosted open-source alternative to Dropbox and Bittorrent Sync";
 
-      cert = mkOption {
-        type = types.nullOr types.str;
+      cert = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Path to the `cert.pem` file, which will be copied into Syncthing's
@@ -158,8 +155,8 @@ in {
         '';
       };
 
-      key = mkOption {
-        type = types.nullOr types.str;
+      key = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Path to the `key.pem` file, which will be copied into Syncthing's
@@ -167,8 +164,8 @@ in {
         '';
       };
 
-      overrideDevices = mkOption {
-        type = types.bool;
+      overrideDevices = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to delete the devices which are not configured via the
@@ -178,8 +175,8 @@ in {
         '';
       };
 
-      overrideFolders = mkOption {
-        type = types.bool;
+      overrideFolders = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to delete the folders which are not configured via the
@@ -189,45 +186,45 @@ in {
         '';
       };
 
-      settings = mkOption {
-        type = types.submodule {
+      settings = lib.mkOption {
+        type = lib.types.submodule {
           freeformType = settingsFormat.type;
           options = {
             # global options
-            options = mkOption {
+            options = lib.mkOption {
               default = {};
               description = ''
                 The options element contains all other global configuration options
               '';
-              type = types.submodule ({ name, ... }: {
+              type = lib.types.submodule ({ name, ... }: {
                 freeformType = settingsFormat.type;
                 options = {
-                  localAnnounceEnabled = mkOption {
-                    type = types.nullOr types.bool;
+                  localAnnounceEnabled = lib.mkOption {
+                    type = lib.types.nullOr lib.types.bool;
                     default = null;
                     description = ''
                       Whether to send announcements to the local LAN, also use such announcements to find other devices.
                     '';
                   };
 
-                  localAnnouncePort = mkOption {
-                    type = types.nullOr types.int;
+                  localAnnouncePort = lib.mkOption {
+                    type = lib.types.nullOr lib.types.int;
                     default = null;
                     description = ''
                       The port on which to listen and send IPv4 broadcast announcements to.
                     '';
                   };
 
-                  relaysEnabled = mkOption {
-                    type = types.nullOr types.bool;
+                  relaysEnabled = lib.mkOption {
+                    type = lib.types.nullOr lib.types.bool;
                     default = null;
                     description = ''
                       When true, relays will be connected to and potentially used for device to device connections.
                     '';
                   };
 
-                  urAccepted = mkOption {
-                    type = types.nullOr types.int;
+                  urAccepted = lib.mkOption {
+                    type = lib.types.nullOr lib.types.int;
                     default = null;
                     description = ''
                       Whether the user has accepted to submit anonymous usage data.
@@ -236,16 +233,16 @@ in {
                     '';
                   };
 
-                  limitBandwidthInLan = mkOption {
-                    type = types.nullOr types.bool;
+                  limitBandwidthInLan = lib.mkOption {
+                    type = lib.types.nullOr lib.types.bool;
                     default = null;
                     description = ''
                       Whether to apply bandwidth limits to devices in the same broadcast domain as the local device.
                     '';
                   };
 
-                  maxFolderConcurrency = mkOption {
-                    type = types.nullOr types.int;
+                  maxFolderConcurrency = lib.mkOption {
+                    type = lib.types.nullOr lib.types.int;
                     default = null;
                     description = ''
                       This option controls how many folders may concurrently be in I/O-intensive operations such as syncing or scanning.
@@ -257,7 +254,7 @@ in {
             };
 
             # device settings
-            devices = mkOption {
+            devices = lib.mkOption {
               default = {};
               description = ''
                 Peers/devices which Syncthing should communicate with.
@@ -272,27 +269,27 @@ in {
                   addresses = [ "tcp://192.168.0.10:51820" ];
                 };
               };
-              type = types.attrsOf (types.submodule ({ name, ... }: {
+              type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
                 freeformType = settingsFormat.type;
                 options = {
 
-                  name = mkOption {
-                    type = types.str;
+                  name = lib.mkOption {
+                    type = lib.types.str;
                     default = name;
                     description = ''
                       The name of the device.
                     '';
                   };
 
-                  id = mkOption {
-                    type = types.str;
+                  id = lib.mkOption {
+                    type = lib.types.str;
                     description = ''
                       The device ID. See <https://docs.syncthing.net/dev/device-ids.html>.
                     '';
                   };
 
-                  autoAcceptFolders = mkOption {
-                    type = types.bool;
+                  autoAcceptFolders = lib.mkOption {
+                    type = lib.types.bool;
                     default = false;
                     description = ''
                       Automatically create or share folders that this device advertises at the default path.
@@ -305,7 +302,7 @@ in {
             };
 
             # folder settings
-            folders = mkOption {
+            folders = lib.mkOption {
               default = {};
               description = ''
                 Folders which should be shared by Syncthing.
@@ -314,7 +311,7 @@ in {
                 will be reverted on restart if [overrideFolders](#opt-services.syncthing.overrideFolders)
                 is enabled.
               '';
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 {
                   "/home/user/sync" = {
                     id = "syncme";
@@ -322,12 +319,12 @@ in {
                   };
                 }
               '';
-              type = types.attrsOf (types.submodule ({ name, ... }: {
+              type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
                 freeformType = settingsFormat.type;
                 options = {
 
-                  enable = mkOption {
-                    type = types.bool;
+                  enable = lib.mkOption {
+                    type = lib.types.bool;
                     default = true;
                     description = ''
                       Whether to share this folder.
@@ -336,12 +333,12 @@ in {
                     '';
                   };
 
-                  path = mkOption {
+                  path = lib.mkOption {
                     # TODO for release 23.05: allow relative paths again and set
                     # working directory to cfg.dataDir
-                    type = types.str // {
-                      check = x: types.str.check x && (substring 0 1 x == "/" || substring 0 2 x == "~/");
-                      description = types.str.description + " starting with / or ~/";
+                    type = lib.types.str // {
+                      check = x: lib.types.str.check x && (lib.substring 0 1 x == "/" || lib.substring 0 2 x == "~/");
+                      description = lib.types.str.description + " starting with / or ~/";
                     };
                     default = name;
                     description = ''
@@ -352,24 +349,24 @@ in {
                     '';
                   };
 
-                  id = mkOption {
-                    type = types.str;
+                  id = lib.mkOption {
+                    type = lib.types.str;
                     default = name;
                     description = ''
                       The ID of the folder. Must be the same on all devices.
                     '';
                   };
 
-                  label = mkOption {
-                    type = types.str;
+                  label = lib.mkOption {
+                    type = lib.types.str;
                     default = name;
                     description = ''
                       The label of the folder.
                     '';
                   };
 
-                  type = mkOption {
-                    type = types.enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];
+                  type = lib.mkOption {
+                    type = lib.types.enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];
                     default = "sendreceive";
                     description = ''
                       Controls how the folder is handled by Syncthing.
@@ -377,8 +374,8 @@ in {
                     '';
                   };
 
-                  devices = mkOption {
-                    type = types.listOf types.str;
+                  devices = lib.mkOption {
+                    type = lib.types.listOf lib.types.str;
                     default = [];
                     description = ''
                       The devices this folder should be shared with. Each device must
@@ -386,14 +383,14 @@ in {
                     '';
                   };
 
-                  versioning = mkOption {
+                  versioning = lib.mkOption {
                     default = null;
                     description = ''
                       How to keep changed/deleted files with Syncthing.
                       There are 4 different types of versioning with different parameters.
                       See <https://docs.syncthing.net/users/versioning.html>.
                     '';
-                    example = literalExpression ''
+                    example = lib.literalExpression ''
                       [
                         {
                           versioning = {
@@ -429,10 +426,10 @@ in {
                         }
                       ]
                     '';
-                    type = with types; nullOr (submodule {
+                    type = with lib.types; nullOr (submodule {
                       freeformType = settingsFormat.type;
                       options = {
-                        type = mkOption {
+                        type = lib.mkOption {
                           type = enum [ "external" "simple" "staggered" "trashcan" ];
                           description = ''
                             The type of versioning.
@@ -443,8 +440,8 @@ in {
                     });
                   };
 
-                  copyOwnershipFromParent = mkOption {
-                    type = types.bool;
+                  copyOwnershipFromParent = lib.mkOption {
+                    type = lib.types.bool;
                     default = false;
                     description = ''
                       On Unix systems, tries to copy file/folder ownership from the parent directory (the directory it’s located in).
@@ -491,24 +488,24 @@ in {
         };
       };
 
-      guiAddress = mkOption {
-        type = types.str;
+      guiAddress = lib.mkOption {
+        type = lib.types.str;
         default = "127.0.0.1:8384";
         description = ''
           The address to serve the web interface at.
         '';
       };
 
-      systemService = mkOption {
-        type = types.bool;
+      systemService = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to auto-launch Syncthing as a system service.
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = defaultUser;
         example = "yourUser";
         description = ''
@@ -518,8 +515,8 @@ in {
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = defaultGroup;
         example = "yourGroup";
         description = ''
@@ -528,8 +525,8 @@ in {
         '';
       };
 
-      all_proxy = mkOption {
-        type = with types; nullOr str;
+      all_proxy = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         example = "socks5://address.com:1234";
         description = ''
@@ -540,8 +537,8 @@ in {
         '';
       };
 
-      dataDir = mkOption {
-        type = types.path;
+      dataDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/syncthing";
         example = "/home/yourUser";
         description = ''
@@ -550,14 +547,14 @@ in {
       };
 
       configDir = let
-        cond = versionAtLeast config.system.stateVersion "19.03";
-      in mkOption {
-        type = types.path;
+        cond = lib.versionAtLeast config.system.stateVersion "19.03";
+      in lib.mkOption {
+        type = lib.types.path;
         description = ''
           The path where the settings and keys will exist.
         '';
-        default = cfg.dataDir + optionalString cond "/.config/syncthing";
-        defaultText = literalMD ''
+        default = cfg.dataDir + lib.optionalString cond "/.config/syncthing";
+        defaultText = lib.literalMD ''
           * if `stateVersion >= 19.03`:
 
                 config.${opt.dataDir} + "/.config/syncthing"
@@ -567,17 +564,17 @@ in {
         '';
       };
 
-      databaseDir = mkOption {
-        type = types.path;
+      databaseDir = lib.mkOption {
+        type = lib.types.path;
         description = ''
           The directory containing the database and logs.
         '';
         default = cfg.configDir;
-        defaultText = literalExpression "config.${opt.configDir}";
+        defaultText = lib.literalExpression "config.${opt.configDir}";
       };
 
-      extraFlags = mkOption {
-        type = types.listOf types.str;
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         example = [ "--reset-deltas" ];
         description = ''
@@ -585,8 +582,8 @@ in {
         '';
       };
 
-      openDefaultPorts = mkOption {
-        type = types.bool;
+      openDefaultPorts = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         example = true;
         description = ''
@@ -600,35 +597,35 @@ in {
         '';
       };
 
-      package = mkPackageOption pkgs "syncthing" { };
+      package = lib.mkPackageOption pkgs "syncthing" { };
     };
   };
 
   imports = [
-    (mkRemovedOptionModule [ "services" "syncthing" "useInotify" ] ''
+    (lib.mkRemovedOptionModule [ "services" "syncthing" "useInotify" ] ''
       This option was removed because Syncthing now has the inotify functionality included under the name "fswatcher".
       It can be enabled on a per-folder basis through the web interface.
     '')
-    (mkRenamedOptionModule [ "services" "syncthing" "extraOptions" ] [ "services" "syncthing" "settings" ])
-    (mkRenamedOptionModule [ "services" "syncthing" "folders" ] [ "services" "syncthing" "settings" "folders" ])
-    (mkRenamedOptionModule [ "services" "syncthing" "devices" ] [ "services" "syncthing" "settings" "devices" ])
-    (mkRenamedOptionModule [ "services" "syncthing" "options" ] [ "services" "syncthing" "settings" "options" ])
+    (lib.mkRenamedOptionModule [ "services" "syncthing" "extraOptions" ] [ "services" "syncthing" "settings" ])
+    (lib.mkRenamedOptionModule [ "services" "syncthing" "folders" ] [ "services" "syncthing" "settings" "folders" ])
+    (lib.mkRenamedOptionModule [ "services" "syncthing" "devices" ] [ "services" "syncthing" "settings" "devices" ])
+    (lib.mkRenamedOptionModule [ "services" "syncthing" "options" ] [ "services" "syncthing" "settings" "options" ])
   ] ++ map (o:
-    mkRenamedOptionModule [ "services" "syncthing" "declarative" o ] [ "services" "syncthing" o ]
+    lib.mkRenamedOptionModule [ "services" "syncthing" "declarative" o ] [ "services" "syncthing" o ]
   ) [ "cert" "key" "devices" "folders" "overrideDevices" "overrideFolders" "extraOptions"];
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    networking.firewall = mkIf cfg.openDefaultPorts {
+    networking.firewall = lib.mkIf cfg.openDefaultPorts {
       allowedTCPPorts = [ 22000 ];
       allowedUDPPorts = [ 21027 22000 ];
     };
 
     systemd.packages = [ pkgs.syncthing ];
 
-    users.users = mkIf (cfg.systemService && cfg.user == defaultUser) {
+    users.users = lib.mkIf (cfg.systemService && cfg.user == defaultUser) {
       ${defaultUser} =
         { group = cfg.group;
           home  = cfg.dataDir;
@@ -638,7 +635,7 @@ in {
         };
     };
 
-    users.groups = mkIf (cfg.systemService && cfg.group == defaultGroup) {
+    users.groups = lib.mkIf (cfg.systemService && cfg.group == defaultGroup) {
       ${defaultGroup}.gid =
         config.ids.gids.syncthing;
     };
@@ -646,7 +643,7 @@ in {
     systemd.services = {
       # upstream reference:
       # https://github.com/syncthing/syncthing/blob/main/etc/linux-systemd/system/syncthing%40.service
-      syncthing = mkIf cfg.systemService {
+      syncthing = lib.mkIf cfg.systemService {
         description = "Syncthing service";
         after = [ "network.target" ];
         environment = {
@@ -661,13 +658,13 @@ in {
           RestartForceExitStatus="3 4";
           User = cfg.user;
           Group = cfg.group;
-          ExecStartPre = mkIf (cfg.cert != null || cfg.key != null)
+          ExecStartPre = lib.mkIf (cfg.cert != null || cfg.key != null)
             "+${pkgs.writers.writeBash "syncthing-copy-keys" ''
               install -dm700 -o ${cfg.user} -g ${cfg.group} ${cfg.configDir}
-              ${optionalString (cfg.cert != null) ''
+              ${lib.optionalString (cfg.cert != null) ''
                 install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.cert} ${cfg.configDir}/cert.pem
               ''}
-              ${optionalString (cfg.key != null) ''
+              ${lib.optionalString (cfg.key != null) ''
                 install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.key} ${cfg.configDir}/key.pem
               ''}
             ''}"
@@ -678,7 +675,7 @@ in {
               -gui-address=${if isUnixGui then "unix://" else ""}${cfg.guiAddress} \
               -config=${cfg.configDir} \
               -data=${cfg.databaseDir} \
-              ${escapeShellArgs cfg.extraFlags}
+              ${lib.escapeShellArgs cfg.extraFlags}
           '';
           MemoryDenyWriteExecute = true;
           NoNewPrivileges = true;
@@ -700,7 +697,7 @@ in {
           ];
         };
       };
-      syncthing-init = mkIf (cleanedConfig != {}) {
+      syncthing-init = lib.mkIf (cleanedConfig != {}) {
         description = "Syncthing configuration updater";
         requisite = [ "syncthing.service" ];
         after = [ "syncthing.service" ];
