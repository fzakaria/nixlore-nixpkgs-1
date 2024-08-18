From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] nixos/services.gsignond: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:19 +0000
Message-ID: <335603.patch.42f3c5235887@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/42f3c52358874c8f2c1dfcd0cb9e19c6724f8a9c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gsignond.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/desktops/gsignond.nix b/nixos/modules/services/desktops/gsignond.nix
index 465acd73fa64..c21d3f0aafd8 100644
--- a/nixos/modules/services/desktops/gsignond.nix
+++ b/nixos/modules/services/desktops/gsignond.nix
@@ -1,15 +1,11 @@
 # Accounts-SSO gSignOn daemon
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   package = pkgs.gsignond.override { plugins = config.services.gsignond.plugins; };
 in
 {
 
-  meta.maintainers = teams.pantheon.members;
+  meta.maintainers = lib.teams.pantheon.members;
 
   ###### interface
 
@@ -17,8 +13,8 @@ in
 
     services.gsignond = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable gSignOn daemon, a DBus service
@@ -26,8 +22,8 @@ in
         '';
       };
 
-      plugins = mkOption {
-        type = types.listOf types.package;
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [];
         description = ''
           What plugins to use with the gSignOn daemon.
@@ -37,7 +33,7 @@ in
   };
 
   ###### implementation
-  config = mkIf config.services.gsignond.enable {
+  config = lib.mkIf config.services.gsignond.enable {
     environment.etc."gsignond.conf".source = "${package}/etc/gsignond.conf";
     services.dbus.packages = [ package ];
   };
