From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wire-desktop: Add empty hash check
Date: Tue, 15 Apr 2025 17:07:22 +0000
Message-ID: <398918.patch.f17eea9f3068@nixpkgs.nixlore.dev>
In-Reply-To: <398918@nixpkgs.nixlore.dev>
References: <398918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398918/commits/f17eea9f30683576834589fe6bd6e396a687f90e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wire-desktop/update.sh b/pkgs/by-name/wi/wire-desktop/update.sh
index baf3477b30b8..65fb554d6aab 100755
--- a/pkgs/by-name/wi/wire-desktop/update.sh
+++ b/pkgs/by-name/wi/wire-desktop/update.sh
@@ -37,8 +37,11 @@ urlHashes=$(
   function entries () {
     local sep=''
     for url in $(jq --raw-output '.[].url' <<< "$latest"); do
-      printf '%s"%s": "%s"\n' "$sep" "$url" \
-        "$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $url))"
+      hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $url))
+      if [ -z "$hash" ]; then
+        printf 'Failed to retrieve hash for %s\n' "$url" 2>&1
+      fi
+      printf '%s"%s": "%s"\n' "$sep" "$url" "$hash"
       sep=', '
     done
   }
