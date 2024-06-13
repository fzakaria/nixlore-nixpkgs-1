From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] v2raya: add cliPackage option
Date: Thu, 13 Jun 2024 09:06:32 +0000
Message-ID: <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
In-Reply-To: <319526@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526/commits/8ab5342f76af72ad5024a3302a85c064bbf65eaa
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2raya can now be run using the xray cli package as well
---
 nixos/modules/services/networking/v2raya.nix | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index aefb47bf048d..c46366a1997f 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -2,15 +2,31 @@
 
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
+      cliPackage = options.mkOption {
+        type = types.package;
+        default = pkgs.v2ray;
+        defaultText = literalExpression "pkgs.v2ray";
+        example = literalExpression "pkgs.xray";
+        description = ''
+          The package used for the cli binary.
+        '';
+        relatedPackages = [ "xray" "v2ray" ];
+      };
     };
   };
 
   config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ pkgs.v2raya ];
+    environment.systemPackages = [ (pkgs.v2raya.override { v2ray = cfg.cliPackage; }) ];
 
     systemd.services.v2raya =
       let
@@ -33,7 +49,7 @@ with lib;
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe pkgs.v2raya} --log-disable-timestamp";
+          ExecStart = "${getExe (pkgs.v2raya.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
@@ -48,3 +64,4 @@ with lib;
 
   meta.maintainers = with maintainers; [ elliot ];
 }
+
