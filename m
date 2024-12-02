From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] nixos/services.tinc: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:17 +0000
Message-ID: <361257.patch.18053bf3d553@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/18053bf3d553a3ff3bd65248c9640c5434eb632b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tinc.nix | 118 ++++++++++-----------
 1 file changed, 58 insertions(+), 60 deletions(-)

diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
index 5f625c10840b..8a0013197118 100644
--- a/nixos/modules/services/networking/tinc.nix
+++ b/nixos/modules/services/networking/tinc.nix
@@ -1,20 +1,18 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.tinc;
 
   mkValueString = value:
     if value == true then "yes"
     else if value == false then "no"
-    else generators.mkValueStringDefault { } value;
+    else lib.generators.mkValueStringDefault { } value;
 
-  toTincConf = generators.toKeyValue {
+  toTincConf = lib.generators.toKeyValue {
     listsAsDuplicateKeys = true;
-    mkKeyValue = generators.mkKeyValueDefault { inherit mkValueString; } "=";
+    mkKeyValue = lib.generators.mkKeyValueDefault { inherit mkValueString; } "=";
   };
 
-  tincConfType = with types;
+  tincConfType = with lib.types;
     let
       valueType = oneOf [ bool str int ];
     in
@@ -22,13 +20,13 @@ let
 
   addressSubmodule = {
     options = {
-      address = mkOption {
-        type = types.str;
+      address = lib.mkOption {
+        type = lib.types.str;
         description = "The external IP address or hostname where the host can be reached.";
       };
 
-      port = mkOption {
-        type = types.nullOr types.port;
+      port = lib.mkOption {
+        type = lib.types.nullOr lib.types.port;
         default = null;
         description = ''
           The port where the host can be reached.
@@ -41,8 +39,8 @@ let
 
   subnetSubmodule = {
     options = {
-      address = mkOption {
-        type = types.str;
+      address = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The subnet of this host.
 
@@ -57,8 +55,8 @@ let
         '';
       };
 
-      prefixLength = mkOption {
-        type = with types; nullOr (addCheck int (n: n >= 0 && n <= 128));
+      prefixLength = lib.mkOption {
+        type = with lib.types; nullOr (addCheck int (n: n >= 0 && n <= 128));
         default = null;
         description = ''
           The prefix length of the subnet.
@@ -69,8 +67,8 @@ let
         '';
       };
 
-      weight = mkOption {
-        type = types.ints.unsigned;
+      weight = lib.mkOption {
+        type = lib.types.ints.unsigned;
         default = 10;
         description = ''
           Indicates the priority over identical Subnets owned by different nodes.
@@ -86,8 +84,8 @@ let
 
   hostSubmodule = { config, ... }: {
     options = {
-      addresses = mkOption {
-        type = types.listOf (types.submodule addressSubmodule);
+      addresses = lib.mkOption {
+        type = lib.types.listOf (lib.types.submodule addressSubmodule);
         default = [ ];
         description = ''
           The external address where the host can be reached. This will set this
@@ -97,8 +95,8 @@ let
         '';
       };
 
-      subnets = mkOption {
-        type = types.listOf (types.submodule subnetSubmodule);
+      subnets = lib.mkOption {
+        type = lib.types.listOf (lib.types.submodule subnetSubmodule);
         default = [ ];
         description = ''
           The subnets which this tinc daemon will serve. This will set this
@@ -111,8 +109,8 @@ let
         '';
       };
 
-      rsaPublicKey = mkOption {
-        type = types.str;
+      rsaPublicKey = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Legacy RSA public key of the host in PEM format, including start and
@@ -125,9 +123,9 @@ let
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         default = { };
-        type = types.submodule { freeformType = tincConfType; };
+        type = lib.types.submodule { freeformType = tincConfType; };
         description = ''
           Configuration for this host.
 
@@ -138,11 +136,11 @@ let
     };
 
     config.settings = {
-      Address = mkDefault (map
+      Address = lib.mkDefault (map
         (address: "${address.address} ${toString address.port}")
         config.addresses);
 
-      Subnet = mkDefault (map
+      Subnet = lib.mkDefault (map
         (subnet:
           if subnet.prefixLength == null then "${subnet.address}#${toString subnet.weight}"
           else "${subnet.address}/${toString subnet.prefixLength}#${toString subnet.weight}")
@@ -159,12 +157,12 @@ in
 
     services.tinc = {
 
-      networks = mkOption {
+      networks = lib.mkOption {
         default = { };
-        type = with types; attrsOf (submodule ({ config, ... }: {
+        type = with lib.types; attrsOf (submodule ({ config, ... }: {
           options = {
 
-            extraConfig = mkOption {
+            extraConfig = lib.mkOption {
               default = "";
               type = types.lines;
               description = ''
@@ -175,7 +173,7 @@ in
               '';
             };
 
-            name = mkOption {
+            name = lib.mkOption {
               default = null;
               type = types.nullOr types.str;
               description = ''
@@ -186,7 +184,7 @@ in
               '';
             };
 
-            ed25519PrivateKeyFile = mkOption {
+            ed25519PrivateKeyFile = lib.mkOption {
               default = null;
               type = types.nullOr types.path;
               description = ''
@@ -194,7 +192,7 @@ in
               '';
             };
 
-            rsaPrivateKeyFile = mkOption {
+            rsaPrivateKeyFile = lib.mkOption {
               default = null;
               type = types.nullOr types.path;
               description = ''
@@ -202,7 +200,7 @@ in
               '';
             };
 
-            debugLevel = mkOption {
+            debugLevel = lib.mkOption {
               default = 0;
               type = types.addCheck types.int (l: l >= 0 && l <= 5);
               description = ''
@@ -212,7 +210,7 @@ in
               '';
             };
 
-            hosts = mkOption {
+            hosts = lib.mkOption {
               default = { };
               type = types.attrsOf types.lines;
               description = ''
@@ -224,9 +222,9 @@ in
               '';
             };
 
-            hostSettings = mkOption {
+            hostSettings = lib.mkOption {
               default = { };
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 {
                   host1 = {
                     addresses = [
@@ -255,7 +253,7 @@ in
               '';
             };
 
-            interfaceType = mkOption {
+            interfaceType = lib.mkOption {
               default = "tun";
               type = types.enum [ "tun" "tap" ];
               description = ''
@@ -263,7 +261,7 @@ in
               '';
             };
 
-            listenAddress = mkOption {
+            listenAddress = lib.mkOption {
               default = null;
               type = types.nullOr types.str;
               description = ''
@@ -271,7 +269,7 @@ in
               '';
             };
 
-            bindToAddress = mkOption {
+            bindToAddress = lib.mkOption {
               default = null;
               type = types.nullOr types.str;
               description = ''
@@ -279,9 +277,9 @@ in
               '';
             };
 
-            package = mkPackageOption pkgs "tinc_pre" { };
+            package = lib.mkPackageOption pkgs "tinc_pre" { };
 
-            chroot = mkOption {
+            chroot = lib.mkOption {
               default = false;
               type = types.bool;
               description = ''
@@ -292,10 +290,10 @@ in
               '';
             };
 
-            settings = mkOption {
+            settings = lib.mkOption {
               default = { };
               type = types.submodule { freeformType = tincConfType; };
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 {
                   Interface = "custom.interface";
                   DirectOnly = true;
@@ -342,11 +340,11 @@ in
 
   ###### implementation
 
-  config = mkIf (cfg.networks != { }) (
+  config = lib.mkIf (cfg.networks != { }) (
     let
-      etcConfig = foldr (a: b: a // b) { }
-        (flip mapAttrsToList cfg.networks (network: data:
-          flip mapAttrs' data.hosts (host: text: nameValuePair
+      etcConfig = lib.foldr (a: b: a // b) { }
+        (lib.flip lib.mapAttrsToList cfg.networks (network: data:
+          lib.flip lib.mapAttrs' data.hosts (host: text: lib.nameValuePair
             ("tinc/${network}/hosts/${host}")
             ({ mode = "0644"; user = "tinc-${network}"; inherit text; })
           ) // {
@@ -362,20 +360,20 @@ in
     in {
       environment.etc = etcConfig;
 
-      systemd.services = flip mapAttrs' cfg.networks (network: data: nameValuePair
+      systemd.services = lib.flip lib.mapAttrs' cfg.networks (network: data: lib.nameValuePair
         ("tinc.${network}")
-        (let version = getVersion data.package; in {
+        (let version = lib.getVersion data.package; in {
           description = "Tinc Daemon - ${network}";
           wantedBy = [ "multi-user.target" ];
           path = [ data.package ];
-          reloadTriggers = mkIf (versionAtLeast version "1.1pre") [ (builtins.toJSON etcConfig) ];
-          restartTriggers = mkIf (versionOlder version "1.1pre") [ (builtins.toJSON etcConfig) ];
+          reloadTriggers = lib.mkIf (lib.versionAtLeast version "1.1pre") [ (builtins.toJSON etcConfig) ];
+          restartTriggers = lib.mkIf (lib.versionOlder version "1.1pre") [ (builtins.toJSON etcConfig) ];
           serviceConfig = {
             Type = "simple";
             Restart = "always";
             RestartSec = "3";
-            ExecReload = mkIf (versionAtLeast version "1.1pre") "${data.package}/bin/tinc -n ${network} reload";
-            ExecStart = "${data.package}/bin/tincd -D -U tinc-${network} -n ${network} ${optionalString (data.chroot) "-R"} --pidfile /run/tinc.${network}.pid -d ${toString data.debugLevel}";
+            ExecReload = lib.mkIf (lib.versionAtLeast version "1.1pre") "${data.package}/bin/tinc -n ${network} reload";
+            ExecStart = "${data.package}/bin/tincd -D -U tinc-${network} -n ${network} ${lib.optionalString (data.chroot) "-R"} --pidfile /run/tinc.${network}.pid -d ${toString data.debugLevel}";
           };
           preStart = ''
             mkdir -p /etc/tinc/${network}/hosts
@@ -409,8 +407,8 @@ in
           nativeBuildInputs = [ pkgs.makeWrapper ];
           buildCommand = ''
             mkdir -p $out/bin
-            ${concatStringsSep "\n" (mapAttrsToList (network: data:
-              optionalString (versionAtLeast data.package.version "1.1pre") ''
+            ${lib.concatStringsSep "\n" (lib.mapAttrsToList (network: data:
+              lib.optionalString (lib.versionAtLeast data.package.version "1.1pre") ''
                 makeWrapper ${data.package}/bin/tinc "$out/bin/tinc.${network}" \
                   --add-flags "--pidfile=/run/tinc.${network}.pid" \
                   --add-flags "--config=/etc/tinc/${network}"
@@ -419,17 +417,17 @@ in
         };
       in [ cli-wrappers ];
 
-      users.users = flip mapAttrs' cfg.networks (network: _:
-        nameValuePair ("tinc-${network}") ({
+      users.users = lib.flip lib.mapAttrs' cfg.networks (network: _:
+        lib.nameValuePair ("tinc-${network}") ({
           description = "Tinc daemon user for ${network}";
           isSystemUser = true;
           group = "tinc-${network}";
         })
       );
-      users.groups = flip mapAttrs' cfg.networks (network: _:
-        nameValuePair "tinc-${network}" {}
+      users.groups = lib.flip lib.mapAttrs' cfg.networks (network: _:
+        lib.nameValuePair "tinc-${network}" {}
       );
     });
 
-  meta.maintainers = with maintainers; [ minijackson mic92 ];
+  meta.maintainers = with lib.maintainers; [ minijackson mic92 ];
 }
