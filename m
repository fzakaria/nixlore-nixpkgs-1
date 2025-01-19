From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sunshine: fix updater package path
Date: Sun, 19 Jan 2025 14:50:46 +0000
Message-ID: <375077.patch.64d367d91ab4@nixpkgs.nixlore.dev>
In-Reply-To: <375077@nixpkgs.nixlore.dev>
References: <375077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375077/commits/64d367d91ab4eea9b0b6fcd4d6acbfc26101242c
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
