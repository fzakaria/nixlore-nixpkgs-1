From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/48] nixos/services.radvd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:41 +0000
Message-ID: <361257.patch.3f68a733d195@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/3f68a733d195595be31341b15e85a50a4461056b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/radvd.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/radvd.nix b/nixos/modules/services/networking/radvd.nix
index 0143324a7815..581db04e003d 100644
--- a/nixos/modules/services/networking/radvd.nix
+++ b/nixos/modules/services/networking/radvd.nix
@@ -1,9 +1,5 @@
 # Module for the IPv6 Router Advertisement Daemon.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.radvd;
@@ -18,8 +14,8 @@ in
 
   options.services.radvd = {
 
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
           Whether to enable the Router Advertisement Daemon
@@ -31,10 +27,10 @@ in
         '';
     };
 
-    package = mkPackageOption pkgs "radvd" { };
+    package = lib.mkPackageOption pkgs "radvd" { };
 
-    debugLevel = mkOption {
-      type = types.int;
+    debugLevel = lib.mkOption {
+      type = lib.types.int;
       default = 0;
       example = 5;
       description = ''
@@ -44,8 +40,8 @@ in
         '';
     };
 
-    config = mkOption {
-      type = types.lines;
+    config = lib.mkOption {
+      type = lib.types.lines;
       example =
         ''
           interface eth0 {
@@ -63,7 +59,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.radvd =
       {
