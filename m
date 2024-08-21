From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixfmt redfish.nix
Date: Wed, 21 Aug 2024 12:50:16 +0000
Message-ID: <336321.patch.56ca21851ba2@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/56ca21851ba2ae2ce0e3c0718bbac4060075ffda
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/redfish.nix          | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
index f42b2d3c5e74..7a4e52e837d5 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
@@ -1,4 +1,10 @@
-{ config, lib, pkgs, options, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
 
 let
   cfg = config.services.prometheus.exporters.redfish;
@@ -10,7 +16,7 @@ let
     concatStringsSep
     optionalAttrs
     ;
-  settingsFormat = pkgs.formats.yaml {};
+  settingsFormat = pkgs.formats.yaml { };
   configFile = settingsFormat.generate "redfish-config.yml" cfg.settings;
 in
 {
@@ -18,7 +24,7 @@ in
   extraOpts = {
     settings = mkOption {
       type = settingsFormat.type;
-      default = {};
+      default = { };
       description = ''
         Configuration for redfish_exporter, see
         <https://github.com/jenningsloy318/redfish_exporter>
@@ -27,7 +33,13 @@ in
     };
 
     loglevel = mkOption {
-      type = types.enum [ "debug" "info" "warn" "error" "fatal" ];
+      type = types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+        "fatal"
+      ];
       default = "info";
       description = ''
         Only log messages with the given severity or above. Valid levels: [debug, info, warn, error, fatal].
