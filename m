From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/*: Handle recursive oneOf & either types
Date: Sun, 14 Jan 2024 18:25:21 +0000
Message-ID: <280989.patch.9ebdfa65c530@nixpkgs.nixlore.dev>
In-Reply-To: <280989@nixpkgs.nixlore.dev>
References: <280989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280989/commits/9ebdfa65c5300f45c92184bd8bad10e4a4a64114
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/btrbk.nix                |  2 +-
 nixos/modules/services/games/freeciv.nix               |  2 +-
 nixos/modules/services/mail/davmail.nix                |  2 +-
 nixos/modules/services/network-filesystems/moosefs.nix |  2 +-
 nixos/modules/services/networking/ncdns.nix            |  2 +-
 nixos/modules/services/networking/searx.nix            |  2 +-
 nixos/modules/services/networking/znc/default.nix      |  2 +-
 nixos/modules/services/web-apps/akkoma.nix             |  2 +-
 nixos/modules/services/web-apps/limesurvey.nix         |  2 +-
 nixos/modules/services/web-servers/traefik.nix         |  2 +-
 .../services/web-servers/trafficserver/default.nix     |  2 +-
 nixos/modules/services/web-servers/uwsgi.nix           |  2 +-
 nixos/modules/services/x11/picom.nix                   |  2 +-
 pkgs/pkgs-lib/formats.nix                              | 10 +++++-----
 pkgs/pkgs-lib/formats/libconfig/default.nix            |  2 +-
 15 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 364b77b6a21c..7657fc36d24c 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -147,7 +147,7 @@ in
                 };
                 settings = mkOption {
                   type = types.submodule {
-                    freeformType = let t = types.attrsOf (types.either types.str (t // { description = "instances of this type recursively"; })); in t;
+                    freeformType = let t = types.attrsOf (types.eitherRecursive types.str (t // { description = "instances of this type recursively"; })); in t;
                     options = {
                       stream_compress = mkOption {
                         description = lib.mdDoc ''
diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
index bba27ae4cb5f..921f5cceeb31 100644
--- a/nixos/modules/services/games/freeciv.nix
+++ b/nixos/modules/services/games/freeciv.nix
@@ -6,7 +6,7 @@ let
   rootDir = "/run/freeciv";
   argsFormat = {
     type = with lib.types; let
-      valueType = nullOr (oneOf [
+      valueType = nullOr (oneOfRecursive [
         bool int float str
         (listOf valueType)
       ]) // {
diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
index 9cdb435af4a1..6449ba6c3072 100644
--- a/nixos/modules/services/mail/davmail.nix
+++ b/nixos/modules/services/mail/davmail.nix
@@ -7,7 +7,7 @@ let
   cfg = config.services.davmail;
 
   configType = with types;
-    oneOf [ (attrsOf configType) str int bool ] // {
+    oneOfRecursive [ (attrsOf configType) str int bool ] // {
       description = "davmail config type (str, int, bool or attribute set thereof)";
     };
 
diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
index 49cbc89d5a91..242a75d5b1af 100644
--- a/nixos/modules/services/network-filesystems/moosefs.nix
+++ b/nixos/modules/services/network-filesystems/moosefs.nix
@@ -17,7 +17,7 @@ let
 
     in {
       type = with types; let
-        valueType = oneOf ([
+        valueType = oneOfRecursive ([
           (listOf valueType)
         ] ++ allowedTypes) // {
           description = "Flat key-value file";
diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index cc97beb14e01..8a1fcfba039f 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -12,7 +12,7 @@ let
   valueType = with types; oneOf [ int str bool path ]
     // { description = "setting type (integer, string, bool or path)"; };
 
-  configType = with types; attrsOf (nullOr (either valueType configType))
+  configType = with types; attrsOf (nullOr (eitherRecursive valueType configType))
     // { description = ''
           ncdns.conf configuration type. The format consists of an
           attribute set of settings. Each setting can be either `null`,
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 938d585e3179..37f8843beb80 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -27,7 +27,7 @@ let
     done
   '';
 
-  settingType = with types; (oneOf
+  settingType = with types; (oneOfRecursive
     [ bool int float str
       (listOf settingType)
       (attrsOf settingType)
diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index d3ba4a524197..023c77d47dda 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -64,7 +64,7 @@ let
   semanticTypes = with types; rec {
     zncAtom = nullOr (oneOf [ int bool str ]);
     zncAttr = attrsOf (nullOr zncConf);
-    zncAll = oneOf [ zncAtom (listOf zncAtom) zncAttr ];
+    zncAll = oneOfRecursive [ zncAtom (listOf zncAtom) zncAttr ];
     zncConf = attrsOf (zncAll // {
       # Since this is a recursive type and the description by default contains
       # the description of its subtypes, infinite recursion would occur without
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 8980556ab014..392ec20960ed 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -41,7 +41,7 @@ let
 
   elixirValue = let
     elixirValue' = with types;
-      nullOr (oneOf [ bool int float str (attrsOf elixirValue') (listOf elixirValue') ]) // {
+      nullOr (oneOfRecursive [ bool int float str (attrsOf elixirValue') (listOf elixirValue') ]) // {
         description = "Elixir value";
       };
   in elixirValue';
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 920e6928ef5c..f8feb559e106 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -14,7 +14,7 @@ let
 
   pkg = pkgs.limesurvey;
 
-  configType = with types; oneOf [ (attrsOf configType) str int bool ] // {
+  configType = with types; oneOfRecursive [ (attrsOf configType) str int bool ] // {
     description = "limesurvey config type (str, int, bool or attribute set thereof)";
   };
 
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index cc2c680b3342..2230ae69cee7 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.traefik;
   jsonValue = with types;
     let
-      valueType = nullOr (oneOf [
+      valueType = nullOr (oneOfRecursive [
         bool
         int
         float
diff --git a/nixos/modules/services/web-servers/trafficserver/default.nix b/nixos/modules/services/web-servers/trafficserver/default.nix
index 17dece8746a1..bbce8790e1d6 100644
--- a/nixos/modules/services/web-servers/trafficserver/default.nix
+++ b/nixos/modules/services/web-servers/trafficserver/default.nix
@@ -141,7 +141,7 @@ in
 
     records = mkOption {
       type = with types;
-        let valueType = (attrsOf (oneOf [ int float str valueType ])) // {
+        let valueType = (attrsOf (oneOfRecursive [ int float str valueType ])) // {
           description = "Traffic Server records value";
         };
         in
diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index 510582feaae1..27611dbe73f8 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -91,7 +91,7 @@ in {
 
       instance = mkOption {
         type =  with types; let
-          valueType = nullOr (oneOf [
+          valueType = nullOr (oneOfRecursive [
             bool
             int
             float
diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index de0a8f4d5bcd..4561b2b08647 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -233,7 +233,7 @@ in {
       scalar = oneOf [ bool int float str ]
         // { description = "scalar types"; };
 
-      libConfig = oneOf [ scalar (listOf libConfig) (attrsOf libConfig) ]
+      libConfig = oneOfRecursive [ scalar (listOf libConfig) (attrsOf libConfig) ]
         // { description = "libconfig type"; };
 
       topLevel = attrsOf libConfig
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 950547c4f001..0407edaf6cdd 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -44,7 +44,7 @@ rec {
   json = {}: {
 
     type = with lib.types; let
-      valueType = nullOr (oneOf [
+      valueType = nullOr (oneOfRecursive [
         bool
         int
         float
@@ -78,7 +78,7 @@ rec {
     '') {};
 
     type = with lib.types; let
-      valueType = nullOr (oneOf [
+      valueType = nullOr (oneOfRecursive [
         bool
         int
         float
@@ -218,7 +218,7 @@ rec {
 
   toml = {}: json {} // {
     type = with lib.types; let
-      valueType = oneOf [
+      valueType = oneOfRecursive [
         bool
         int
         float
@@ -333,7 +333,7 @@ rec {
     {
       type = with lib.types; let
         valueType = nullOr
-          (oneOf [
+          (oneOfRecursive [
             bool
             int
             float
@@ -442,7 +442,7 @@ rec {
   # Useful for many Django-based services
   pythonVars = {}: {
     type = with lib.types; let
-      valueType = nullOr(oneOf [
+      valueType = nullOr(oneOfRecursive [
         bool
         float
         int
diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
index 7433a7285353..3c334a74559b 100644
--- a/pkgs/pkgs-lib/formats/libconfig/default.nix
+++ b/pkgs/pkgs-lib/formats/libconfig/default.nix
@@ -37,7 +37,7 @@ in
 
     type = with lib.types;
       let
-        valueType = (oneOf [
+        valueType = (oneOfRecursive [
           bool
           int
           float
