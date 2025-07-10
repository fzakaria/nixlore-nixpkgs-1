From: "Jack Foltz" <jack@foltz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: allow configuring mod-list.json
Date: Thu, 10 Jul 2025 05:45:17 +0000
Message-ID: <423952.patch.caadcbba71a5@nixpkgs.nixlore.dev>
In-Reply-To: <423952@nixpkgs.nixlore.dev>
References: <423952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423952/commits/caadcbba71a53dc2f1830aa85c7897dbcfcfadb0
X-GitHub-Login: foltik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 10 +++++++++-
 pkgs/by-name/fa/factorio/package.nix      |  3 ++-
 pkgs/by-name/fa/factorio/utils.nix        |  5 ++++-
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 611bd0fd3797..96391281d8b2 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -46,7 +46,7 @@ let
     lib.optionalString (
       list != [ ]
     ) "--${name}=${pkgs.writeText "${name}.json" (builtins.toJSON list)}";
-  modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat;
+  modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat cfg.mods-list;
 in
 {
   options = {
@@ -196,6 +196,14 @@ in
           format](https://wiki.factorio.com/Mod_settings_file_format).
         '';
       };
+      mods-list = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Mods can be enabled and disabled by specifying a mod-list.json file.
+          Useful for disabling built-in mods.
+        '';
+      };
       game-name = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = "Factorio Game";
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 917c7a2bfb3a..01c8e4036990 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -21,6 +21,7 @@
   wayland,
 
   mods-dat ? null,
+  mods-list ? null,
   versionsJson ? ./versions.json,
   username ? "",
   token ? "", # get/reset token at https://factorio.com/profile
@@ -185,7 +186,7 @@ let
     fi
   '';
 
-  modDir = factorio-utils.mkModDirDrv mods mods-dat;
+  modDir = factorio-utils.mkModDirDrv mods mods-dat mods-list;
 
   base = with actual; {
     # remap -expansion to -space-age to better match the attr name in nixpkgs.
diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index 89965a59540b..2da6689b14bf 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -15,7 +15,7 @@ let
 in
 {
   mkModDirDrv =
-    mods: modsDatFile: # a list of mod derivations
+    mods: modsDatFile: modsListFile: # a list of mod derivations
     let
       recursiveDeps = modDrv: [ modDrv ] ++ map recursiveDeps modDrv.deps;
       modDrvs = unique (flatten (map recursiveDeps mods));
@@ -34,6 +34,9 @@ in
         ''
         + (optionalString (modsDatFile != null) ''
           cp ${modsDatFile} $out/mod-settings.dat
+        '')
+        + (optionalString (modsListFile != null) ''
+          cp ${modsListFile} $out/mod-list.json
         '');
     };
 
