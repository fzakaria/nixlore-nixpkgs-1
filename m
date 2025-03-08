From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/factorio: autoformat files
Date: Sat, 08 Mar 2025 20:13:33 +0000
Message-ID: <388285.patch.36c68494a173@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285/commits/36c68494a173ee5dc5699f157c9e1ffc1f8c8e78
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 63 +++++++++++++-------
 pkgs/by-name/fa/factorio/utils.nix        | 72 +++++++++++++----------
 2 files changed, 81 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 3e89c01dc841..5991a32a0947 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.factorio;
   name = "Factorio";
@@ -36,9 +41,11 @@ let
   } // cfg.extraSettings;
   serverSettingsString = builtins.toJSON (lib.filterAttrsRecursive (n: v: v != null) serverSettings);
   serverSettingsFile = pkgs.writeText "server-settings.json" serverSettingsString;
-  playerListOption = name: list:
-    lib.optionalString (list != [])
-      "--${name}=${pkgs.writeText "${name}.json" (builtins.toJSON list)}";
+  playerListOption =
+    name: list:
+    lib.optionalString (
+      list != [ ]
+    ) "--${name}=${pkgs.writeText "${name}.json" (builtins.toJSON list)}";
   modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat;
 in
 {
@@ -67,8 +74,11 @@ in
         # --use-server-whitelist) so we can't implement that behaviour, so we
         # might as well match theirs.
         type = lib.types.listOf lib.types.str;
-        default = [];
-        example = [ "Rseding91" "Oxyd" ];
+        default = [ ];
+        example = [
+          "Rseding91"
+          "Oxyd"
+        ];
         description = ''
           If non-empty, only these player names are allowed to connect. The game
           will not be able to save any changes made in-game with the /whitelist
@@ -87,7 +97,7 @@ in
 
       admins = lib.mkOption {
         type = lib.types.listOf lib.types.str;
-        default = [];
+        default = [ ];
         example = [ "username" ];
         description = ''
           List of player names which will be admin.
@@ -167,7 +177,7 @@ in
       };
       mods = lib.mkOption {
         type = lib.types.listOf lib.types.package;
-        default = [];
+        default = [ ];
         description = ''
           Mods the server should install and activate.
 
@@ -202,8 +212,10 @@ in
       };
       extraSettings = lib.mkOption {
         type = lib.types.attrs;
-        default = {};
-        example = { max_players = 64; };
+        default = { };
+        example = {
+          max_players = 64;
+        };
         description = ''
           Extra game configuration that will go into server-settings.json
         '';
@@ -288,9 +300,9 @@ in
 
   config = lib.mkIf cfg.enable {
     systemd.services.factorio = {
-      description   = "Factorio headless server";
-      wantedBy      = [ "multi-user.target" ];
-      after         = [ "network.target" ];
+      description = "Factorio headless server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
 
       preStart =
         (toString [
@@ -299,11 +311,15 @@ in
           "${cfg.package}/bin/factorio"
           "--config=${cfg.configFile}"
           "--create=${mkSavePath cfg.saveName}"
-          (lib.optionalString (cfg.mods != []) "--mod-directory=${modDir}")
+          (lib.optionalString (cfg.mods != [ ]) "--mod-directory=${modDir}")
         ])
-        + (lib.optionalString (cfg.extraSettingsFile != null) ("\necho ${lib.strings.escapeShellArg serverSettingsString}"
+        + (lib.optionalString (cfg.extraSettingsFile != null) (
+          ''
+
+            echo ${lib.strings.escapeShellArg serverSettingsString}''
           + " \"$(cat ${cfg.extraSettingsFile})\" | ${lib.getExe pkgs.jq} -s add"
-          + " > ${stateDir}/server-settings.json"));
+          + " > ${stateDir}/server-settings.json"
+        ));
 
       serviceConfig = {
         Restart = "always";
@@ -318,15 +334,13 @@ in
           "--bind=${cfg.bind}"
           (lib.optionalString (!cfg.loadLatestSave) "--start-server=${mkSavePath cfg.saveName}")
           "--server-settings=${
-            if (cfg.extraSettingsFile != null)
-            then "${stateDir}/server-settings.json"
-            else serverSettingsFile
+            if (cfg.extraSettingsFile != null) then "${stateDir}/server-settings.json" else serverSettingsFile
           }"
           (lib.optionalString cfg.loadLatestSave "--start-server-load-latest")
-          (lib.optionalString (cfg.mods != []) "--mod-directory=${modDir}")
+          (lib.optionalString (cfg.mods != [ ]) "--mod-directory=${modDir}")
           (playerListOption "server-adminlist" cfg.admins)
           (playerListOption "server-whitelist" cfg.allowedPlayers)
-          (lib.optionalString (cfg.allowedPlayers != []) "--use-server-whitelist")
+          (lib.optionalString (cfg.allowedPlayers != [ ]) "--use-server-whitelist")
         ];
 
         # Sandboxing
@@ -338,7 +352,12 @@ in
         ProtectControlGroups = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
-        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" ];
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
         RestrictRealtime = true;
         RestrictNamespaces = true;
         MemoryDenyWriteExecute = true;
diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index b68cc921996e..89965a59540b 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -14,49 +14,57 @@ let
     ;
 in
 {
-  mkModDirDrv = mods: modsDatFile: # a list of mod derivations
+  mkModDirDrv =
+    mods: modsDatFile: # a list of mod derivations
     let
-      recursiveDeps = modDrv: [modDrv] ++ map recursiveDeps modDrv.deps;
+      recursiveDeps = modDrv: [ modDrv ] ++ map recursiveDeps modDrv.deps;
       modDrvs = unique (flatten (map recursiveDeps mods));
     in
     stdenv.mkDerivation {
       name = "factorio-mod-directory";
 
       preferLocalBuild = true;
-      buildCommand = ''
-        mkdir -p $out
-        for modDrv in ${toString modDrvs}; do
-          # NB: there will only ever be a single zip file in each mod derivation's output dir
-          ln -s $modDrv/*.zip $out
-        done
-      '' + (optionalString (modsDatFile != null) ''
-       cp ${modsDatFile} $out/mod-settings.dat
-      '');
+      buildCommand =
+        ''
+          mkdir -p $out
+          for modDrv in ${toString modDrvs}; do
+            # NB: there will only ever be a single zip file in each mod derivation's output dir
+            ln -s $modDrv/*.zip $out
+          done
+        ''
+        + (optionalString (modsDatFile != null) ''
+          cp ${modsDatFile} $out/mod-settings.dat
+        '');
     };
 
-    modDrv = { allRecommendedMods, allOptionalMods }:
-      { src
-      , name ? null
-      , deps ? []
-      , optionalDeps ? []
-      , recommendedDeps ? []
-      }: stdenv.mkDerivation {
+  modDrv =
+    { allRecommendedMods, allOptionalMods }:
+    {
+      src,
+      name ? null,
+      deps ? [ ],
+      optionalDeps ? [ ],
+      recommendedDeps ? [ ],
+    }:
+    stdenv.mkDerivation {
 
-        inherit src;
+      inherit src;
 
-        # Use the name of the zip, but endstrip ".zip" and possibly the querystring that gets left in by fetchurl
-        name = replaceStrings ["_"] ["-"] (if name != null then name else removeSuffix ".zip" (head (splitString "?" src.name)));
+      # Use the name of the zip, but endstrip ".zip" and possibly the querystring that gets left in by fetchurl
+      name = replaceStrings [ "_" ] [ "-" ] (
+        if name != null then name else removeSuffix ".zip" (head (splitString "?" src.name))
+      );
 
-        deps = deps ++ optionals allOptionalMods optionalDeps
-                    ++ optionals allRecommendedMods recommendedDeps;
+      deps =
+        deps ++ optionals allOptionalMods optionalDeps ++ optionals allRecommendedMods recommendedDeps;
 
-        preferLocalBuild = true;
-        buildCommand = ''
-          mkdir -p $out
-          srcBase=$(basename $src)
-          srcBase=''${srcBase#*-}  # strip nix hash
-          srcBase=''${srcBase%\?*} # strip querystring leftover from fetchurl
-          cp $src $out/$srcBase
-        '';
-      };
+      preferLocalBuild = true;
+      buildCommand = ''
+        mkdir -p $out
+        srcBase=$(basename $src)
+        srcBase=''${srcBase#*-}  # strip nix hash
+        srcBase=''${srcBase%\?*} # strip querystring leftover from fetchurl
+        cp $src $out/$srcBase
+      '';
+    };
 }
