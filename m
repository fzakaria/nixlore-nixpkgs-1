From: "bhipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speedify: use stable commands
Date: Tue, 08 Dec 2026 00:40:39 +0000
Message-ID: <599033.patch.c608ece7af27@nixpkgs.nixlore.dev>
In-Reply-To: <599033@nixpkgs.nixlore.dev>
References: <599033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599033/commits/c608ece7af278609da329d88981b058ef93c0ff2
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Grayson Tinker <146041509+GraysonTinker@users.noreply.github.com>
---
 pkgs/by-name/sp/speedify/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speedify/update.sh b/pkgs/by-name/sp/speedify/update.sh
index abea60f450c8..b8e56b0c2551 100755
--- a/pkgs/by-name/sp/speedify/update.sh
+++ b/pkgs/by-name/sp/speedify/update.sh
@@ -24,5 +24,5 @@ if [[ -z ${version:-} ]]; then
   exit 1
 fi
 
-hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$sha256")
+hash=$(nix-hash --to-sri --type sha256 "$sha256")
 update-source-version speedify "$version" "$hash"
