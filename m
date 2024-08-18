From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos/services.bind: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:24 +0000
Message-ID: <335631.patch.9ce866bc9b47@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/9ce866bc9b479d0a56e27f95b382f1cb1115edc0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 113 ++++++++++-----------
 1 file changed, 55 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 6c5c59a88dec..225e330ad184 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.bind;
@@ -14,30 +11,30 @@ let
 
   bindZoneOptions = { name, config, ... }: {
     options = {
-      name = mkOption {
-        type = types.str;
+      name = lib.mkOption {
+        type = lib.types.str;
         default = name;
         description = "Name of the zone.";
       };
-      master = mkOption {
+      master = lib.mkOption {
         description = "Master=false means slave server";
-        type = types.bool;
+        type = lib.types.bool;
       };
-      file = mkOption {
-        type = types.either types.str types.path;
+      file = lib.mkOption {
+        type = lib.types.either lib.types.str lib.types.path;
         description = "Zone file resource records contain columns of data, separated by whitespace, that define the record.";
       };
-      masters = mkOption {
-        type = types.listOf types.str;
+      masters = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "List of servers for inclusion in stub and secondary zones.";
       };
-      slaves = mkOption {
-        type = types.listOf types.str;
+      slaves = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "Addresses who may request zone transfers.";
         default = [ ];
       };
-      allowQuery = mkOption {
-        type = types.listOf types.str;
+      allowQuery = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = ''
           List of address ranges allowed to query this zone. Instead of the address(es), this may instead
           contain the single string "any".
@@ -47,8 +44,8 @@ let
         '';
         default = [ "any" ];
       };
-      extraConfig = mkOption {
-        type = types.str;
+      extraConfig = lib.mkOption {
+        type = lib.types.str;
         description = "Extra zone config to be appended at the end of the zone section.";
         default = "";
       };
@@ -62,16 +59,16 @@ let
         inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
       };
 
-      acl cachenetworks { ${concatMapStrings (entry: " ${entry}; ") cfg.cacheNetworks} };
-      acl badnetworks { ${concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
+      acl cachenetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.cacheNetworks} };
+      acl badnetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
 
       options {
-        listen-on { ${concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };
-        listen-on-v6 { ${concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6} };
+        listen-on { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };
+        listen-on-v6 { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6} };
         allow-query { cachenetworks; };
         blackhole { badnetworks; };
         forward ${cfg.forward};
-        forwarders { ${concatMapStrings (entry: " ${entry}; ") cfg.forwarders} };
+        forwarders { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.forwarders} };
         directory "${cfg.directory}";
         pid-file "/run/named/named.pid";
         ${cfg.extraOptions}
@@ -79,7 +76,7 @@ let
 
       ${cfg.extraConfig}
 
-      ${ concatMapStrings
+      ${ lib.concatMapStrings
           ({ name, file, master ? true, slaves ? [], masters ? [], allowQuery ? [], extraConfig ? "" }:
             ''
               zone "${name}" {
@@ -88,21 +85,21 @@ let
                 ${ if master then
                    ''
                      allow-transfer {
-                       ${concatMapStrings (ip: "${ip};\n") slaves}
+                       ${lib.concatMapStrings (ip: "${ip};\n") slaves}
                      };
                    ''
                    else
                    ''
                      masters {
-                       ${concatMapStrings (ip: "${ip};\n") masters}
+                       ${lib.concatMapStrings (ip: "${ip};\n") masters}
                      };
                    ''
                 }
-                allow-query { ${concatMapStrings (ip: "${ip}; ") allowQuery}};
+                allow-query { ${lib.concatMapStrings (ip: "${ip}; ") allowQuery}};
                 ${extraConfig}
               };
             '')
-          (attrValues cfg.zones) }
+          (lib.attrValues cfg.zones) }
     '';
 
 in
@@ -115,14 +112,14 @@ in
 
     services.bind = {
 
-      enable = mkEnableOption "BIND domain name server";
+      enable = lib.mkEnableOption "BIND domain name server";
 
 
-      package = mkPackageOption pkgs "bind" { };
+      package = lib.mkPackageOption pkgs "bind" { };
 
-      cacheNetworks = mkOption {
+      cacheNetworks = lib.mkOption {
         default = [ "127.0.0.0/24" "::1/128" ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           What networks are allowed to use us as a resolver.  Note
           that this is for recursive queries -- all networks are
@@ -134,64 +131,64 @@ in
         '';
       };
 
-      blockedNetworks = mkOption {
+      blockedNetworks = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           What networks are just blocked.
         '';
       };
 
-      ipv4Only = mkOption {
+      ipv4Only = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Only use ipv4, even if the host supports ipv6.
         '';
       };
 
-      forwarders = mkOption {
+      forwarders = lib.mkOption {
         default = config.networking.nameservers;
-        defaultText = literalExpression "config.networking.nameservers";
-        type = types.listOf types.str;
+        defaultText = lib.literalExpression "config.networking.nameservers";
+        type = lib.types.listOf lib.types.str;
         description = ''
           List of servers we should forward requests to.
         '';
       };
 
-      forward = mkOption {
+      forward = lib.mkOption {
         default = "first";
-        type = types.enum ["first" "only"];
+        type = lib.types.enum ["first" "only"];
         description = ''
           Whether to forward 'first' (try forwarding but lookup directly if forwarding fails) or 'only'.
         '';
       };
 
-      listenOn = mkOption {
+      listenOn = lib.mkOption {
         default = [ "any" ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           Interfaces to listen on.
         '';
       };
 
-      listenOnIpv6 = mkOption {
+      listenOnIpv6 = lib.mkOption {
         default = [ "any" ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           Ipv6 interfaces to listen on.
         '';
       };
 
-      directory = mkOption {
-        type = types.str;
+      directory = lib.mkOption {
+        type = lib.types.str;
         default = "/run/named";
         description = "Working directory of BIND.";
       };
 
-      zones = mkOption {
+      zones = lib.mkOption {
         default = [ ];
-        type = with types; coercedTo (listOf attrs) bindZoneCoerce (attrsOf (types.submodule bindZoneOptions));
+        type = with lib.types; coercedTo (listOf attrs) bindZoneCoerce (attrsOf (lib.types.submodule bindZoneOptions));
         description = ''
           List of zones we claim authority over.
         '';
@@ -206,16 +203,16 @@ in
         };
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra lines to be added verbatim to the generated named configuration file.
         '';
       };
 
-      extraOptions = mkOption {
-        type = types.lines;
+      extraOptions = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra lines to be added verbatim to the options section of the
@@ -223,10 +220,10 @@ in
         '';
       };
 
-      configFile = mkOption {
-        type = types.path;
+      configFile = lib.mkOption {
+        type = lib.types.path;
         default = confFile;
-        defaultText = literalExpression "confFile";
+        defaultText = lib.literalExpression "confFile";
         description = ''
           Overridable config file to use for named. By default, that
           generated by nixos.
@@ -240,9 +237,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    networking.resolvconf.useLocalResolver = mkDefault true;
+    networking.resolvconf.useLocalResolver = lib.mkDefault true;
 
     users.users.${bindUser} =
       {
@@ -272,7 +269,7 @@ in
 
       serviceConfig = {
         Type = "forking"; # Set type to forking, see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=900788
-        ExecStart = "${bindPkg.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile}";
+        ExecStart = "${bindPkg.out}/sbin/named -u ${bindUser} ${lib.optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile}";
         ExecReload = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
         ExecStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
       };
