From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terraria: use config file instead of passing flags
Date: Sat, 25 May 2024 15:05:32 +0000
Message-ID: <314621.patch.bb2c8005c27c@nixpkgs.nixlore.dev>
In-Reply-To: <314621@nixpkgs.nixlore.dev>
References: <314621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314621/commits/bb2c8005c27c58d105d7f0f90dea4167fbac099e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/terraria.nix | 128 +++++++++++++++++-----
 1 file changed, 99 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
index b0726dd5fafe..d25200b0a9cb 100644
--- a/nixos/modules/services/games/terraria.nix
+++ b/nixos/modules/services/games/terraria.nix
@@ -5,30 +5,72 @@
   pkgs,
   ...
 }:
+
 let
   cfg = config.services.terraria;
   opt = options.services.terraria;
+
   worldSizeMap = {
     small = 1;
     medium = 2;
     large = 3;
   };
-  valFlag =
-    name: val:
-    lib.optionalString (val != null) "-${name} \"${lib.escape [ "\\" "\"" ] (toString val)}\"";
-  boolFlag = name: val: lib.optionalString val "-${name}";
-  flags = [
-    (valFlag "port" cfg.port)
-    (valFlag "maxPlayers" cfg.maxPlayers)
-    (valFlag "password" cfg.password)
-    (valFlag "motd" cfg.messageOfTheDay)
-    (valFlag "world" cfg.worldPath)
-    (valFlag "autocreate" (builtins.getAttr cfg.autoCreatedWorldSize worldSizeMap))
-    (valFlag "banlist" cfg.banListPath)
-    (boolFlag "secure" cfg.secure)
-    (boolFlag "noupnp" cfg.noUPnP)
+
+  difficultyMap = {
+    normal = 0;
+    expert = 1;
+    master = 2;
+    journey = 3;
+  };
+
+  mkLineIf =
+    cond: name: val:
+    if (cond && val != null) then "${name}=${toString val}" else "# ${name}=";
+  mkLine = mkLineIf true;
+  mkLineAC = mkLineIf cfg.autocreate.enable;
+  mkTodo = name: "# ${name}= # TODO: add option";
+
+  # Based on https://terraria.wiki.gg/wiki/Server#Server_config_file
+  # Keys should be in the same order as listed on the website
+  configLines = [
+    (mkLine "world" cfg.worldPath)
+    (mkLineAC "autocreate" (builtins.getAttr cfg.autocreate.size worldSizeMap))
+    (mkLineAC "seed" cfg.autocreate.seed)
+    (mkTodo "worldname")
+    (mkLineAC "difficulty" (builtins.getAttr cfg.autocreate.difficulty difficultyMap))
+    (mkLine "maxplayers" cfg.maxPlayers)
+    (mkLine "port" cfg.port)
+    (mkLine "password" cfg.password)
+    (mkLine "motd" cfg.messageOfTheDay)
+    (mkTodo "worldpath")
+    (mkLine "banlist" cfg.banListPath)
+    (mkLine "secure" (if cfg.secure then "1" else "0"))
+    (mkTodo "language")
+    (mkLine "upnp" (if cfg.noUPnP then "0" else "1")) # should probably be inverted in the option name instead
+    (mkTodo "npcstream")
+    (mkTodo "priority")
+    (mkTodo "journeypermission_time_setfrozen")
+    (mkTodo "journeypermission_time_setdawn")
+    (mkTodo "journeypermission_time_setnoon")
+    (mkTodo "journeypermission_time_setdusk")
+    (mkTodo "journeypermission_time_setmidnight")
+    (mkTodo "journeypermission_godmode")
+    (mkTodo "journeypermission_wind_setstrength")
+    (mkTodo "journeypermission_rain_setstrength")
+    (mkTodo "journeypermission_time_setspeed")
+    (mkTodo "journeypermission_rain_setfrozen")
+    (mkTodo "journeypermission_wind_setfrozen")
+    (mkTodo "journeypermission_increaseplacementrange")
+    (mkTodo "journeypermission_setdifficulty")
+    (mkTodo "journeypermission_biomespread_setfrozen")
+    (mkTodo "journeypermission_setspawnrate")
   ];
 
+  configFile = pkgs.writeText "serverconfig.txt" ''
+    # This file was created by the services.terraria NixOS module
+    ${lib.concatStringsSep "\n" configLines}
+  '';
+
   tmuxCmd = "${lib.getExe pkgs.tmux} -S ${lib.escapeShellArg cfg.dataDir}/terraria.sock";
 
   stopScript = pkgs.writeShellScript "terraria-stop" ''
@@ -53,6 +95,13 @@ let
   '';
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "terraria"
+      "autoCreatedWorldSize"
+    ] "Configure services.terraria.autocreate instead")
+  ];
   options = {
     services.terraria = {
       enable = lib.mkOption {
@@ -100,6 +149,40 @@ in
         '';
       };
 
+      autocreate = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Whether to auto-create a world if `worldPath` does not point to an existing world.
+          '';
+        };
+
+        size = lib.mkOption {
+          type = lib.types.enum (lib.attrNames worldSizeMap);
+          default = "medium";
+          description = ''
+            Specifies the size of the auto-created world.
+          '';
+        };
+
+        difficulty = lib.mkOption {
+          type = lib.types.enum (lib.attrNames difficultyMap);
+          default = "normal";
+          description = ''
+            Specifies the difficulty of the auto-created world.
+          '';
+        };
+
+        seed = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = ''
+            Specifies the seed of the auto-created world.
+          '';
+        };
+      };
+
       worldPath = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -110,19 +193,6 @@ in
         '';
       };
 
-      autoCreatedWorldSize = lib.mkOption {
-        type = lib.types.enum [
-          "small"
-          "medium"
-          "large"
-        ];
-        default = "medium";
-        description = ''
-          Specifies the size of the auto-created world if `worldPath` does not
-          point to an existing world.
-        '';
-      };
-
       banListPath = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -181,8 +251,8 @@ in
         Group = "terraria";
         Type = "forking";
         GuessMainPID = true;
-        UMask = 7;
-        ExecStart = "${tmuxCmd} new -d ${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
+        UMask = "007";
+        ExecStart = "${tmuxCmd} new -d ${lib.getExe cfg.package} -config ${configFile}";
         ExecStop = "${stopScript} $MAINPID";
       };
     };
