From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/factorio: create mod-list.json
Date: Sat, 08 Mar 2025 20:13:34 +0000
Message-ID: <388285.patch.f2ebf6187de3@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285/commits/f2ebf6187de382bda14f0ac69a9a6f89c7ad1c1c
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 43 ++++++++++++++++++++++-
 pkgs/by-name/fa/factorio/utils.nix        | 20 +++++++++--
 2 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 5991a32a0947..71b8a66f3c1c 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -46,7 +46,24 @@ let
     lib.optionalString (
       list != [ ]
     ) "--${name}=${pkgs.writeText "${name}.json" (builtins.toJSON list)}";
-  modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat;
+  modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat [
+    {
+      "name" = "base";
+      "enabled" = true;
+    }
+    {
+      "name" = "elevated-rails";
+      "enabled" = cfg.internalMods.elevatedRails;
+    }
+    {
+      "name" = "quality";
+      "enabled" = cfg.internalMods.quality;
+    }
+    {
+      "name" = "space-age";
+      "enabled" = cfg.internalMods.spaceAge;
+    }
+  ];
 in
 {
   options = {
@@ -196,6 +213,30 @@ in
           format](https://wiki.factorio.com/Mod_settings_file_format).
         '';
       };
+      internalMods.spaceAge = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable `Space Age` mod.
+          Requires Space Age expansion pack to join a server with this enabled.
+        '';
+      };
+      internalMods.quality = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable `Quality` mod.
+          Requires Space Age expansion pack to join a server with this enabled.
+        '';
+      };
+      internalMods.elevatedRails = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable `Elevated Rails` mod.
+          Requires Space Age expansion pack to join a server with this enabled.
+        '';
+      };
       game-name = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = "Factorio Game";
diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index 89965a59540b..c34172dd0840 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -1,6 +1,10 @@
 # This file provides a top-level function that will be used by both nixpkgs and nixos
 # to generate mod directories for use at runtime by factorio.
-{ lib, stdenv }:
+{
+  lib,
+  stdenv,
+  writeTextFile,
+}:
 let
   inherit (lib)
     flatten
@@ -15,10 +19,21 @@ let
 in
 {
   mkModDirDrv =
-    mods: modsDatFile: # a list of mod derivations
+    mods: # a list of mod derivations
+    modsDatFile: # data file for mod settings
+    extraModList: # extra content for mod-list.json
     let
       recursiveDeps = modDrv: [ modDrv ] ++ map recursiveDeps modDrv.deps;
       modDrvs = unique (flatten (map recursiveDeps mods));
+
+      modList = map (mod: {
+        name = mod.pname;
+        enabled = true;
+      }) modDrvs;
+      modListDrv = writeTextFile {
+        name = "mod-list.json";
+        text = builtins.toJSON { mods = modList ++ extraModList; };
+      };
     in
     stdenv.mkDerivation {
       name = "factorio-mod-directory";
@@ -31,6 +46,7 @@ in
             # NB: there will only ever be a single zip file in each mod derivation's output dir
             ln -s $modDrv/*.zip $out
           done
+          cp ${toString modListDrv} $out/mod-list.json
         ''
         + (optionalString (modsDatFile != null) ''
           cp ${modsDatFile} $out/mod-settings.dat
