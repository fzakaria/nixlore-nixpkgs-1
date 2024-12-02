From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/48] nixos/services.smartdns: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:55 +0000
Message-ID: <361257.patch.6e18e96aa01a@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/6e18e96aa01a7890a262af0bf4a0fc86aa2ba154
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/smartdns.nix  | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
index dcae26333a2a..17cd03c9a747 100644
--- a/nixos/modules/services/networking/smartdns.nix
+++ b/nixos/modules/services/networking/smartdns.nix
@@ -1,38 +1,35 @@
 { lib, pkgs, config, ... }:
-
-with lib;
-
 let
   inherit (lib.types) attrsOf coercedTo listOf oneOf str int bool;
   cfg = config.services.smartdns;
 
-  confFile = pkgs.writeText "smartdns.conf" (with generators;
-    toKeyValue {
-      mkKeyValue = mkKeyValueDefault {
+  confFile = pkgs.writeText "smartdns.conf" (
+    lib.generators.toKeyValue {
+      mkKeyValue = lib.generators.mkKeyValueDefault {
         mkValueString = v:
-          if isBool v then
+          if lib.isBool v then
             if v then "yes" else "no"
           else
-            mkValueStringDefault { } v;
+            lib.generators.mkValueStringDefault { } v;
       } " ";
       listsAsDuplicateKeys =
         true; # Allowing duplications because we need to deal with multiple entries with the same key.
     } cfg.settings);
 in {
   options.services.smartdns = {
-    enable = mkEnableOption "SmartDNS DNS server";
+    enable = lib.mkEnableOption "SmartDNS DNS server";
 
-    bindPort = mkOption {
-      type = types.port;
+    bindPort = lib.mkOption {
+      type = lib.types.port;
       default = 53;
       description = "DNS listening port number.";
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type =
       let atom = oneOf [ str int bool ];
-      in attrsOf (coercedTo atom toList (listOf atom));
-      example = literalExpression ''
+      in attrsOf (coercedTo atom lib.toList (listOf atom));
+      example = lib.literalExpression ''
         {
           bind = ":5353 -no-rule -group example";
           cache-size = 4096;
@@ -50,7 +47,7 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    services.smartdns.settings.bind = mkDefault ":${toString cfg.bindPort}";
+    services.smartdns.settings.bind = lib.mkDefault ":${toString cfg.bindPort}";
 
     systemd.packages = [ pkgs.smartdns ];
     systemd.services.smartdns.wantedBy = [ "multi-user.target" ];
