From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 14:44:45 +0000
Message-ID: <334876.patch.16782bd5568b@nixpkgs.nixlore.dev>
In-Reply-To: <334876@nixpkgs.nixlore.dev>
References: <334876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334876/commits/16782bd5568bf7e34974e5b0cc5e5e042a4fb65c
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2raya can now be run using the xray cli package as well
---
 nixos/modules/services/networking/v2raya.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index aefb47bf048d..556258a2a050 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -2,15 +2,25 @@
 
 with lib;
 
+let
+  cfg = config.services.v2raya;
+in
+
 {
   options = {
     services.v2raya = {
       enable = options.mkEnableOption "the v2rayA service";
+
+      package = options.mkPackageOption pkgs "v2raya" { };
+      cliPackage = options.mkPackageOption pkgs "v2ray" {
+        example = "pkgs.xray";
+        extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
+      };
     };
   };
 
   config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ pkgs.v2raya ];
+    environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
 
     systemd.services.v2raya =
       let
@@ -33,7 +43,7 @@ with lib;
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe pkgs.v2raya} --log-disable-timestamp";
+          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
@@ -48,3 +58,4 @@ with lib;
 
   meta.maintainers = with maintainers; [ elliot ];
 }
+
