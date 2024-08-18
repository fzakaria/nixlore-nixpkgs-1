From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/services.netatalk: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:00 +0000
Message-ID: <335631.patch.808c6a991be9@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/808c6a991be9a9742b936b631bc0cb38a8079ef6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/netatalk.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/netatalk.nix b/nixos/modules/services/network-filesystems/netatalk.nix
index d7eef33ad96c..e8c97df3151b 100644
--- a/nixos/modules/services/network-filesystems/netatalk.nix
+++ b/nixos/modules/services/network-filesystems/netatalk.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.netatalk;
   settingsFormat = pkgs.formats.ini { };
@@ -10,15 +7,15 @@ in {
   options = {
     services.netatalk = {
 
-      enable = mkEnableOption "the Netatalk AFP fileserver";
+      enable = lib.mkEnableOption "the Netatalk AFP fileserver";
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 548;
         description = "TCP port to be used for AFP.";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         inherit (settingsFormat) type;
         default = { };
         example = {
@@ -38,8 +35,8 @@ in {
         '';
       };
 
-      extmap = mkOption {
-        type = types.lines;
+      extmap = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           File name extension mappings.
@@ -51,14 +48,14 @@ in {
   };
 
   imports = (map (option:
-    mkRemovedOptionModule [ "services" "netatalk" option ]
+    lib.mkRemovedOptionModule [ "services" "netatalk" option ]
     "This option was removed in favor of `services.netatalk.settings`.") [
       "extraConfig"
       "homes"
       "volumes"
     ]);
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.netatalk.settings.Global = {
       "afp port" = toString cfg.port;
