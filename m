From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rure/update.sh: remove non portable nix hash invocation
Date: Tue, 15 Apr 2025 12:22:15 +0000
Message-ID: <398848.patch.c323c45254fa@nixpkgs.nixlore.dev>
In-Reply-To: <398848@nixpkgs.nixlore.dev>
References: <398848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398848/commits/c323c45254fa0c513c6a5193efa9542bc99e5b5c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out in #398598.
---
 pkgs/by-name/ru/rure/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rure/update.sh b/pkgs/by-name/ru/rure/update.sh
index d9a31cf68a80..4ee38a3d57b5 100755
--- a/pkgs/by-name/ru/rure/update.sh
+++ b/pkgs/by-name/ru/rure/update.sh
@@ -27,7 +27,7 @@ cat > pin.json <<EOF
 {
   "pname": "$crate",
   "version": "$version",
-  "hash": "$(nix hash to-sri --type sha256 "$(printf '%s' "$prefetch" | head -n1)")"
+  "hash": "sha256:$(printf '%s' "$prefetch" | head -n1)"
 }
 EOF
 
