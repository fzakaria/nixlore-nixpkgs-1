From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] ncdns is broken because the forward_zones_recurse is no longer a string.
Date: Wed, 29 Jan 2025 19:59:10 +0000
Message-ID: <377801.patch.6a74a14a9fae@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/6a74a14a9faebd3f8c302bdbbc98be134d7ae4f2
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncdns.nix   | 101 +++++++++++-------
 .../services/networking/pdns-recursor.nix     |   9 +-
 2 files changed, 68 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index af309ccba03e..b1b721bb175b 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -1,39 +1,56 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfgs = config.services;
-  cfg  = cfgs.ncdns;
+  cfg = cfgs.ncdns;
 
-  dataDir  = "/var/lib/ncdns";
+  dataDir = "/var/lib/ncdns";
   username = "ncdns";
 
-  valueType = with lib.types; oneOf [ int str bool path ]
-    // { description = "setting type (integer, string, bool or path)"; };
+  valueType =
+    with lib.types;
+    oneOf [
+      int
+      str
+      bool
+      path
+    ]
+    // {
+      description = "setting type (integer, string, bool or path)";
+    };
 
-  configType = with lib.types; attrsOf (nullOr (either valueType configType))
-    // { description = ''
-          ncdns.conf configuration type. The format consists of an
-          attribute set of settings. Each setting can be either `null`,
-          a value or an attribute set. The allowed values are integers,
-          strings, booleans or paths.
-         '';
-       };
+  configType =
+    with lib.types;
+    attrsOf (nullOr (either valueType configType))
+    // {
+      description = ''
+        ncdns.conf configuration type. The format consists of an
+        attribute set of settings. Each setting can be either `null`,
+        a value or an attribute set. The allowed values are integers,
+        strings, booleans or paths.
+      '';
+    };
 
-  configFile = pkgs.runCommand "ncdns.conf"
-    { json = builtins.toJSON cfg.settings;
-      passAsFile = [ "json" ];
-    }
-    "${pkgs.remarshal}/bin/json2toml < $jsonPath > $out";
+  configFile = pkgs.runCommand "ncdns.conf" {
+    json = builtins.toJSON cfg.settings;
+    passAsFile = [ "json" ];
+  } "${pkgs.remarshal}/bin/json2toml < $jsonPath > $out";
 
   defaultFiles = {
-    public  = "${dataDir}/bit.key";
+    public = "${dataDir}/bit.key";
     private = "${dataDir}/bit.private";
-    zonePublic  = "${dataDir}/bit-zone.key";
+    zonePublic = "${dataDir}/bit-zone.key";
     zonePrivate = "${dataDir}/bit-zone.private";
   };
 
   # if all keys are the default value
-  needsKeygen = lib.all lib.id (lib.flip lib.mapAttrsToList cfg.dnssec.keys
-    (n: v: v == lib.getAttr n defaultFiles));
+  needsKeygen = lib.all lib.id (
+    lib.flip lib.mapAttrsToList cfg.dnssec.keys (n: v: v == lib.getAttr n defaultFiles)
+  );
 
   mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
 
@@ -193,17 +210,23 @@ in
 
   };
 
-
   ###### implementation
 
   config = lib.mkIf cfg.enable {
 
     services.pdns-recursor = lib.mkIf cfgs.pdns-recursor.resolveNamecoin {
-      settings.recursor.forward_zones_recurse.bit = "${cfg.address}:${toString cfg.port}";
+      settings.recursor.forward_zones_recurse = lib.mkMerge [
+        {
+          zone = "bit";
+          forwarders = [ "${cfg.address}:${toString cfg.port}" ];
+        }
+      ];
+
       luaConfig =
-        if cfg.dnssec.enable
-          then ''readTrustAnchorsFromFile("${cfg.dnssec.keys.public}")''
-          else ''addNTA("bit", "namecoin DNSSEC disabled")'';
+        if cfg.dnssec.enable then
+          ''readTrustAnchorsFromFile("${cfg.dnssec.keys.public}")''
+        else
+          ''addNTA("bit", "namecoin DNSSEC disabled")'';
     };
 
     # Avoid pdns-recursor not finding the DNSSEC keys
@@ -214,9 +237,9 @@ in
 
     services.ncdns.settings = mkDefaultAttrs {
       ncdns =
-        { # Namecoin RPC
-          namecoinrpcaddress =
-            "${cfgs.namecoind.rpc.address}:${toString cfgs.namecoind.rpc.port}";
+        {
+          # Namecoin RPC
+          namecoinrpcaddress = "${cfgs.namecoind.rpc.address}:${toString cfgs.namecoind.rpc.port}";
           namecoinrpcusername = cfgs.namecoind.rpc.user;
           namecoinrpcpassword = cfgs.namecoind.rpc.password;
 
@@ -228,17 +251,17 @@ in
           # Other
           bind = "${cfg.address}:${toString cfg.port}";
         }
-        // lib.optionalAttrs cfg.dnssec.enable
-        { # DNSSEC
-          publickey  = "../.." + cfg.dnssec.keys.public;
+        // lib.optionalAttrs cfg.dnssec.enable {
+          # DNSSEC
+          publickey = "../.." + cfg.dnssec.keys.public;
           privatekey = "../.." + cfg.dnssec.keys.private;
-          zonepublickey  = "../.." + cfg.dnssec.keys.zonePublic;
+          zonepublickey = "../.." + cfg.dnssec.keys.zonePublic;
           zoneprivatekey = "../.." + cfg.dnssec.keys.zonePrivate;
         };
 
-        # Daemon
-        service.daemon = true;
-        xlog.journal = true;
+      # Daemon
+      service.daemon = true;
+      xlog.journal = true;
     };
 
     users.users.ncdns = {
@@ -246,11 +269,11 @@ in
       group = "ncdns";
       description = "ncdns daemon user";
     };
-    users.groups.ncdns = {};
+    users.groups.ncdns = { };
 
     systemd.services.ncdns = {
       description = "ncdns daemon";
-      after    = [ "namecoind.service" ];
+      after = [ "namecoind.service" ];
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 85043f3d2dba..bf27c411021d 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -227,9 +227,12 @@ in
 
                 forward_zones_recurse = mkOption {
                   type = types.listOf forwardZone;
-                  example = {
-                    eth = "[::1]:5353";
-                  };
+                  example = [
+                    {
+                      zone = "example1.com";
+                      forwarders = [ "[::1]:5300" ];
+                    }
+                  ];
                   default = { };
                   description = ''
                     DNS zones to be forwarded to other recursive servers.
