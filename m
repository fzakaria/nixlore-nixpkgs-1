From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] nixos/services.livebook: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:30 +0000
Message-ID: <335603.patch.f65c35866a57@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/f65c35866a57a1860318bd6cef3681b07e68c7c2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/development/livebook.nix | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
index 859083635201..3861d18e4ab5 100644
--- a/nixos/modules/services/development/livebook.nix
+++ b/nixos/modules/services/development/livebook.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.livebook;
 in
@@ -10,12 +8,12 @@ in
     # either has access to all the data or none at all), the decision
     # was made to run this as a user service.  If that changes in the
     # future, this can be changed to a system service.
-    enableUserService = mkEnableOption "a user service for Livebook";
+    enableUserService = lib.mkEnableOption "a user service for Livebook";
 
-    package = mkPackageOption pkgs "livebook" { };
+    package = lib.mkPackageOption pkgs "livebook" { };
 
-    environment = mkOption {
-      type = with types; attrsOf (nullOr (oneOf [ bool int str ]));
+    environment = lib.mkOption {
+      type = with lib.types; attrsOf (nullOr (oneOf [ bool int str ]));
       default = { };
       description = ''
         Environment variables to set.
@@ -37,15 +35,15 @@ in
         variables specified in this option.
       '';
 
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           LIVEBOOK_PORT = 8080;
         }
       '';
     };
 
-    environmentFile = mkOption {
-      type = with types; nullOr types.path;
+    environmentFile = lib.mkOption {
+      type = with lib.types; nullOr lib.types.path;
       default = null;
       description = ''
         Additional dnvironment file as defined in {manpage}`systemd.exec(5)`.
@@ -72,17 +70,17 @@ in
       example = "/var/lib/livebook.env";
     };
 
-    extraPackages = mkOption {
-      type = with types; listOf package;
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
       default = [ ];
       description = ''
         Extra packages to make available to the Livebook service.
       '';
-      example = literalExpression "with pkgs; [ gcc gnumake ]";
+      example = lib.literalExpression "with pkgs; [ gcc gnumake ]";
     };
   };
 
-  config = mkIf cfg.enableUserService {
+  config = lib.mkIf cfg.enableUserService {
     systemd.user.services.livebook = {
       serviceConfig = {
         Restart = "always";
@@ -97,8 +95,8 @@ in
         # stuck running a `cat /dev/urandom | tr | fold` pipeline.
         IgnoreSIGPIPE = false;
       };
-      environment = mapAttrs (name: value:
-        if isBool value then boolToString value else toString value)
+      environment = lib.mapAttrs (name: value:
+        if lib.isBool value then lib.boolToString value else toString value)
         cfg.environment;
       path = [ pkgs.bash ] ++ cfg.extraPackages;
       wantedBy = [ "default.target" ];
