From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Fix bash prestart script syntax error
Date: Sun, 17 Dec 2023 23:48:05 +0000
Message-ID: <275095.patch.4d8eb181e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/4d8eb181e0f75b967237fae6d5cbbb821b0543e2
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerotierone.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 0e6051777c69..e2d7e9c88a64 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -65,6 +65,7 @@ in
         then
           rm ${localConfFilePath}
         elif [ -f "${localConfFilePath}" ]
+        then
           mv ${localConfFilePath} ${localConfFilePath}.bak
         fi
       '' + optionalString (cfg.localConf != null) ''
