From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/davfs2: remove top-level `with lib;`
Date: Mon, 08 Apr 2024 22:38:26 +0000
Message-ID: <302689.patch.0ac090f91af8@nixpkgs.nixlore.dev>
In-Reply-To: <302689@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689/commits/0ac090f91af885eee5d10e6fb0c3acb82ff1350f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/davfs2.nix   | 29 +++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
index 0f45786a4be2..56302f2f22b6 100644
--- a/nixos/modules/services/network-filesystems/davfs2.nix
+++ b/nixos/modules/services/network-filesystems/davfs2.nix
@@ -1,35 +1,34 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
     else toString value;
 
+  inherit (lib.attrsets) mapAttrsToList optionalAttrs;
+  inherit (lib.lists) optional;
+  inherit (lib.modules) mkIf;
+  inherit (lib.options) literalExpression mkEnableOption mkOption;
+  inherit (lib.strings) concatLines;
+  inherit (lib.types) lines str submodule;
+
   cfg = config.services.davfs2;
   format = pkgs.formats.toml { };
   configFile = let
     settings = mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings;
   in pkgs.writeText "davfs2.conf" ''
-    ${concatStringsSep "\n" settings}
+    ${concatLines settings}
     ${cfg.extraConfig}
   '';
 in
 {
 
   options.services.davfs2 = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to enable davfs2.
-      '';
-    };
+    enable = mkEnableOption "davfs2";
 
     davUser = mkOption {
-      type = types.str;
+      type = str;
       default = "davfs2";
       description = ''
         When invoked by root the mount.davfs daemon will run as this user.
@@ -38,7 +37,7 @@ in
     };
 
     davGroup = mkOption {
-      type = types.str;
+      type = str;
       default = "davfs2";
       description = ''
         The group of the running mount.davfs daemon. Ordinary users must be
@@ -48,7 +47,7 @@ in
     };
 
     extraConfig = mkOption {
-      type = types.lines;
+      type = lines;
       default = "";
       example = ''
         kernel_fs coda
@@ -66,7 +65,7 @@ in
     };
 
     settings = mkOption {
-      type = types.submodule {
+      type = submodule {
         freeformType = format.type;
       };
       default = {};
@@ -86,7 +85,7 @@ in
 
   config = mkIf cfg.enable {
 
-    warnings = lib.optional (cfg.extraConfig != "") ''
+    warnings = optional (cfg.extraConfig != "") ''
       services.davfs2.extraConfig will be deprecated in future releases;
       please use services.davfs2.settings instead.
     '';
