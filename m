From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/librenms: add package option and expose package
Date: Sat, 14 Dec 2024 17:23:50 +0000
Message-ID: <365217.patch.c4d748d54aac@nixpkgs.nixlore.dev>
In-Reply-To: <365217@nixpkgs.nixlore.dev>
References: <365217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365217/commits/c4d748d54aac2428c181dcbfe55895f3e5d26fc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d512e0733898c63e491a7d562d717431ece4c328)
---
 nixos/modules/services/monitoring/librenms.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 1d4eb1e59333..5275d61ecbdf 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -5,7 +5,7 @@ let
   settingsFormat = pkgs.formats.json { };
   configJson = settingsFormat.generate "librenms-config.json" cfg.settings;
 
-  package = pkgs.librenms.override {
+  package = cfg.package.override {
     logDir = cfg.logDir;
     dataDir = cfg.dataDir;
   };
@@ -60,6 +60,18 @@ in
   options.services.librenms = with lib; {
     enable = mkEnableOption "LibreNMS network monitoring system";
 
+    package = lib.mkPackageOption pkgs "librenms" { };
+
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      default = package;
+      defaultText = lib.literalExpression "package";
+      description = ''
+        The final package used by the module. This is the package that has all overrides.
+      '';
+    };
+
     user = mkOption {
       type = types.str;
       default = "librenms";
