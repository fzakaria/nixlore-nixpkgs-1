From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update zerotierone.nix per input
Date: Sun, 17 Dec 2023 23:48:07 +0000
Message-ID: <275095.patch.bc39b8f81d40@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/bc39b8f81d40dc84635660cf33c52d2fcfbfe114
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing will happen now when `cfg.localConf == null`
---
 nixos/modules/services/networking/zerotierone.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index e2d7e9c88a64..60615d553041 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -60,7 +60,7 @@ in
         chown -R root:root /var/lib/zerotier-one
       '' + (concatMapStrings (netId: ''
         touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
-      '') cfg.joinNetworks) + ''
+      '') cfg.joinNetworks) + optionalString (cfg.localConf != null) ''
         if [ -L "${localConfFilePath}" ]
         then
           rm ${localConfFilePath}
@@ -68,7 +68,6 @@ in
         then
           mv ${localConfFilePath} ${localConfFilePath}.bak
         fi
-      '' + optionalString (cfg.localConf != null) ''
         ln -s ${localConfFile} ${localConfFilePath}
       '';
 
