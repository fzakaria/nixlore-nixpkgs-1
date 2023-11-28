From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/slskd: don't enable nginx if `nginx.enable` is `false`
Date: Tue, 28 Nov 2023 14:07:30 +0000
Message-ID: <270646.patch.ea084e5739a6@nixpkgs.nixlore.dev>
In-Reply-To: <270646@nixpkgs.nixlore.dev>
References: <270646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270646/commits/ea084e5739a68436cc240aeca5c10b92de1e3138
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this module exposes a `services.slskd.nginx.enable` option for nginx
integration, however that option was never being read and nginx was
incorrectly enabled even when set to `false`.
---
 nixos/modules/services/web-apps/slskd.nix | 66 +++++++++++------------
 1 file changed, 30 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index eb9d68f23fc0..a68038cb7715 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, config, ... }:
+{ lib, pkgs, config, options, ... }:
 
 let
   settingsFormat = pkgs.formats.yaml {};
@@ -10,31 +10,20 @@ in {
 
     package = mkPackageOptionMD pkgs "slskd" { };
 
-    nginx = mkOption {
-      description = lib.mdDoc "options for nginx";
-      example = {
-        enable = true;
-        domain = "example.com";
-        contextPath = "/slskd";
-      };
-      type = submodule ({name, config, ...}: {
-        options = {
-          enable = mkEnableOption "enable nginx as a reverse proxy";
-
-          domainName = mkOption {
-            type = str;
-            description = "Domain you want to use";
-          };
-          contextPath = mkOption {
-            type = types.path;
-            default = "/";
-            description = lib.mdDoc ''
-              The context path, i.e., the last part of the slskd
-              URL. Typically '/' or '/slskd'. Default '/'
-            '';
-          };
-        };
-      });
+    nginx.enable = mkEnableOption "enable nginx as a reverse proxy";
+    nginx.domainName = mkOption {
+      type = str;
+      description = "Domain you want to use";
+      example = "example.com";
+    };
+    nginx.contextPath = mkOption {
+      type = types.path;
+      default = "/";
+      description = lib.mdDoc ''
+        The context path, i.e., the last part of the slskd
+        URL. Typically '/' or '/slskd'. Default '/'
+      '';
+      example = "/slskd";
     };
 
     environmentFile = mkOption {
@@ -143,17 +132,22 @@ in {
     };
 
     # Reverse proxy configuration
-    services.nginx.enable = true;
-    services.nginx.virtualHosts."${cfg.nginx.domainName}" = {
-      forceSSL = true;
-      enableACME = true;
-      locations = {
-        "${cfg.nginx.contextPath}" = {
-          proxyPass = "http://localhost:${toString cfg.settings.web.port}";
-          proxyWebsockets = true;
+    services.nginx = lib.warnIf
+      (options.services.slskd.nginx.domainName.isDefined && options.services.slskd.nginx.enable.highestPrio == (lib.mkOptionDefault { }).priority)
+      "`services.slskd.nginx` has non-default settings, but `enable` is unassigned. Did you forget to set `services.slskd.nginx.enable = true`?"
+      (lib.mkIf cfg.nginx.enable {
+        enable = true;
+        virtualHosts."${cfg.nginx.domainName}" = {
+          forceSSL = true;
+          enableACME = true;
+          locations = {
+            "${cfg.nginx.contextPath}" = {
+              proxyPass = "http://localhost:${toString cfg.settings.web.port}";
+              proxyWebsockets = true;
+            };
+          };
         };
-      };
-    };
+      });
 
     # Hide state & logs
     systemd.tmpfiles.rules = [
