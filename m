From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plex-desktop: update script shouldn't commit changes
Date: Wed, 12 Feb 2025 02:30:43 +0000
Message-ID: <381335.patch.8a135e8acf8d@nixpkgs.nixlore.dev>
In-Reply-To: <381335@nixpkgs.nixlore.dev>
References: <381335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381335/commits/8a135e8acf8d719dd8b123fae8a097bda5e668b4
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/update.sh | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
index df51f79be0d9..91c2bd15b7f6 100755
--- a/pkgs/by-name/pl/plex-desktop/update.sh
+++ b/pkgs/by-name/pl/plex-desktop/update.sh
@@ -69,16 +69,3 @@ sed --regexp-extended \
   -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
   -i "$plex_nix"
 
-#
-# try to build the updated version
-#
-
-export NIXPKGS_ALLOW_UNFREE=1
-if ! nix-build -A plex-desktop "$nixpkgs"; then
-  echo "The updated plex-desktop failed to build."
-  exit 1
-fi
-
-# Commit changes
-git add "$plex_nix"
-git commit -m "plex-desktop: ${current_version} -> ${upstream_version}"
