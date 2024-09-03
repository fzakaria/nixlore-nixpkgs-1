From: "yasunori0418" <t-watanabe@gizumo-inc.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sheldon: enable on unix platforms
Date: Tue, 03 Sep 2024 02:30:40 +0000
Message-ID: <339149.patch.5c69e529d7f5@nixpkgs.nixlore.dev>
In-Reply-To: <339149@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149/commits/5c69e529d7f50fde8b09b78efb4a0687890ad0cc
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delete unnecessary platforms specification because installation is not possible in mac environment
---
 pkgs/tools/misc/sheldon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
index a11692f5d935..cf48868097b5 100644
--- a/pkgs/tools/misc/sheldon/default.nix
+++ b/pkgs/tools/misc/sheldon/default.nix
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/rossmacarthur/sheldon";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ seqizz ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "sheldon";
   };
 }
