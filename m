From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update zerotierone.nix per input
Date: Sun, 17 Dec 2023 23:48:03 +0000
Message-ID: <275095.patch.8f7e0f64a3dd@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/8f7e0f64a3ddadb9cb670519545ad9c30f286cbd
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed `services.zerotierone.localConf` default value to `null` and type to `nullOr attrs` per input.

Changed `systemd` preStart script to delete
 `/var/lib/zerotier-one/local.conf` when it is a symlink, and rename when it is an actual file, then only create a symlink to the nix store when `services.zerotierone.localConf` is not null.
---
 .../services/networking/zerotierone.nix       | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 20cd9c87e2ed..ad858bc3cf27 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.zerotierone;
-  conf = pkgs.writeText "zt-local.conf" (builtins.toJSON cfg.localConf);
+  localConfFile = pkgs.writeText "zt-local.conf" (builtins.toJSON cfg.localConf);
   localConfFilePath = "/var/lib/zerotier-one/local.conf";
 in
 {
@@ -32,16 +32,16 @@ in
   options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
 
   options.services.zerotierone.localConf = mkOption {
-    default = { };
+    default = null;
     description = mdDoc ''
-      Configuration to be written to the zerotier JSON-based local.conf.
-      The configuration will be symlinked to /var/lib/zerotier-one/local.conf at build time.
+      Optional configuration to be written to the Zerotier JSON-based local.conf.
+      If set, the configuration will be symlinked to `/var/lib/zerotier-one/local.conf` at build time.
       To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
-      '';
+    '';
     example = {
       settings.allowTcpFallbackRelay = false;
     };
-    type = types.attrs;
+    type = types.nullOr types.attrs;
   };
 
   config = mkIf cfg.enable {
@@ -61,11 +61,14 @@ in
       '' + (concatMapStrings (netId: ''
         touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
       '') cfg.joinNetworks) + ''
-        if [ -e "${localConfFilePath}" ]
+        if [ -L "${localConfFilePath}" ]
         then
           rm ${localConfFilePath}
+        elif [ -f "${localConfFilePath}" ]
+          mv ${localConfFilePath} ${localConfFilePath}.bak
         fi
-        ln -s ${conf} ${localConfFilePath}
+      '' + optionalString (cfg.localConf != null) '' 
+        ln -s ${localConfFile} ${localConfFilePath}
       '';
 
       serviceConfig = {
