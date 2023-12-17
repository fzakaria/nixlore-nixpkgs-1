From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Update zerotierone.nix
Date: Sun, 17 Dec 2023 23:47:58 +0000
Message-ID: <275095.patch.1da5d324120a@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/1da5d324120a8083f69e04c1d4ed08c313e9b324
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/zerotierone.nix       | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index e4e17cb1ded8..eed8c707dc1e 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -30,17 +30,17 @@ in
   options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
 	
   options.services.zerotierone.localConf = mkOption {
-			default = { };
-			description = mdDoc ''
-				Configuration to be written to the zerotier JSON-based local.conf.
-				The configuration will be symlinked to /var/lib/zerotier-one/local.conf at build time.
-				To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
-			'';
-			example = {
-				settings.allowTcpFallbackRelay = false;
-			};
-			type = types.attrs;
-	};
+    default = { };
+    description = mdDoc ''
+      Configuration to be written to the zerotier JSON-based local.conf.
+      The configuration will be symlinked to /var/lib/zerotier-one/local.conf at build time.
+      To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
+      '';
+    example = {
+      settings.allowTcpFallbackRelay = false;
+    };
+    type = types.attrs;
+  };
   
   config = mkIf cfg.enable {
     systemd.services.zerotierone = {
@@ -59,8 +59,9 @@ in
       '' + (concatMapStrings (netId: ''
         touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
       '') cfg.joinNetworks) + ''
-				ln -s ${conf} /var/lib/zerotier-one/local.conf
-			'';
+        ln -s ${conf} /var/lib/zerotier-one/local.conf
+      '';
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/zerotier-one -p${toString cfg.port}";
         Restart = "always";
