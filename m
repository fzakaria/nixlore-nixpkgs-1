From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rure: use only nix2 commands in the update script
Date: Mon, 14 Apr 2025 15:40:08 +0000
Message-ID: <398598.patch.4a80f5747025@nixpkgs.nixlore.dev>
In-Reply-To: <398598@nixpkgs.nixlore.dev>
References: <398598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398598/commits/4a80f57470255b7fee2a201ee70c7646b72c8165
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More stable API, so it shouldn't deprecate (`nix hash to-sri` already did).
---
 pkgs/by-name/ru/rure/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rure/update.sh b/pkgs/by-name/ru/rure/update.sh
index d9a31cf68a80..f962b64e3dd7 100755
--- a/pkgs/by-name/ru/rure/update.sh
+++ b/pkgs/by-name/ru/rure/update.sh
@@ -27,7 +27,7 @@ cat > pin.json <<EOF
 {
   "pname": "$crate",
   "version": "$version",
-  "hash": "$(nix hash to-sri --type sha256 "$(printf '%s' "$prefetch" | head -n1)")"
+  "hash": "$(nix-hash --type sha256 --to-sri "$(printf '%s' "$prefetch" | head -n1)")"
 }
 EOF
 
