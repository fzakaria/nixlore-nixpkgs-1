From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tftpd: remove with lib
Date: Mon, 04 Nov 2024 14:55:39 +0000
Message-ID: <353658.patch.7e6a0edf647b@nixpkgs.nixlore.dev>
In-Reply-To: <353658@nixpkgs.nixlore.dev>
References: <353658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353658/commits/7e6a0edf647b2054b1e198f0921d91446b86f77e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tftpd.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/tftpd.nix b/nixos/modules/services/networking/tftpd.nix
index c9c0a2b321d5..d8fe87ad8d78 100644
--- a/nixos/modules/services/networking/tftpd.nix
+++ b/nixos/modules/services/networking/tftpd.nix
@@ -1,15 +1,13 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 {
 
   ###### interface
 
   options = {
 
-    services.tftpd.enable = mkOption {
-      type = types.bool;
+    services.tftpd.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to enable tftpd, a Trivial File Transfer Protocol server.
@@ -17,8 +15,8 @@ with lib;
       '';
     };
 
-    services.tftpd.path = mkOption {
-      type = types.path;
+    services.tftpd.path = lib.mkOption {
+      type = lib.types.path;
       default = "/srv/tftp";
       description = ''
         Where the tftp server files are stored.
@@ -30,11 +28,11 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.tftpd.enable {
+  config = lib.mkIf config.services.tftpd.enable {
 
     services.xinetd.enable = true;
 
-    services.xinetd.services = singleton
+    services.xinetd.services = lib.singleton
       { name = "tftp";
         protocol = "udp";
         server = "${pkgs.netkittftp}/sbin/in.tftpd";
