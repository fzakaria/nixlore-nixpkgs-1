From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/56] nixos/security.rtkit: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:17 +0000
Message-ID: <337780.patch.223a09d9186a@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/223a09d9186a5a2f39126a11b195254db3d38f63
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index 99826c6e8891..61ea92b02fb3 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -1,10 +1,6 @@
 # A module for ‘rtkit’, a DBus system service that hands out realtime
 # scheduling priority to processes that ask for it.
-
 { config, lib, pkgs, utils, ... }:
-
-with lib;
-
 let
   cfg = config.security.rtkit;
   package = pkgs.rtkit;
@@ -13,8 +9,8 @@ in {
 
   options = {
 
-    security.rtkit.enable = mkOption {
-      type = types.bool;
+    security.rtkit.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to enable the RealtimeKit system service, which hands
@@ -24,8 +20,8 @@ in {
       '';
     };
 
-    security.rtkit.args = mkOption {
-      type = types.listOf types.str;
+    security.rtkit.args = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       description = ''
         Command-line options for `rtkit-daemon`.
@@ -39,7 +35,7 @@ in {
   };
 
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     security.polkit.enable = true;
 
