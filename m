From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_typesense=EF=BC=9A_update_update.sh?=
Date: Mon, 07 Jul 2025 03:02:08 +0000
Message-ID: <423085.patch.0e467fcbfe0c@nixpkgs.nixlore.dev>
In-Reply-To: <423085@nixpkgs.nixlore.dev>
References: <423085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423085/commits/0e467fcbfe0cd2e1b14072ddf808ce9eea5e7695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesense/package.nix |  7 ++++-
 pkgs/by-name/ty/typesense/update.sh   | 45 +++++++--------------------
 2 files changed, 18 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ty/typesense/package.nix b/pkgs/by-name/ty/typesense/package.nix
index 5558ef38ad5e..82521eef6ed9 100644
--- a/pkgs/by-name/ty/typesense/package.nix
+++ b/pkgs/by-name/ty/typesense/package.nix
@@ -60,7 +60,12 @@ stdenv.mkDerivation {
     #     This is where I stopped trying for now.
     # XXX: retry once typesense has officially released their bazel based build.
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "aarch64-linux"
+      "aarch64-darwin"
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
     maintainers = with maintainers; [ oddlama ];
   };
 }
diff --git a/pkgs/by-name/ty/typesense/update.sh b/pkgs/by-name/ty/typesense/update.sh
index 7d502bc63a74..28c9763d4b00 100755
--- a/pkgs/by-name/ty/typesense/update.sh
+++ b/pkgs/by-name/ty/typesense/update.sh
@@ -1,43 +1,22 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils
+#!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils moreutils
 # shellcheck shell=bash
+
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
 
-old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
-version=$(curl -s "https://api.github.com/repos/typesense/typesense/releases/latest" | jq -r ".tag_name")
-version="${version#v}"
+latestVersion=$(curl -sL "https://api.github.com/repos/typesense/typesense/releases/latest" | jq --raw-output ".tag_name" | sed 's/^v//')
+currentVersion=$(nix eval --raw -f . typesense.version)
 
-if [[ "$old_version" == "$version" ]]; then
-    echo "Already up to date!"
-    exit 0
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+  exit 0
 fi
 
-declare -A platforms=(
-    [aarch64-linux]="linux-arm64"
-    [aarch64-darwin]="darwin-arm64"
-    [x86_64-darwin]="darwin-amd64"
-    [x86_64-linux]="linux-amd64"
-)
+MY_PATH=$(dirname $(realpath "$0"))
 
-sources_tmp="$(mktemp)"
-cat <<EOF > "$sources_tmp"
-{
-  "version": "$version",
-  "platforms": {}
-}
-EOF
+jq --arg version "$latestVersion" '.version = $version' $MY_PATH/sources.json | sponge $MY_PATH/sources.json
 
-for platform in "${!platforms[@]}"; do
-    arch="${platforms[$platform]}"
-    url="https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz"
-    sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-    hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$sha256hash")"
-    echo "$(jq --arg arch "$arch" \
-      --arg platform "$platform" \
-      --arg hash "$hash" \
-      '.platforms += {($platform): {arch: $arch, hash: $hash}}' \
-      "$sources_tmp")" > "$sources_tmp"
+systems=$(nix eval --json -f . typesense.meta.platforms | jq --raw-output '.[]')
+for system in $systems; do
+  hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . typesense.src.url --system "$system")))
+  jq --arg system "$system" --arg hash "$hash" '.platforms[$system].hash = $hash' $MY_PATH/sources.json | sponge $MY_PATH/sources.json
 done
-
-cp "$sources_tmp" sources.json
