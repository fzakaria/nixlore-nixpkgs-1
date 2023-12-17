From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Update zerotierone.nix
Date: Sun, 17 Dec 2023 23:47:57 +0000
Message-ID: <275095.patch.cf5fb2fef206@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/cf5fb2fef20695b992119dd28e55f2e0dfc5cea1
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added option to write zerotier's local.conf in nix.
---
 .../services/networking/zerotierone.nix       | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 994e01d4980e..e4e17cb1ded8 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -28,7 +28,20 @@ in
   };
 
   options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
-
+	
+  options.services.zerotierone.localConf = mkOption {
+			default = { };
+			description = mdDoc ''
+				Configuration to be written to the zerotier JSON-based local.conf.
+				The configuration will be symlinked to /var/lib/zerotier-one/local.conf at build time.
+				To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
+			'';
+			example = {
+				settings.allowTcpFallbackRelay = false;
+			};
+			type = types.attrs;
+	};
+  
   config = mkIf cfg.enable {
     systemd.services.zerotierone = {
       description = "ZeroTierOne";
@@ -45,7 +58,9 @@ in
         chown -R root:root /var/lib/zerotier-one
       '' + (concatMapStrings (netId: ''
         touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
-      '') cfg.joinNetworks);
+      '') cfg.joinNetworks) + ''
+				ln -s ${conf} /var/lib/zerotier-one/local.conf
+			'';
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/zerotier-one -p${toString cfg.port}";
         Restart = "always";
