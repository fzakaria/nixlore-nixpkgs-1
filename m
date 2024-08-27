From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/56] nixos/services.zerobin: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:01 +0000
Message-ID: <337780.patch.e3b588a31909@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/e3b588a31909320a201cf785aa3173b369296ef4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerobin.nix | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/zerobin.nix b/nixos/modules/services/networking/zerobin.nix
index 35548f34f554..1c09d79dd946 100644
--- a/nixos/modules/services/networking/zerobin.nix
+++ b/nixos/modules/services/networking/zerobin.nix
@@ -4,7 +4,6 @@
   lib,
   ...
 }:
-with lib;
 let
   cfg = config.services.zerobin;
 
@@ -17,34 +16,34 @@ in
 {
   options = {
     services.zerobin = {
-      enable = mkEnableOption "0bin";
+      enable = lib.mkEnableOption "0bin";
 
-      dataDir = mkOption {
-        type = types.str;
+      dataDir = lib.mkOption {
+        type = lib.types.str;
         default = "/var/lib/zerobin";
         description = ''
           Path to the 0bin data directory
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "zerobin";
         description = ''
           The user 0bin should run as
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "zerobin";
         description = ''
           The group 0bin should run as
         '';
       };
 
-      listenPort = mkOption {
-        type = types.int;
+      listenPort = lib.mkOption {
+        type = lib.types.int;
         default = 8000;
         example = 1357;
         description = ''
@@ -52,8 +51,8 @@ in
         '';
       };
 
-      listenAddress = mkOption {
-        type = types.str;
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
         default = "localhost";
         example = "127.0.0.1";
         description = ''
@@ -61,8 +60,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example = ''
           MENU = (
@@ -78,8 +77,8 @@ in
     };
   };
 
-  config = mkIf (cfg.enable) {
-    users.users.${cfg.user} = optionalAttrs (cfg.user == "zerobin") {
+  config = lib.mkIf (cfg.enable) {
+    users.users.${cfg.user} = lib.optionalAttrs (cfg.user == "zerobin") {
       isSystemUser = true;
       group = cfg.group;
       home = cfg.dataDir;
