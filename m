From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/48] nixos/services.squid: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:03 +0000
Message-ID: <361257.patch.0af9f4d858f5@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/0af9f4d858f5b5dc9429e195dfc9f2da7a9ba329
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/squid.nix | 29 +++++++++------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
index 4865718b24f7..83c9d5a0b784 100644
--- a/nixos/modules/services/networking/squid.nix
+++ b/nixos/modules/services/networking/squid.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.squid;
@@ -82,7 +79,7 @@ let
 
     # Squid normally listens to port 3128
     http_port ${
-      optionalString (cfg.proxyAddress != null) "${cfg.proxyAddress}:"
+      lib.optionalString (cfg.proxyAddress != null) "${cfg.proxyAddress}:"
     }${toString cfg.proxyPort}
 
     # Leave coredumps in the first cache dir
@@ -105,28 +102,28 @@ in
 
     services.squid = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to run squid web proxy.";
       };
 
-      package = mkPackageOption pkgs "squid" { };
+      package = lib.mkPackageOption pkgs "squid" { };
 
-      proxyAddress = mkOption {
-        type = types.nullOr types.str;
+      proxyAddress = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = "IP address on which squid will listen.";
       };
 
-      proxyPort = mkOption {
-        type = types.int;
+      proxyPort = lib.mkOption {
+        type = lib.types.int;
         default = 3128;
         description = "TCP port on which squid will listen.";
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Squid configuration. Contents will be added
@@ -134,8 +131,8 @@ in
         '';
       };
 
-      configText = mkOption {
-        type = types.nullOr types.lines;
+      configText = lib.mkOption {
+        type = lib.types.nullOr lib.types.lines;
         default = null;
         description = ''
           Verbatim contents of squid.conf. If null (default), use the
@@ -147,7 +144,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.squid = {
       isSystemUser = true;
