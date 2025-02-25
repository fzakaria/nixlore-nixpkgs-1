From: "n0rc" <n0rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/rsyncd: fix ini format for global section
Date: Tue, 25 Feb 2025 17:09:22 +0000
Message-ID: <385064.patch.a17ec3a52a66@nixpkgs.nixlore.dev>
In-Reply-To: <385064@nixpkgs.nixlore.dev>
References: <385064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385064/commits/a17ec3a52a66bc4d2734992d89ea034ab626a97d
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

Fixes #304293

Credits to @nydragon
---
 .../services/network-filesystems/rsyncd.nix   | 47 ++++++++++++-------
 nixos/tests/rsyncd.nix                        | 10 ++--
 2 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/rsyncd.nix b/nixos/modules/services/network-filesystems/rsyncd.nix
index 810ed10b695d..d76f028de9d4 100644
--- a/nixos/modules/services/network-filesystems/rsyncd.nix
+++ b/nixos/modules/services/network-filesystems/rsyncd.nix
@@ -6,7 +6,7 @@
 }:
 let
   cfg = config.services.rsyncd;
-  settingsFormat = pkgs.formats.ini { };
+  settingsFormat = pkgs.formats.iniWithGlobalSection { };
   configFile = settingsFormat.generate "rsyncd.conf" cfg.settings;
 in
 {
@@ -22,33 +22,48 @@ in
       };
 
       settings = lib.mkOption {
-        inherit (settingsFormat) type;
+        type = lib.types.oneOf [
+          settingsFormat.type
+          (pkgs.formats.ini { }).type # Retrocompatibility
+        ];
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
           Configuration for rsyncd. See
           {manpage}`rsyncd.conf(5)`.
         '';
+        apply =
+          val:
+          if (lib.typeOf val == "ini") then
+            {
+              sections = lib.removeAttrs val [ "global" ];
+              globalSection = val.global;
+            }
+          else
+            val;
       };
 
       socketActivated = lib.mkOption {
@@ -81,7 +96,7 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    services.rsyncd.settings.global.port = toString cfg.port;
+    services.rsyncd.settings.globalSection.port = toString cfg.port;
 
     systemd =
       let
diff --git a/nixos/tests/rsyncd.nix b/nixos/tests/rsyncd.nix
index b75b3e011143..9935c0e6c6bf 100644
--- a/nixos/tests/rsyncd.nix
+++ b/nixos/tests/rsyncd.nix
@@ -15,13 +15,15 @@ import ./make-test-python.nix (
               enable = true;
               inherit socketActivated;
               settings = {
-                global = {
+                globalSection = {
                   "reverse lookup" = false;
                   "forward lookup" = false;
                 };
-                tmp = {
-                  path = "/nix/store";
-                  comment = "test module";
+                sections = {
+                  tmp = {
+                    path = "/nix/store";
+                    comment = "test module";
+                  };
                 };
               };
             };
