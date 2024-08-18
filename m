From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos/services.cjdns: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:32 +0000
Message-ID: <335631.patch.742185f18cba@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/742185f18cbafd4dee839eaf25ab8a70437ae000
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 85 ++++++++++-----------
 1 file changed, 41 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index f50031eb2ec4..a7f39b379181 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   pkg = pkgs.cjdns;
@@ -11,28 +8,28 @@ let
   connectToSubmodule =
   { ... }:
   { options =
-    { password = mkOption {
-        type = types.str;
+    { password = lib.mkOption {
+        type = lib.types.str;
         description = "Authorized password to the opposite end of the tunnel.";
       };
-      login = mkOption {
+      login = lib.mkOption {
         default = "";
-        type = types.str;
+        type = lib.types.str;
         description = "(optional) name your peer has for you";
       };
-      peerName = mkOption {
+      peerName = lib.mkOption {
         default = "";
-        type = types.str;
+        type = lib.types.str;
         description = "(optional) human-readable name for peer";
       };
-      publicKey = mkOption {
-        type = types.str;
+      publicKey = lib.mkOption {
+        type = lib.types.str;
         description = "Public key at the opposite end of the tunnel.";
       };
-      hostname = mkOption {
+      hostname = lib.mkOption {
         default = "";
         example = "foobar.hype";
-        type = types.str;
+        type = lib.types.str;
         description = "Optional hostname to add to /etc/hosts; prevents reverse lookup failures.";
       };
     };
@@ -41,16 +38,16 @@ let
   # Additional /etc/hosts entries for peers with an associated hostname
   cjdnsExtraHosts = pkgs.runCommand "cjdns-hosts" {} ''
     exec >$out
-    ${concatStringsSep "\n" (mapAttrsToList (k: v:
-        optionalString (v.hostname != "")
+    ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v:
+        lib.optionalString (v.hostname != "")
           "echo $(${pkgs.cjdns}/bin/publictoip6 ${v.publicKey}) ${v.hostname}")
         (cfg.ETHInterface.connectTo // cfg.UDPInterface.connectTo))}
   '';
 
   parseModules = x:
-    x // { connectTo = mapAttrs (name: value: { inherit (value) password publicKey; }) x.connectTo; };
+    x // { connectTo = lib.mapAttrs (name: value: { inherit (value) password publicKey; }) x.connectTo; };
 
-  cjdrouteConf = builtins.toJSON ( recursiveUpdate {
+  cjdrouteConf = builtins.toJSON ( lib.recursiveUpdate {
     admin = {
       bind = cfg.admin.bind;
       password = "@CJDNS_ADMIN_PASSWORD@";
@@ -84,8 +81,8 @@ in
 
     services.cjdns = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable the cjdns network encryption
@@ -95,8 +92,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.attrs;
+      extraConfig = lib.mkOption {
+        type = lib.types.attrs;
         default = {};
         example = { router.interface.tunDevice = "tun10"; };
         description = ''
@@ -105,8 +102,8 @@ in
         '';
       };
 
-      confFile = mkOption {
-        type = types.nullOr types.path;
+      confFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/etc/cjdroute.conf";
         description = ''
@@ -114,8 +111,8 @@ in
         '';
       };
 
-      authorizedPasswords = mkOption {
-        type = types.listOf types.str;
+      authorizedPasswords = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
           "snyrfgkqsc98qh1y4s5hbu0j57xw5s0"
@@ -129,8 +126,8 @@ in
       };
 
       admin = {
-        bind = mkOption {
-          type = types.str;
+        bind = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1:11234";
           description = ''
             Bind the administration port to this address and port.
@@ -139,18 +136,18 @@ in
       };
 
       UDPInterface = {
-        bind = mkOption {
-          type = types.str;
+        bind = lib.mkOption {
+          type = lib.types.str;
           default = "";
           example = "192.168.1.32:43211";
           description = ''
             Address and port to bind UDP tunnels to.
           '';
          };
-        connectTo = mkOption {
-          type = types.attrsOf ( types.submodule ( connectToSubmodule ) );
+        connectTo = lib.mkOption {
+          type = lib.types.attrsOf ( lib.types.submodule ( connectToSubmodule ) );
           default = { };
-          example = literalExpression ''
+          example = lib.literalExpression ''
             {
               "192.168.1.1:27313" = {
                 hostname = "homer.hype";
@@ -166,8 +163,8 @@ in
       };
 
       ETHInterface = {
-        bind = mkOption {
-          type = types.str;
+        bind = lib.mkOption {
+          type = lib.types.str;
           default = "";
           example = "eth0";
           description = ''
@@ -176,8 +173,8 @@ in
             '';
         };
 
-        beacon = mkOption {
-          type = types.int;
+        beacon = lib.mkOption {
+          type = lib.types.int;
           default = 2;
           description = ''
             Auto-connect to other cjdns nodes on the same network.
@@ -193,10 +190,10 @@ in
           '';
         };
 
-        connectTo = mkOption {
-          type = types.attrsOf ( types.submodule ( connectToSubmodule ) );
+        connectTo = lib.mkOption {
+          type = lib.types.attrsOf ( lib.types.submodule ( connectToSubmodule ) );
           default = { };
-          example = literalExpression ''
+          example = lib.literalExpression ''
             {
               "01:02:03:04:05:06" = {
                 hostname = "homer.hype";
@@ -212,8 +209,8 @@ in
         };
       };
 
-      addExtraHosts = mkOption {
-        type = types.bool;
+      addExtraHosts = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to add cjdns peers with an associated hostname to
@@ -226,7 +223,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     boot.kernelModules = [ "tun" ];
 
@@ -238,7 +235,7 @@ in
       after = [ "network-online.target" ];
       bindsTo = [ "network-online.target" ];
 
-      preStart = optionalString (cfg.confFile == null) ''
+      preStart = lib.optionalString (cfg.confFile == null) ''
         [ -e /etc/cjdns.keys ] && source /etc/cjdns.keys
 
         if [ -z "$CJDNS_PRIVATE_KEY" ]; then
@@ -283,7 +280,7 @@ in
       };
     };
 
-    networking.hostFiles = mkIf cfg.addExtraHosts [ cjdnsExtraHosts ];
+    networking.hostFiles = lib.mkIf cfg.addExtraHosts [ cjdnsExtraHosts ];
 
     assertions = [
       { assertion = ( cfg.ETHInterface.bind != "" || cfg.UDPInterface.bind != "" || cfg.confFile != null );
