From: =?utf-8?q?=C3=89tienne_Simon?= <esimon@esimon.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nested quotes in fontconfig.nix
Date: Sun, 01 Sep 2024 13:58:18 +0000
Message-ID: <338815.patch.b5574c71bec9@nixpkgs.nixlore.dev>
In-Reply-To: <338815@nixpkgs.nixlore.dev>
References: <338815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338815/commits/b5574c71bec95159d5342c19f6d5221b68c2aaee
X-GitHub-Login: ejls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sed with nested double quotes is inserting malformed XML into /etc/fonts/fonts.conf, this commit put the sed command into single quotes to properly insert double quotes to enclose the XML attribute.
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 98d90ccc0fca..feb7546b8de8 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -183,7 +183,7 @@ let
     # horrible sed hack to add the line that was accidentally removed
     # from the default config in #324516
     # FIXME: fix that, revert this
-    sed "5i <include ignore_missing="yes">/etc/fonts/conf.d</include>" -i $dst/../fonts.conf
+    sed '5i <include ignore_missing="yes">/etc/fonts/conf.d</include>' -i $dst/../fonts.conf
 
     # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
     mkdir -p $out/etc/fonts/2.11
