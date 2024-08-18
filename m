From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos/services.rsyncd: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:04 +0000
Message-ID: <335631.patch.442fa2e366b5@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/442fa2e366b5661cb5689692ff35d8a149eafd0e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/rsyncd.nix   | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/rsyncd.nix b/nixos/modules/services/network-filesystems/rsyncd.nix
index 49bc7caf2ee4..93dc41c3c956 100644
--- a/nixos/modules/services/network-filesystems/rsyncd.nix
+++ b/nixos/modules/services/network-filesystems/rsyncd.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.rsyncd;
   settingsFormat = pkgs.formats.ini { };
@@ -10,15 +7,15 @@ in {
   options = {
     services.rsyncd = {
 
-      enable = mkEnableOption "the rsync daemon";
+      enable = lib.mkEnableOption "the rsync daemon";
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 873;
-        type = types.port;
+        type = lib.types.port;
         description = "TCP port the daemon will listen on.";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         inherit (settingsFormat) type;
         default = { };
         example = {
@@ -45,9 +42,9 @@ in {
         '';
       };
 
-      socketActivated = mkOption {
+      socketActivated = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = "If enabled Rsync will be socket-activated rather than run persistently.";
       };
 
@@ -55,7 +52,7 @@ in {
   };
 
   imports = (map (option:
-    mkRemovedOptionModule [ "services" "rsyncd" option ]
+    lib.mkRemovedOptionModule [ "services" "rsyncd" option ]
     "This option was removed in favor of `services.rsyncd.settings`.") [
       "address"
       "extraConfig"
@@ -64,7 +61,7 @@ in {
       "group"
     ]);
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.rsyncd.settings.global.port = toString cfg.port;
 
