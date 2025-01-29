From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] [pdns-recursor YAML] Apply nixfmt
Date: Wed, 29 Jan 2025 19:59:05 +0000
Message-ID: <377801.patch.f650ba73efde@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/f650ba73efdeb1f379606b01fd4ad2af87295e4d
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 183 +++++++++---------
 1 file changed, 96 insertions(+), 87 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index ebf147c56e36..d57db09e7c86 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -1,9 +1,4 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -13,8 +8,7 @@ let
   configFile = (settingsFormat.generate "recursor.yml" cfg.settings);
 
   settingsFormat = pkgs.formats.yaml { };
-in
-{
+in {
   options.services.pdns-recursor = {
     enable = mkEnableOption "PowerDNS Recursor, a recursive DNS server";
 
@@ -30,9 +24,7 @@ in
             description = ''
               Global carbon configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           dnssec = mkOption {
@@ -66,9 +58,7 @@ in
             description = ''
               Global ecs configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           incoming = mkOption {
@@ -92,10 +82,7 @@ in
                     "fc00::/7"
                     "fe80::/10"
                   ];
-                  example = [
-                    "0.0.0.0/0"
-                    "::/0"
-                  ];
+                  example = [ "0.0.0.0/0" "::/0" ];
                   description = ''
                     IP address ranges of clients allowed to make DNS queries.
                   '';
@@ -103,10 +90,7 @@ in
 
                 listen = mkOption {
                   type = types.listOf types.str;
-                  default = [
-                    "::"
-                    "0.0.0.0"
-                  ];
+                  default = [ "::" "0.0.0.0" ];
                   description = ''
                     IP addresses Recursor DNS server will bind to.
                   '';
@@ -128,9 +112,7 @@ in
             description = ''
               Global logging configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           nod = mkOption {
@@ -138,9 +120,7 @@ in
             description = ''
               Global nod configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           outgoing = mkOption {
@@ -148,9 +128,7 @@ in
             description = ''
               Global outgoing configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           packetcache = mkOption {
@@ -158,9 +136,7 @@ in
             description = ''
               Global packetcache configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           recordcache = mkOption {
@@ -168,9 +144,7 @@ in
             description = ''
               Global recordcache configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           recursor = mkOption {
@@ -198,9 +172,7 @@ in
 
                 forward_zones_recurse = mkOption {
                   type = types.attrs;
-                  example = {
-                    eth = "[::1]:5353";
-                  };
+                  example = { eth = "[::1]:5353"; };
                   default = { };
                   description = ''
                     DNS zones to be forwarded to other recursive servers.
@@ -227,9 +199,7 @@ in
             description = ''
               Global snmp configuration transcribed in YAML format
             '';
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
+            type = types.submodule { freeformType = settingsFormat.type; };
           };
 
           webservice = mkOption {
@@ -258,14 +228,8 @@ in
 
                 allow_from = mkOption {
                   type = types.listOf types.str;
-                  default = [
-                    "127.0.0.1"
-                    "::1"
-                  ];
-                  example = [
-                    "0.0.0.0/0"
-                    "::/0"
-                  ];
+                  default = [ "127.0.0.1" "::1" ];
+                  example = [ "0.0.0.0/0" "::/0" ];
                   description = ''
                     IP address ranges of clients allowed to make API requests.
                   '';
@@ -328,44 +292,89 @@ in
   };
 
   imports = [
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dns" "address"]
-      ["services" "pdns-recursor" "settings" "incoming" "listen"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dns" "allowFrom"]
-      ["services" "pdns-recursor" "settings" "incoming" "allow_from"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dns" "port"]
-      ["services" "pdns-recursor" "settings" "incoming" "port"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "api" "address"]
-      ["services" "pdns-recursor" "settings" "webservice" "address"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "api" "allowFrom"]
-      ["services" "pdns-recursor" "settings" "webservice" "allow_from"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "api" "port"]
-      ["services" "pdns-recursor" "settings" "webservice" "port"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "exportHosts"]
-      ["services" "pdns-recursor" "settings" "recursor" "export_etc_hosts"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "forwardZones"]
-      ["services" "pdns-recursor" "settings" "recursor" "forward_zones"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "forwardZonesRecurse"]
-      ["services" "pdns-recursor" "settings" "recursor" "forward_zones_recurse"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "serveRFC1918"]
-      ["services" "pdns-recursor" "settings" "recursor" "serve_rfc1918"])
-    (mkRenamedOptionModule
-      ["services" "pdns-recursor" "dnssecValidation"]
-      ["services" "pdns-recursor" "settings" "dnssec" "validation"])
-    (mkRemovedOptionModule [
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "dns" "address" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "incoming"
+      "listen"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "dns" "allowFrom" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "incoming"
+      "allow_from"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "dns" "port" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "incoming"
+      "port"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "api" "address" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "webservice"
+      "address"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "api" "allowFrom" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "webservice"
+      "allow_from"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "api" "port" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "webservice"
+      "port"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "exportHosts" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "recursor"
+      "export_etc_hosts"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "forwardZones" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "recursor"
+      "forward_zones"
+    ])
+    (mkRenamedOptionModule [
+      "services"
+      "pdns-recursor"
+      "forwardZonesRecurse"
+    ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "recursor"
+      "forward_zones_recurse"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "serveRFC1918" ] [
+      "services"
+      "pdns-recursor"
+      "settings"
+      "recursor"
+      "serve_rfc1918"
+    ])
+    (mkRenamedOptionModule [ "services" "pdns-recursor" "dnssecValidation" ] [
       "services"
       "pdns-recursor"
-      "extraConfig"
-    ] "Declare additional parameters in the format following the YAML format of the official documentation in services.pdns-recursor.settings.")
+      "settings"
+      "dnssec"
+      "validation"
+    ])
+    (mkRemovedOptionModule [ "services" "pdns-recursor" "extraConfig" ]
+      "Declare additional parameters in the format following the YAML format of the official documentation in services.pdns-recursor.settings.")
   ];
 
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
