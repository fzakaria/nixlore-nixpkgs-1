From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] format is not backward compatible
Date: Wed, 29 Jan 2025 19:59:11 +0000
Message-ID: <377801.patch.1ee2ca2d7708@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/1ee2ca2d7708880b3badbaab29d295653d79e1b4
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix        | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index bf27c411021d..306ce7e6b88a 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -26,6 +26,16 @@ let
 
   settingsFormat = pkgs.formats.yaml { };
 
+  forwardZoneMkChange =
+    field: config:
+    let
+      value = getAttrFromPath [ "services" "pdns-recursor" field ] config;
+    in
+    mapAttrsToList (zone: uri: {
+      inherit zone;
+      forwarders = [ uri ];
+    }) value;
+
   forwardZone = types.submodule {
     options = {
       zone = mkOption {
@@ -428,7 +438,7 @@ in
         "export_etc_hosts"
       ]
     )
-    (mkRenamedOptionModule
+    (mkChangedOptionModule
       [ "services" "pdns-recursor" "forwardZones" ]
       [
         "services"
@@ -437,8 +447,9 @@ in
         "recursor"
         "forward_zones"
       ]
+      (forwardZoneMkChange "forwardZones")
     )
-    (mkRenamedOptionModule
+    (mkChangedOptionModule
       [
         "services"
         "pdns-recursor"
@@ -451,6 +462,7 @@ in
         "recursor"
         "forward_zones_recurse"
       ]
+      (forwardZoneMkChange "forwardZonesRecurse")
     )
     (mkRenamedOptionModule
       [ "services" "pdns-recursor" "serveRFC1918" ]
