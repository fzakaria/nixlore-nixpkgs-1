From: "n0rc" <n0rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rsyncd: fix ini format for global section
Date: Tue, 25 Feb 2025 16:33:56 +0000
Message-ID: <385061.patch.5c2d6da6986a@nixpkgs.nixlore.dev>
In-Reply-To: <385061@nixpkgs.nixlore.dev>
References: <385061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385061/commits/5c2d6da6986a01282f386511b48989c58c5ca64d
X-GitHub-Login: n0rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the manpage the rsyncd.conf has a global section without a
module header. Settings for listening port or bind address must be put
there and will not work if defined in a global submodule (i.e. below a
"[global]" header).
This commit changes the ini format generator for the rsyncd service to
allow a global section in the config file without a submodule header.
---
 .../services/network-filesystems/rsyncd.nix   | 34 +++++++++++--------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/rsyncd.nix b/nixos/modules/services/network-filesystems/rsyncd.nix
index 810ed10b695d..c23faae916d5 100644
--- a/nixos/modules/services/network-filesystems/rsyncd.nix
+++ b/nixos/modules/services/network-filesystems/rsyncd.nix
@@ -6,10 +6,11 @@
 }:
 let
   cfg = config.services.rsyncd;
-  settingsFormat = pkgs.formats.ini { };
+  settingsFormat = pkgs.formats.iniWithGlobalSection { };
   configFile = settingsFormat.generate "rsyncd.conf" cfg.settings;
 in
 {
+
   options = {
     services.rsyncd = {
 
@@ -25,24 +26,27 @@ in
         inherit (settingsFormat) type;
         default = { };
         example = {
-          global = {
+          globalSection = {
             uid = "nobody";
             gid = "nobody";
             "use chroot" = true;
             "max connections" = 4;
+            address = "0.0.0.0";
           };
-          ftp = {
-            path = "/var/ftp/./pub";
-            comment = "whole ftp area";
-          };
-          cvs = {
-            path = "/data/cvs";
-            comment = "CVS repository (requires authentication)";
-            "auth users" = [
-              "tridge"
-              "susan"
-            ];
-            "secrets file" = "/etc/rsyncd.secrets";
+          sections = {
+            ftp = {
+              path = "/var/ftp/./pub";
+              comment = "whole ftp area";
+            };
+            cvs = {
+              path = "/data/cvs";
+              comment = "CVS repository (requires authentication)";
+              "auth users" = [
+                "tridge"
+                "susan"
+              ];
+              "secrets file" = "/etc/rsyncd.secrets";
+            };
           };
         };
         description = ''
@@ -81,7 +85,7 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    services.rsyncd.settings.global.port = toString cfg.port;
+    services.rsyncd.settings.globalSection.port = toString cfg.port;
 
     systemd =
       let
