From: "Martin J. Andersen" <69694841+Martin-Joe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filebrowser: add user and group options
Date: Sat, 31 May 2025 12:10:21 +0000
Message-ID: <412653.patch.c7ddf0b314ca@nixpkgs.nixlore.dev>
In-Reply-To: <412653@nixpkgs.nixlore.dev>
References: <412653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412653/commits/c7ddf0b314ca1139015cef4cfea5d8b36477675c
X-GitHub-Login: Martin-Joe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/filebrowser.nix | 52 +++++++++++++++----
 1 file changed, 41 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
index 2556f1af9b32..749bdfc21227 100644
--- a/nixos/modules/services/web-apps/filebrowser.nix
+++ b/nixos/modules/services/web-apps/filebrowser.nix
@@ -7,8 +7,8 @@
 }:
 let
   cfg = config.services.filebrowser;
-  inherit (lib) types;
   format = pkgs.formats.json { };
+  inherit (lib) types;
 in
 {
   options = {
@@ -17,6 +17,18 @@ in
 
       package = lib.mkPackageOption pkgs "filebrowser" { };
 
+      user = lib.mkOption {
+        type = types.str;
+        default = "filebrowser";
+        description = "User account under which FileBrowser runs.";
+      };
+
+      group = lib.mkOption {
+        type = types.str;
+        default = "filebrowser";
+        description = "Group under which FileBrowser runs.";
+      };
+
       openFirewall = lib.mkEnableOption "opening firewall ports for FileBrowser";
 
       settings = lib.mkOption {
@@ -96,7 +108,9 @@ in
           CacheDirectory = "filebrowser";
           WorkingDirectory = cfg.settings.root;
 
-          DynamicUser = true;
+          User = cfg.user;
+          Group = cfg.group;
+          UMask = "0077";
 
           NoNewPrivileges = true;
           PrivateDevices = true;
@@ -117,15 +131,31 @@ in
         };
       };
 
-      tmpfiles.settings.filebrowser =
-        lib.genAttrs
-          [
-            cfg.settings.root
-            (builtins.dirOf cfg.settings.database)
-          ]
-          (_: {
-            d.mode = "0700";
-          });
+      tmpfiles.settings.filebrowser = {
+        "${cfg.settings.root}".d = {
+          inherit (cfg) user group;
+          mode = "0700";
+        };
+        "${cfg.settings.cache-dir}".d = {
+          inherit (cfg) user group;
+          mode = "0700";
+        };
+        "${builtins.dirOf cfg.settings.database}".d = {
+          inherit (cfg) user group;
+          mode = "0700";
+        };
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "filebrowser") {
+      filebrowser = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "filebrowser") {
+      filebrowser = { };
     };
 
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
