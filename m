From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] nixos/services.u9fs: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:08 +0000
Message-ID: <335631.patch.43235a1a61df@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/43235a1a61df6a0948db4f3b05bf4745d1cb86c5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/u9fs.nix     | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/u9fs.nix b/nixos/modules/services/network-filesystems/u9fs.nix
index 2233d6f2a60d..346705f5e3d0 100644
--- a/nixos/modules/services/network-filesystems/u9fs.nix
+++ b/nixos/modules/services/network-filesystems/u9fs.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.u9fs;
 in
@@ -11,14 +8,14 @@ in
 
     services.u9fs = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to run the u9fs 9P server for Unix.";
       };
 
-      listenStreams = mkOption {
-        type = types.listOf types.str;
+      listenStreams = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "564" ];
         example = [ "192.168.16.1:564" ];
         description = ''
@@ -27,14 +24,14 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "nobody";
         description = "User to run u9fs under.";
       };
 
-      extraArgs = mkOption {
-        type = types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = "-a none";
         description = ''
@@ -47,7 +44,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd = {
       sockets.u9fs = {
