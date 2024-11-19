From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bluemap: merge `addons` option into `packs`
Date: Tue, 19 Nov 2024 06:06:00 +0000
Message-ID: <357164.patch.5b3e5519c104@nixpkgs.nixlore.dev>
In-Reply-To: <357164@nixpkgs.nixlore.dev>
References: <357164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357164/commits/5b3e5519c104052b53e7756739745b0dad4219b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned in the release notes for bluemap 5.5:

> Move all contents (if any) of bluemaps addons folder into
> bluemaps packs folder and delete the addons folder.
> (Native addons now go into the packs folder alongside resourcepacks)

https://github.com/BlueMap-Minecraft/BlueMap/releases/tag/v5.5
---
 nixos/modules/services/web-apps/bluemap.nix | 28 ++-------------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index b04f7a64e75a..5829b7c3e0dd 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -18,10 +18,6 @@ let
     ) cfg.maps
   );
 
-  addonsFolder = pkgs.linkFarm "addons" (
-    lib.attrsets.mapAttrs' (name: value: lib.nameValuePair "${name}.jar" value) cfg.addons
-  );
-
   storageFolder = pkgs.linkFarm "storage" (
     lib.attrsets.mapAttrs' (
       name: value: lib.nameValuePair "${name}.conf" (format.generate "${name}.conf" value)
@@ -34,8 +30,7 @@ let
     "core.conf" = coreConfig;
     "webapp.conf" = webappConfig;
     "webserver.conf" = webserverConfig;
-    "packs" = pkgs.linkFarm "packs" cfg.resourcepacks;
-    "addons" = addonsFolder;
+    "packs" = pkgs.linkFarm "packs" cfg.packs;
   };
 
   inherit (lib) mkOption;
@@ -46,6 +41,7 @@ in
       [ "services" "bluemap" "resourcepacks" ]
       [ "services" "bluemap" "packs" ]
     )
+    (lib.mkRenamedOptionModule [ "services" "bluemap" "addons" ] [ "services" "bluemap" "packs" ])
   ];
 
   options.services.bluemap = {
@@ -239,26 +235,6 @@ in
       '';
     };
 
-    addons = mkOption {
-      type = lib.types.attrsOf lib.types.pathInStore;
-      default = { };
-      description = ''
-        A set of jar addons to be loaded.
-
-        See <https://bluemap.bluecolored.de/3rdPartySupport.html> for a list of officially recognized addons.
-      '';
-
-      example = lib.literalExpression ''
-        {
-          blueBridge = ./blueBridge.jar;
-          blueBorder = pkgs.fetchurl {
-            url = "https://github.com/pop4959/BlueBorder/releases/download/1.1.1/BlueBorder-1.1.1.jar";
-            hash = "...";
-          };
-        }
-      '';
-    };
-
     storage = mkOption {
       type = lib.types.attrsOf (
         lib.types.submodule {
