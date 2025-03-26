From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keyguard: fix update script
Date: Wed, 26 Mar 2025 14:34:11 +0000
Message-ID: <393401.patch.60023694b56a@nixpkgs.nixlore.dev>
In-Reply-To: <393401@nixpkgs.nixlore.dev>
References: <393401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393401/commits/60023694b56a0fde7ae8f9d6cf4e8d9a032ff52f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index 6e717c5df37b..803f359bf537 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -23,6 +23,6 @@ fi
 hash=$(nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url --unpack "https://github.com/AChep/keyguard-app/archive/refs/tags/${latestTag}.tar.gz"))
 update-source-version keyguard $latestVersion $hash
 
-sed -i "s/tag = \"r[0-9]\+\";/tag = \"$latestTag\";/g" "$ROOT/package.nix"
+sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/package.nix"
 
 $(nix-build -A keyguard.mitmCache.updateScript)
