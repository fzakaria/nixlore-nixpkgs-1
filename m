From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/56] nixos/services.v2raya: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:41 +0000
Message-ID: <337780.patch.0770f7e23aa1@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/0770f7e23aa13f56fbde99e0520332c22a3f3032
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2raya.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index a1b574870218..08bb7ce6657f 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -4,9 +4,6 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.v2raya;
 in
@@ -14,17 +11,17 @@ in
 {
   options = {
     services.v2raya = {
-      enable = options.mkEnableOption "the v2rayA service";
+      enable = lib.mkEnableOption "the v2rayA service";
 
-      package = options.mkPackageOption pkgs "v2raya" { };
-      cliPackage = options.mkPackageOption pkgs "v2ray" {
+      package = lib.mkPackageOption pkgs "v2raya" { };
+      cliPackage = lib.mkPackageOption pkgs "v2ray" {
         example = "pkgs.xray";
         extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
       };
     };
   };
 
-  config = mkIf config.services.v2raya.enable {
+  config = lib.mkIf config.services.v2raya.enable {
     environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
 
     systemd.services.v2raya =
@@ -32,7 +29,7 @@ in
         nftablesEnabled = config.networking.nftables.enable;
         iptablesServices = [
           "iptables.service"
-        ] ++ optional config.networking.enableIPv6 "ip6tables.service";
+        ] ++ lib.optional config.networking.enableIPv6 "ip6tables.service";
         tableServices = if nftablesEnabled then [ "nftables.service" ] else iptablesServices;
       in
       {
@@ -48,7 +45,7 @@ in
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
+          ExecStart = "${lib.getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
@@ -68,5 +65,5 @@ in
       };
   };
 
-  meta.maintainers = with maintainers; [ elliot ];
+  meta.maintainers = with lib.maintainers; [ elliot ];
 }
