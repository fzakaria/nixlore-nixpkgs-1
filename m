From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] nixos/services.mtprotoproxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:23 +0000
Message-ID: <361256.patch.ecc6aca7da97@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/ecc6aca7da97265ad6ffe58e415242b2a1946380
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/mtprotoproxy.nix      | 43 +++++++++----------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/mtprotoproxy.nix b/nixos/modules/services/networking/mtprotoproxy.nix
index fa97131b737a..8d19ff708012 100644
--- a/nixos/modules/services/networking/mtprotoproxy.nix
+++ b/nixos/modules/services/networking/mtprotoproxy.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.mtprotoproxy;
@@ -22,23 +19,23 @@ let
 
   convertOption =
     opt:
-    if isString opt || isInt opt then
+    if lib.isString opt || lib.isInt opt then
       builtins.toJSON opt
-    else if isBool opt then
+    else if lib.isBool opt then
       if opt then "True" else "False"
-    else if isList opt then
-      "[" + concatMapStringsSep "," convertOption opt + "]"
-    else if isAttrs opt then
+    else if lib.isList opt then
+      "[" + lib.concatMapStringsSep "," convertOption opt + "]"
+    else if lib.isAttrs opt then
       "{"
-      + concatStringsSep "," (
-        mapAttrsToList (name: opt: "${builtins.toJSON name}: ${convertOption opt}") opt
+      + lib.concatStringsSep "," (
+        lib.mapAttrsToList (name: opt: "${builtins.toJSON name}: ${convertOption opt}") opt
       )
       + "}"
     else
       throw "Invalid option type";
 
   configFile = pkgs.writeText "config.py" (
-    concatStringsSep "\n" (mapAttrsToList (name: opt: "${name} = ${convertOption opt}") configOpts)
+    lib.concatStringsSep "\n" (lib.mapAttrsToList (name: opt: "${name} = ${convertOption opt}") configOpts)
   );
 
 in
@@ -51,18 +48,18 @@ in
 
     services.mtprotoproxy = {
 
-      enable = mkEnableOption "mtprotoproxy";
+      enable = lib.mkEnableOption "mtprotoproxy";
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 3256;
         description = ''
           TCP port to accept mtproto connections on.
         '';
       };
 
-      users = mkOption {
-        type = types.attrsOf types.str;
+      users = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
         example = {
           tg = "00000000000000000000000000000000";
           tg2 = "0123456789abcdef0123456789abcdef";
@@ -72,16 +69,16 @@ in
         '';
       };
 
-      secureOnly = mkOption {
-        type = types.bool;
+      secureOnly = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Don't allow users to connect in non-secure mode (without random padding).
         '';
       };
 
-      adTag = mkOption {
-        type = types.nullOr types.str;
+      adTag = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         # Taken from mtproxyproto's repo.
         example = "3c09c680b76ee91a4c25ad51f742267d";
@@ -90,8 +87,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.attrs;
+      extraConfig = lib.mkOption {
+        type = lib.types.attrs;
         default = { };
         example = {
           STATS_PRINT_PERIOD = 600;
@@ -107,7 +104,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.mtprotoproxy = {
       description = "MTProto Proxy Daemon";
