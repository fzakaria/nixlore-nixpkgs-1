From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sunshine: fix updater package path
Date: Tue, 21 Jan 2025 13:18:39 +0000
Message-ID: <375532.patch.a2550eefd649@nixpkgs.nixlore.dev>
In-Reply-To: <375532@nixpkgs.nixlore.dev>
References: <375532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375532/commits/a2550eefd649fc4cd2eb2320c589418eb2f28279
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1431a523caa47be8f67bcb6f17ac2badacbfbef)
---
 pkgs/by-name/su/sunshine/updater.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index 43ae46ab6f2f..7e187a3e0ec1 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -16,7 +16,7 @@ rm -f package-lock.json package.json
 wget "$url/package.json"
 npm i --package-lock-only
 npm_hash=$(prefetch-npm-deps package-lock.json)
-sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' default.nix
+sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' package.nix
 rm -f package.json
 
 popd
