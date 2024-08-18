From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/services.dnscache: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:45 +0000
Message-ID: <335631.patch.56576f90e3ec@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/56576f90e3ec6d5d831d2b721bd832960252b162
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/dnscache.nix  | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index 160c7611c6b8..e743d1c54323 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -1,19 +1,16 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.dnscache;
 
   dnscache-root = pkgs.runCommand "dnscache-root" { preferLocalBuild = true; } ''
     mkdir -p $out/{servers,ip}
 
-    ${concatMapStrings (ip: ''
+    ${lib.concatMapStrings (ip: ''
       touch "$out/ip/"${lib.escapeShellArg ip}
     '') cfg.clientIps}
 
-    ${concatStrings (mapAttrsToList (host: ips: ''
-      ${concatMapStrings (ip: ''
+    ${lib.concatStrings (lib.mapAttrsToList (host: ips: ''
+      ${lib.concatMapStrings (ip: ''
         echo ${lib.escapeShellArg ip} >> "$out/servers/"${lib.escapeShellArg host}
       '') ips}
     '') cfg.domainServers)}
@@ -35,33 +32,33 @@ in {
   options = {
     services.dnscache = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = "Whether to run the dnscache caching dns server.";
       };
 
-      ip = mkOption {
+      ip = lib.mkOption {
         default = "0.0.0.0";
-        type = types.str;
+        type = lib.types.str;
         description = "IP address on which to listen for connections.";
       };
 
-      clientIps = mkOption {
+      clientIps = lib.mkOption {
         default = [ "127.0.0.1" ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = "Client IP addresses (or prefixes) from which to accept connections.";
         example = ["192.168" "172.23.75.82"];
       };
 
-      domainServers = mkOption {
+      domainServers = lib.mkOption {
         default = { };
-        type = types.attrsOf (types.listOf types.str);
+        type = lib.types.attrsOf (lib.types.listOf lib.types.str);
         description = ''
           Table of {hostname: server} pairs to use as authoritative servers for hosts (and subhosts).
           If entry for @ is not specified predefined list of root servers is used.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             "@" = ["8.8.8.8" "8.8.4.4"];
             "example.com" = ["192.168.100.100"];
@@ -69,9 +66,9 @@ in {
         '';
       };
 
-      forwardOnly = mkOption {
+      forwardOnly = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to treat root servers (for @) as caching
           servers, requesting addresses the same way a client does. This is
@@ -84,7 +81,7 @@ in {
 
   ###### implementation
 
-  config = mkIf config.services.dnscache.enable {
+  config = lib.mkIf config.services.dnscache.enable {
     environment.systemPackages = [ pkgs.djbdns ];
     users.users.dnscache = {
         isSystemUser = true;
@@ -104,7 +101,7 @@ in {
       '';
       script = ''
         cd /var/lib/dnscache/
-        ${optionalString cfg.forwardOnly "export FORWARDONLY=1"}
+        ${lib.optionalString cfg.forwardOnly "export FORWARDONLY=1"}
         exec ./run
       '';
     };
