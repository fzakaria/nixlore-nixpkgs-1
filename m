From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/87] maintainers/update-hackage.sh: don't print diff if no changes
Date: Thu, 10 Jul 2025 21:34:54 +0000
Message-ID: <424162.patch.250924fd7dc8@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/250924fd7dc84e9fd5d66675bcf1e1a1ca5abeb0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug introduced in 1158f20f1563e8a8e5524d6f910d311956b006a3.
---
 maintainers/scripts/haskell/update-hackage.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/haskell/update-hackage.sh b/maintainers/scripts/haskell/update-hackage.sh
index afc9eb25aae7..5aad07c1b331 100755
--- a/maintainers/scripts/haskell/update-hackage.sh
+++ b/maintainers/scripts/haskell/update-hackage.sh
@@ -45,6 +45,7 @@ if [ "$current_commit" != "$head_commit" ]; then
      > $pin_file
 else
    echo "No new all-cabal-hashes version" >&2
+   exit 0
 fi
 
 version_diff="$old_date -> $new_date"
