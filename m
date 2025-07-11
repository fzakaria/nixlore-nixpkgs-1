From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] osu-lazer-bin: simplify update script
Date: Fri, 11 Jul 2025 09:49:06 +0000
Message-ID: <424275.patch.bd6d4cb4c466@nixpkgs.nixlore.dev>
In-Reply-To: <424275@nixpkgs.nixlore.dev>
References: <424275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424275/commits/bd6d4cb4c46662fe394e0687b846e35eb57654a9
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39d0ad977c50ffc95df9f46fcd2c9ec21409e7e2)
---
 pkgs/by-name/os/osu-lazer-bin/update.sh | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh
index f7143e066169..19508b7825e9 100755
--- a/pkgs/by-name/os/osu-lazer-bin/update.sh
+++ b/pkgs/by-name/os/osu-lazer-bin/update.sh
@@ -1,28 +1,23 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p unzip curl jq common-updater-scripts
-set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-bin_file="$(realpath ./package.nix)"
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq nix unzip common-updater-scripts
+set -euo pipefail
 
 new_tag_name="$(curl -s "https://api.github.com/repos/ppy/osu/releases/latest" | jq -r '.name')"
 new_version="${new_tag_name%-lazer}"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
+old_version="$(nix eval --raw -f . osu-lazer-bin.version)"
+
 if [[ "$new_version" == "$old_version" ]]; then
     echo "Already up to date."
     exit 0
 fi
 
-cd ../../../..
-
 echo "Updating osu-lazer-bin from $old_version to $new_version..."
-sed -Ei.bak '/ *version = "/s/".+"/"'"$new_version"'"/' "$bin_file"
-rm "$bin_file.bak"
 
 for pair in \
     'aarch64-darwin osu.app.Apple.Silicon.zip' \
     'x86_64-darwin osu.app.Intel.zip' \
-    'x86_64-linux osu.AppImage'; do
+    'x86_64-linux osu.AppImage'
+do
     set -- $pair
     echo "Prefetching binary for $1..."
     prefetch_output=$(nix --extra-experimental-features nix-command store prefetch-file --json --hash-type sha256 "https://github.com/ppy/osu/releases/download/$new_tag_name/$2")
@@ -36,6 +31,5 @@ for pair in \
         hash=$(jq -r '.hash' <<<"$prefetch_output")
     fi
     echo "$1 ($2): hash = $hash"
-    sed -Ei.bak '/ *'"$1"' = /{N;N; s@("sha256-)[^;"]+@"'"$hash"'@}' "$bin_file"
-    rm "$bin_file.bak"
+    update-source-version osu-lazer-bin "$new_version" "$hash" --system="$1" --ignore-same-version
 done
