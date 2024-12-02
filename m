From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/53] nixos/services.mjpg-streamer: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:19 +0000
Message-ID: <361256.patch.6b755b361fbf@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/6b755b361fbf0a616b91a7b11401c53e42a6ba1a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/mjpg-streamer.nix     | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/mjpg-streamer.nix b/nixos/modules/services/networking/mjpg-streamer.nix
index 4f0747d8a262..449043ff2070 100644
--- a/nixos/modules/services/networking/mjpg-streamer.nix
+++ b/nixos/modules/services/networking/mjpg-streamer.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.mjpg-streamer;
@@ -18,18 +15,18 @@ in
 
     services.mjpg-streamer = {
 
-      enable = mkEnableOption "mjpg-streamer webcam streamer";
+      enable = lib.mkEnableOption "mjpg-streamer webcam streamer";
 
-      inputPlugin = mkOption {
-        type = types.str;
+      inputPlugin = lib.mkOption {
+        type = lib.types.str;
         default = "input_uvc.so";
         description = ''
           Input plugin. See plugins documentation for more information.
         '';
       };
 
-      outputPlugin = mkOption {
-        type = types.str;
+      outputPlugin = lib.mkOption {
+        type = lib.types.str;
         default = "output_http.so -w @www@ -n -p 5050";
         description = ''
           Output plugin. `@www@` is substituted for default mjpg-streamer www directory.
@@ -37,14 +34,14 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "mjpg-streamer";
         description = "mjpg-streamer user name.";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "video";
         description = "mjpg-streamer group name.";
       };
@@ -53,9 +50,9 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    users.users = optionalAttrs (cfg.user == "mjpg-streamer") {
+    users.users = lib.optionalAttrs (cfg.user == "mjpg-streamer") {
       mjpg-streamer = {
         uid = config.ids.uids.mjpg-streamer;
         group = cfg.group;
