From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: fix broken xml quotes
Date: Tue, 10 Sep 2024 05:46:22 +0000
Message-ID: <340937.patch.6a86664e9f2e@nixpkgs.nixlore.dev>
In-Reply-To: <340937@nixpkgs.nixlore.dev>
References: <340937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340937/commits/6a86664e9f2ee3b40c52f6590087a2fc689d8f88
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index feb7546b8de8..eb4e5495461d 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -183,7 +183,7 @@ let
     # horrible sed hack to add the line that was accidentally removed
     # from the default config in #324516
     # FIXME: fix that, revert this
-    sed '5i <include ignore_missing="yes">/etc/fonts/conf.d</include>' -i $dst/../fonts.conf
+    sed '5i <include ignore_missing=\"yes\">/etc/fonts/conf.d</include>' -i $dst/../fonts.conf
 
     # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
     mkdir -p $out/etc/fonts/2.11
