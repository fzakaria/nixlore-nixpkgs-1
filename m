From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] nixos/services.teleport: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:15 +0000
Message-ID: <361257.patch.4a06df0cc55e@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/4a06df0cc55e88f876ac448b2a8f91c95a55dde7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/teleport.nix  | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index b29679f43d9a..7fce558495f3 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.teleport;
   settingsYaml = pkgs.formats.yaml { };
@@ -9,16 +6,16 @@ in
 {
   options = {
     services.teleport = with lib.types; {
-      enable = mkEnableOption "the Teleport service";
+      enable = lib.mkEnableOption "the Teleport service";
 
-      package = mkPackageOption pkgs "teleport" {
+      package = lib.mkPackageOption pkgs "teleport" {
         example = "teleport_11";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = settingsYaml.type;
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             teleport = {
               nodename = "client";
@@ -45,7 +42,7 @@ in
         '';
       };
 
-      insecure.enable = mkEnableOption ''
+      insecure.enable = lib.mkEnableOption ''
         starting teleport in insecure mode.
 
         This is dangerous!
@@ -56,19 +53,19 @@ in
       '';
 
       diag = {
-        enable = mkEnableOption ''
+        enable = lib.mkEnableOption ''
           endpoints for monitoring purposes.
 
           See <https://goteleport.com/docs/setup/admin/troubleshooting/#troubleshooting/>
         '';
 
-        addr = mkOption {
+        addr = lib.mkOption {
           type = str;
           default = "127.0.0.1";
           description = "Metrics and diagnostics address.";
         };
 
-        port = mkOption {
+        port = lib.mkOption {
           type = port;
           default = 3000;
           description = "Metrics and diagnostics port.";
@@ -77,7 +74,7 @@ in
     };
   };
 
-  config = mkIf config.services.teleport.enable {
+  config = lib.mkIf config.services.teleport.enable {
     environment.systemPackages = [ cfg.package ];
 
     systemd.services.teleport = {
@@ -87,9 +84,9 @@ in
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/teleport start \
-            ${optionalString cfg.insecure.enable "--insecure"} \
-            ${optionalString cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"} \
-            ${optionalString (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"}
+            ${lib.optionalString cfg.insecure.enable "--insecure"} \
+            ${lib.optionalString cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"} \
+            ${lib.optionalString (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"}
         '';
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         LimitNOFILE = 65536;
