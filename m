From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/spotifyd: format and replace with lib; by inherit
Date: Thu, 19 Sep 2024 00:18:23 +0000
Message-ID: <342913.patch.5560e0e8c1f8@nixpkgs.nixlore.dev>
In-Reply-To: <342913@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913/commits/5560e0e8c1f81ba079f2bda3baf335d5de73db8f
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 52 ++++++++++++++++-------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 60a7f0fd4e94..9d2160f1c6d3 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -1,18 +1,33 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
+  inherit (lib)
+    id
+    maintainers
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+
   cfg = config.services.spotifyd;
-  toml = pkgs.formats.toml {};
+  toml = pkgs.formats.toml { };
+
   warnConfig =
-    if cfg.config != ""
-    then lib.trace "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead."
-    else id;
+    if cfg.config != "" then
+      lib.trace "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead."
+    else
+      id;
+
   spotifydConf =
-    if cfg.settings != {}
-    then toml.generate "spotify.conf" cfg.settings
-    else warnConfig (pkgs.writeText "spotifyd.conf" cfg.config);
+    if cfg.settings != { } then
+      toml.generate "spotify.conf" cfg.settings
+    else
+      warnConfig (pkgs.writeText "spotifyd.conf" cfg.config);
 in
 {
   options = {
@@ -29,9 +44,11 @@ in
       };
 
       settings = mkOption {
-        default = {};
+        default = { };
         type = toml.type;
-        example = { global.bitrate = 320; };
+        example = {
+          global.bitrate = 320;
+        };
         description = ''
           Configuration for Spotifyd. For syntax and directives, see
           <https://docs.spotifyd.rs/config/File.html>.
@@ -43,7 +60,7 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.config == "" || cfg.settings == {};
+        assertion = cfg.config == "" || cfg.settings == { };
         message = "At most one of the .config attribute and the .settings attribute may be set";
       }
     ];
@@ -51,7 +68,10 @@ in
     systemd.services.spotifyd = {
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
-      after = [ "network-online.target" "sound.target" ];
+      after = [
+        "network-online.target"
+        "sound.target"
+      ];
       description = "spotifyd, a Spotify playing daemon";
       environment.SHELL = "/bin/sh";
       serviceConfig = {
@@ -60,7 +80,7 @@ in
         RestartSec = 12;
         DynamicUser = true;
         CacheDirectory = "spotifyd";
-        SupplementaryGroups = ["audio"];
+        SupplementaryGroups = [ "audio" ];
       };
     };
   };
