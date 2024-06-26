From: "Evyatar Stalinsky" <evyatar@stalinsky.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Use inherit syntax rather than with
Date: Wed, 26 Jun 2024 22:44:57 +0000
Message-ID: <322766.patch.e015040b2f9b@nixpkgs.nixlore.dev>
In-Reply-To: <322766@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766/commits/e015040b2f9b25e1ff66258f966002d6a9154a37
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 998d42241e28..9d58e0eff6ef 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -1,9 +1,9 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
 
+  inherit (lib) isList isBool isAttrs concatStringsSep imap0 optionalString foldlAttrs boolToString literalExpression hasPrefix;
+
   name = "mpd";
 
   uid = config.ids.uids.mpd;
@@ -12,11 +12,11 @@ let
 
   credentialsPlaceholder = (creds:
     let
-      placeholders = (lib.imap0
-        (i: c: ''password "{{password-${toString i}}}@${lib.concatStringsSep "," c.permissions}"'')
+      placeholders = (imap0
+        (i: c: ''password "{{password-${toString i}}}@${concatStringsSep "," c.permissions}"'')
         creds);
     in
-      lib.concatStringsSep "\n" placeholders);
+      concatStringsSep "\n" placeholders);
 
   mpdConf = let
       mkSetting = with builtins; k: v: if isAttrs v then
@@ -63,7 +63,7 @@ let
         ${cfg.extraConfig}
       '';
 
-  baseType = with types; oneOf [ str bool int float path ];
+  baseType = with lib.types; oneOf [ str bool int float path ];
 
 in {
 
@@ -221,8 +221,8 @@ in {
         '';
       };
 
-      settings = mkOption {
-        type = with types; nullOr (attrsOf (oneOf [ baseType (listOf baseType) (attrsOf baseType) (listOf (attrsOf baseType)) ]));
+      settings = lib.mkOption {
+        type = with lib.types; nullOr (attrsOf (oneOf [ baseType (listOf baseType) (attrsOf baseType) (listOf (attrsOf baseType)) ]));
         default = null;
         description = ''
           Manages the configuration file declaratively.
