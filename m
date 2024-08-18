From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixos/services.autossh: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:19 +0000
Message-ID: <335631.patch.d86180395286@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/d861803952869d31fa9938a203b25c94f74ec6de
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/autossh.nix | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 245f2bfc2cf3..f8934845c28e 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.autossh;
@@ -16,21 +13,21 @@ in
 
     services.autossh = {
 
-      sessions = mkOption {
-        type = types.listOf (types.submodule {
+      sessions = lib.mkOption {
+        type = lib.types.listOf (lib.types.submodule {
           options = {
-            name = mkOption {
-              type = types.str;
+            name = lib.mkOption {
+              type = lib.types.str;
               example = "socks-peer";
               description = "Name of the local AutoSSH session";
             };
-            user = mkOption {
-              type = types.str;
+            user = lib.mkOption {
+              type = lib.types.str;
               example = "bill";
               description = "Name of the user the AutoSSH session should run as";
             };
-            monitoringPort = mkOption {
-              type = types.int;
+            monitoringPort = lib.mkOption {
+              type = lib.types.int;
               default = 0;
               example = 20000;
               description = ''
@@ -39,8 +36,8 @@ in
                 style monitoring
               '';
             };
-            extraArguments = mkOption {
-              type = types.separatedString " ";
+            extraArguments = lib.mkOption {
+              type = lib.types.separatedString " ";
               example = "-N -D4343 bill@socks.example.net";
               description = ''
                 Arguments to be passed to AutoSSH and retransmitted to SSH
@@ -75,7 +72,7 @@ in
 
   ###### implementation
 
-  config = mkIf (cfg.sessions != []) {
+  config = lib.mkIf (cfg.sessions != []) {
 
     systemd.services =
 
