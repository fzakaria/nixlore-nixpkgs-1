From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] nixos/services.tinyproxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:19 +0000
Message-ID: <361257.patch.e209fe15e6f0@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/e209fe15e6f0b654469e12c8da14cfcc676738a4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tinyproxy.nix | 39 +++++++++----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index 6e07c6a541e9..dd827d7f55f5 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -1,16 +1,13 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.tinyproxy;
   mkValueStringTinyproxy = with lib; v:
         if true  ==         v then "yes"
         else if false ==    v then "no"
         else if types.path.check v then ''"${v}"''
-        else generators.mkValueStringDefault {} v;
+        else lib.generators.mkValueStringDefault {} v;
   mkKeyValueTinyproxy = {
-    mkValueString ? mkValueStringDefault {}
+    mkValueString ? lib.generators.mkValueStringDefault {}
   }: sep: k: v:
     if null     ==  v then ""
     else "${lib.strings.escape [sep] k}${sep}${mkValueString v}";
@@ -28,12 +25,12 @@ in
 
   options = {
     services.tinyproxy = {
-      enable = mkEnableOption "Tinyproxy daemon";
-      package = mkPackageOption pkgs "tinyproxy" {};
-      settings = mkOption {
+      enable = lib.mkEnableOption "Tinyproxy daemon";
+      package = lib.mkPackageOption pkgs "tinyproxy" {};
+      settings = lib.mkOption {
         description = "Configuration for [tinyproxy](https://tinyproxy.github.io/).";
         default = { };
-        example = literalExpression ''{
+        example = lib.literalExpression ''{
           Port 8888;
           Listen 127.0.0.1;
           Timeout 600;
@@ -41,32 +38,32 @@ in
           Anonymous = ['"Host"' '"Authorization"'];
           ReversePath = '"/example/" "http://www.example.com/"';
         }'';
-        type = types.submodule ({name, ...}: {
+        type = lib.types.submodule ({name, ...}: {
           freeformType = settingsFormat.type;
           options = {
-            Listen = mkOption {
-              type = types.str;
+            Listen = lib.mkOption {
+              type = lib.types.str;
               default = "127.0.0.1";
               description = ''
               Specify which address to listen to.
               '';
             };
-            Port = mkOption {
-              type = types.int;
+            Port = lib.mkOption {
+              type = lib.types.int;
               default = 8888;
               description = ''
               Specify which port to listen to.
               '';
             };
-            Anonymous = mkOption {
-              type = types.listOf types.str;
+            Anonymous = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
               default = [];
               description = ''
               If an `Anonymous` keyword is present, then anonymous proxying is enabled. The headers listed with `Anonymous` are allowed through, while all others are denied. If no Anonymous keyword is present, then all headers are allowed through. You must include quotes around the headers.
               '';
             };
-            Filter = mkOption {
-              type = types.nullOr types.path;
+            Filter = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
               default = null;
               description = ''
               Tinyproxy supports filtering of web sites based on URLs or domains. This option specifies the location of the file containing the filter rules, one rule per line.
@@ -77,7 +74,7 @@ in
       };
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.tinyproxy = {
       description = "TinyProxy daemon";
       after = [ "network.target" ];
@@ -86,7 +83,7 @@ in
         User = "tinyproxy";
         Group = "tinyproxy";
         Type = "simple";
-        ExecStart = "${getExe cfg.package} -d -c ${configFile}";
+        ExecStart = "${lib.getExe cfg.package} -d -c ${configFile}";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
         KillSignal = "SIGINT";
         TimeoutStopSec = "30s";
@@ -100,5 +97,5 @@ in
     };
     users.groups.tinyproxy = {};
   };
-  meta.maintainers = with maintainers; [ tcheronneau ];
+  meta.maintainers = with lib.maintainers; [ tcheronneau ];
 }
