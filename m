From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fluidd: add support for base url
Date: Sun, 15 Jun 2025 02:44:32 +0000
Message-ID: <416850.patch.127cfb883596@nixpkgs.nixlore.dev>
In-Reply-To: <416850@nixpkgs.nixlore.dev>
References: <416850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416850/commits/127cfb88359631a8a0515a573538104b7c9fc7ea
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix  | 15 +++++++++++++
 nixos/modules/services/web-apps/fluidd.nix | 26 ++++++++++++++++------
 pkgs/by-name/fl/fluidd/package.nix         | 17 +++++++++++---
 3 files changed, 48 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 9c6067634209..6a0607a469a5 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -80,6 +80,16 @@ in
         description = "The port to listen on.";
       };
 
+      routePrefix = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "/moonraker/";
+        description = ''
+          A prefix prepended to the path for each HTTP endpoint.
+          Must start and end with a slash.
+        '';
+      };
+
       settings = lib.mkOption {
         type = format.type;
         default = { };
@@ -219,6 +229,11 @@ in
       # is not located in the moonraker config directory.
       file_manager.check_klipper_config_path = lib.mkIf (!config.services.klipper.mutableConfig) false;
 
+      # create route_prefix if user has set it.
+      server = lib.mkIf (cfg.routePrefix != null) {
+        route_prefix = "${lib.strings.removeSuffix "/" cfg.routePrefix}";
+      };
+
       # enable analysis with our own klipper-estimator, disable updating it
       analysis = lib.mkIf (cfg.analysis.enable) {
         platform = "linux";
diff --git a/nixos/modules/services/web-apps/fluidd.nix b/nixos/modules/services/web-apps/fluidd.nix
index ca418af63fca..4cea2512e5d2 100644
--- a/nixos/modules/services/web-apps/fluidd.nix
+++ b/nixos/modules/services/web-apps/fluidd.nix
@@ -13,7 +13,19 @@ in
   options.services.fluidd = {
     enable = mkEnableOption "Fluidd, a Klipper web interface for managing your 3d printer";
 
-    package = mkPackageOption pkgs "fluidd" { };
+    baseUrl = mkOption {
+      type = types.str;
+      default = "/";
+      example = "/fluidd/";
+      description = ''
+        Base URL path for the fluidd web interface.
+        Must start and end with a slash if not "/".
+      '';
+    };
+
+    package = (mkPackageOption pkgs "fluidd" { }) // {
+      apply = pkg: if cfg.baseUrl != "/" then pkg.override { baseUrl = cfg.baseUrl; } else pkg;
+    };
 
     hostName = mkOption {
       type = types.str;
@@ -42,18 +54,18 @@ in
         {
           root = mkForce "${cfg.package}/share/fluidd/htdocs";
           locations = {
-            "/" = {
+            "${cfg.baseUrl}" = {
               index = "index.html";
-              tryFiles = "$uri $uri/ /index.html";
+              tryFiles = "$uri $uri/ ${cfg.baseUrl}index.html";
             };
-            "/index.html".extraConfig = ''
+            "${cfg.baseUrl}index.html".extraConfig = ''
               add_header Cache-Control "no-store, no-cache, must-revalidate";
             '';
-            "/websocket" = {
+            "${cfg.baseUrl}websocket" = {
               proxyWebsockets = true;
-              proxyPass = "http://fluidd-apiserver/websocket";
+              proxyPass = "http://fluidd-apiserver${moonraker.routePrefix or "/"}websocket";
             };
-            "~ ^/(printer|api|access|machine|server)/" = {
+            "~ ^${cfg.baseUrl}(printer|api|access|machine|server)/" = {
               proxyWebsockets = true;
               proxyPass = "http://fluidd-apiserver$request_uri";
             };
diff --git a/pkgs/by-name/fl/fluidd/package.nix b/pkgs/by-name/fl/fluidd/package.nix
index 7ea445a94baa..d59b4b82fa21 100644
--- a/pkgs/by-name/fl/fluidd/package.nix
+++ b/pkgs/by-name/fl/fluidd/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   replaceVars,
   nixosTests,
+  baseUrl ? "/",
 }:
 
 buildNpmPackage rec {
@@ -25,12 +26,22 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-ZOsPUON9/bBvSrc432SGHEKKLl9ZVCq9/Nkr9Xxba/g=";
 
+  npmBuildFlags =
+    [ ]
+    ++ lib.optionals (baseUrl != "/") [
+      "--"
+      "--base"
+      "${lib.strings.removeSuffix "/" baseUrl}/"
+    ];
+
   installPhase = ''
-    mkdir -p $out/share/fluidd
-    cp -r dist $out/share/fluidd/htdocs
+    mkdir -p $(dirname $out/share/fluidd/htdocs${baseUrl})
+    cp -r ./dist $out/share/fluidd/htdocs${baseUrl}
   '';
 
-  passthru.tests = { inherit (nixosTests) fluidd; };
+  passthru.tests = {
+    inherit (nixosTests) fluidd;
+  };
 
   meta = with lib; {
     description = "Klipper web interface";
