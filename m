From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] ran treefmt
Date: Sat, 14 Jun 2025 02:01:10 +0000
Message-ID: <416571.patch.1b9e0bdd89dc@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/1b9e0bdd89dc89db4f4ebf3fc122a9dc2bd0cfcd
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/proxy-ns.nix  | 90 ++++++++++++-------
 pkgs/by-name/pr/proxy-ns/package.nix          | 11 ++-
 2 files changed, 66 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 7037e94b7bf3..abf17aa4c8f2 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
 
   cfg = config.services.proxy-ns;
@@ -10,41 +15,60 @@ in
 {
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
-    config = lib.mkOption { type = (with lib.types;  nullOr (attrsOf unspecified) ); description = ""; example = {
-         tun_name = "default";
-         tun_ip = "10.0.0.1/24";
-         socks5_address = "127.0.0.1:1080";
-         tun_ip6 = "fc00::1/7";
-         username = "";
-         password = "";
-         fake_dns = true;
-         fake_network = "240.0.0.0/4";
-         dns_server = "9.9.9.9";
-    };  };
-    configFile = lib.mkOption { type = lib.types.nullOr lib.types.path; description = "path to your config.json"; default = null; };
+    config = lib.mkOption {
+      type = (with lib.types; nullOr (attrsOf unspecified));
+      description = "";
+      example = {
+        tun_name = "default";
+        tun_ip = "10.0.0.1/24";
+        socks5_address = "127.0.0.1:1080";
+        tun_ip6 = "fc00::1/7";
+        username = "";
+        password = "";
+        fake_dns = true;
+        fake_network = "240.0.0.0/4";
+        dns_server = "9.9.9.9";
+      };
+    };
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      description = "path to your config.json";
+      default = null;
+    };
     package = lib.mkPackageOption pkgs "proxy-ns" { };
   };
-  config =
-    lib.mkIf cfg.enable {
-      assertions = [{ assertion = isNull cfg.config != isNull cfg.configFile; message = "can't have both setting and settingFile defined "; }];
-      environment.systemPackages = [ cfg.package ];
-      environment.etc.proxy-ns  = let
-      _enable = {
-        enable = true;
-        target = "proxy-ns/config.json";
-      };
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = isNull cfg.config != isNull cfg.configFile;
+        message = "can't have both setting and settingFile defined ";
+      }
+    ];
+    environment.systemPackages = [ cfg.package ];
+    environment.etc.proxy-ns =
+      let
+        _enable = {
+          enable = true;
+          target = "proxy-ns/config.json";
+        };
       in
-        if ! isNull cfg.config then {
+      if !isNull cfg.config then
+        {
           source = config_path;
-        } // _enable else
-          if ! isNull cfg.configFile then {
-            source = cfg.configFile;
-          } // _enable else { };
-      security.wrappers.proxy-ns = {
-        source = "${cfg.package}/bin/proxy-ns";
-        owner = "root";
-        group = "root";
-        capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
-      };
+        }
+        // _enable
+      else if !isNull cfg.configFile then
+        {
+          source = cfg.configFile;
+        }
+        // _enable
+      else
+        { };
+    security.wrappers.proxy-ns = {
+      source = "${cfg.package}/bin/proxy-ns";
+      owner = "root";
+      group = "root";
+      capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
     };
+  };
 }
diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index a9c94252c4cc..d8db9142879b 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -1,5 +1,9 @@
 #https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
-{ buildGoModule, fetchFromGitHub, lib }:
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
 let
   proxyns = buildGoModule rec {
     name = "proxy-ns";
@@ -11,7 +15,10 @@ let
       rev = "v${version}";
       hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
     };
-    ldflags = [ "-s" "-w" ];
+    ldflags = [
+      "-s"
+      "-w"
+    ];
     GOFLAGS = [
       "-buildvcs=false"
       #"-trimpath" added by default by buildGoModule
