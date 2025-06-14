From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] test typo
Date: Sat, 14 Jun 2025 02:01:05 +0000
Message-ID: <416571.patch.6905f7b55a50@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/6905f7b55a5069071d8ae92156c5537cc07b3212
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/proxy-ns.nix  | 59 +++++++++++--------
 pkgs/by-name/pr/proxy-ns/package.nix          |  4 +-
 2 files changed, 38 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 93af312aad09..501077a12068 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -1,38 +1,51 @@
 { config, lib, pkgs, ... }:
 let
-  mkConfig =
-    { tun_name
-    , tun_ip
-    , socks5_address
-    , username ? ""
-    , password ? ""
-    , fake_dns ? false
-    , fake_network ? ""
-    , dns_server ? ""
-    }@attrs: attrs // { _type = "option"; };
 
   cfg = config.services.proxy-ns;
-
-  setting_path = pkgs.writeTextFile {
+  config_path = pkgs.writeTextFile {
     name = "config.json";
     text = builtins.toJSON cfg.config;
-    destination = "/etc/config.json";
   };
 
+  _getType = value: with lib; if isBool value then types.bool else types.str;
+  _mkOpt = value: lib.mkOption { type = _getType value; default = value; };
+  options = lib.attrsets.mapAttrs (lhs: _mkOpt) {
+    tun_name = "default";
+    tun_ip = "10.0.0.1/24";
+    tun_ip6 = "fc00::1/7";
+    username = "";
+    password = "";
+    fake_dns = true;
+    fake_network = "240.0.0.0/4";
+    dns_server = "9.9.9.9";
+  };
+  configType = with lib.types; attrsOf ( options);
 in
 {
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
-    config = lib.mkOption { type = lib.type.path; };
-    package = lib.mkPackageOption pkgs "proxy-ns" {};
+    config = lib.mkOption { type = lib.types.nullOr configType; description = ""; };
+    configFile = lib.mkOption { type = lib.types.nullOr lib.types.path; description = "path to your config.json"; default = null; };
+    package = lib.mkPackageOption pkgs "proxy-ns" { };
   };
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [cfg.package];
-    security.wrappers.proxy-ns = {
-      source = "${cfg.package}/bin/proxy-ns";
-      owner = "root";
-      group = "root";
-      capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
+  config =
+    lib.mkIf cfg.enable {
+      assertions = [{ assertion = isNull cfg.config != isNull cfg.configFile; message = "can't have both setting and settingFile defined "; }];
+      environment.systemPackages = [ cfg.package ];
+      environment.etc.proxy-ns =
+        if ! isNull cfg.config then {
+          enable = true;
+          source = config_path;
+        } else
+          if ! isNull cfg.configFile then {
+            enable = true;
+            source = cfg.configFile;
+          } else { };
+      security.wrappers.proxy-ns = {
+        source = "${cfg.package}/bin/proxy-ns";
+        owner = "root";
+        group = "root";
+        capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
+      };
     };
-  };
 }
diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index e732a94bdf49..bf4a5e0bbf9e 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -9,7 +9,7 @@ let
       owner = "OkamiW";
       repo = name;
       rev = "v${version}";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
     };
     ldflags = [ "-s" "-w" "-X main.SysConfDir=${placeholder "out"}" ];
     GOFLAGS = [
@@ -18,7 +18,7 @@ let
     ];
     postInstall = ''
       mkdir -p $out/etc/proxy-ns
-      '';
+    '';
   };
 in
 proxyns
