From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] missed change
Date: Sat, 14 Jun 2025 02:01:06 +0000
Message-ID: <416571.patch.97696c7fdcd0@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/97696c7fdcd0d44dcbb33d56d86836111ad61153
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/proxy-ns.nix  | 39 +++++++++----------
 pkgs/by-name/pr/proxy-ns/package.nix          |  2 +-
 2 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 501077a12068..7037e94b7bf3 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -6,25 +6,21 @@ let
     name = "config.json";
     text = builtins.toJSON cfg.config;
   };
-
-  _getType = value: with lib; if isBool value then types.bool else types.str;
-  _mkOpt = value: lib.mkOption { type = _getType value; default = value; };
-  options = lib.attrsets.mapAttrs (lhs: _mkOpt) {
-    tun_name = "default";
-    tun_ip = "10.0.0.1/24";
-    tun_ip6 = "fc00::1/7";
-    username = "";
-    password = "";
-    fake_dns = true;
-    fake_network = "240.0.0.0/4";
-    dns_server = "9.9.9.9";
-  };
-  configType = with lib.types; attrsOf ( options);
 in
 {
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
-    config = lib.mkOption { type = lib.types.nullOr configType; description = ""; };
+    config = lib.mkOption { type = (with lib.types;  nullOr (attrsOf unspecified) ); description = ""; example = {
+         tun_name = "default";
+         tun_ip = "10.0.0.1/24";
+         socks5_address = "127.0.0.1:1080";
+         tun_ip6 = "fc00::1/7";
+         username = "";
+         password = "";
+         fake_dns = true;
+         fake_network = "240.0.0.0/4";
+         dns_server = "9.9.9.9";
+    };  };
     configFile = lib.mkOption { type = lib.types.nullOr lib.types.path; description = "path to your config.json"; default = null; };
     package = lib.mkPackageOption pkgs "proxy-ns" { };
   };
@@ -32,15 +28,18 @@ in
     lib.mkIf cfg.enable {
       assertions = [{ assertion = isNull cfg.config != isNull cfg.configFile; message = "can't have both setting and settingFile defined "; }];
       environment.systemPackages = [ cfg.package ];
-      environment.etc.proxy-ns =
+      environment.etc.proxy-ns  = let
+      _enable = {
+        enable = true;
+        target = "proxy-ns/config.json";
+      };
+      in
         if ! isNull cfg.config then {
-          enable = true;
           source = config_path;
-        } else
+        } // _enable else
           if ! isNull cfg.configFile then {
-            enable = true;
             source = cfg.configFile;
-          } else { };
+          } // _enable else { };
       security.wrappers.proxy-ns = {
         source = "${cfg.package}/bin/proxy-ns";
         owner = "root";
diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index bf4a5e0bbf9e..7d44afb6cb6a 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -11,7 +11,7 @@ let
       rev = "v${version}";
       hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
     };
-    ldflags = [ "-s" "-w" "-X main.SysConfDir=${placeholder "out"}" ];
+    ldflags = [ "-s" "-w"];
     GOFLAGS = [
       "-buildvcs=false"
       #"-trimpath" added by default by buildGoModule
