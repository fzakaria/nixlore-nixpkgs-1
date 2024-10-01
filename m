From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigerbeetle: add update script to update all hashes at the same time
Date: Tue, 01 Oct 2024 04:50:16 +0000
Message-ID: <345643.patch.31294d844899@nixpkgs.nixlore.dev>
In-Reply-To: <345643@nixpkgs.nixlore.dev>
References: <345643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345643/commits/31294d84489925e07f8e233ddc15dbed99ae5c7d
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix |  2 +-
 pkgs/by-name/ti/tigerbeetle/update.sh   | 35 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ti/tigerbeetle/update.sh

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 585720d88978..a14be377bcf7 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       package = tigerbeetle;
       command = "tigerbeetle version";
     };
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/ti/tigerbeetle/update.sh b/pkgs/by-name/ti/tigerbeetle/update.sh
new file mode 100755
index 000000000000..903d875df681
--- /dev/null
+++ b/pkgs/by-name/ti/tigerbeetle/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix mktemp unzip gnused
+
+set -euo pipefail
+
+latest_release_info=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/tigerbeetle/tigerbeetle/releases?per_page=5 | jq -r "map(select(.properties.draft and .properties.prerelease | not)) | .[0]")
+latestVersion=$(jq -r ".tag_name" <<< $latest_release_info)
+currentVersion=$(nix-instantiate --eval -E "let pkgs = import ./. {}; in pkgs.tigerbeetle.version" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]
+then
+    echo "New version same as old version, nothing to do." >&2
+    exit 0
+fi
+
+# Note: our own nix-prefetch-url impersonation because the way that nix-prefetch-url treats tigerbeetle's zip files (which are just a single executable, no directories) is different from how Nixpkgs's fetchzip treats them.
+retrieved_hash=""
+function retrieve_hash {
+    download_dir=$(mktemp -d)
+    curl -s --location $1 --output "$download_dir/tigerbeetle.zip"
+    unzip -q "$download_dir/tigerbeetle.zip" -d "$download_dir"
+    rm "$download_dir/tigerbeetle.zip"
+    retrieved_hash=$(nix --extra-experimental-features nix-command hash path "$download_dir")
+    rm -rf "$download_dir"
+}
+
+nixFile=$(nix-instantiate --eval --strict -A "tigerbeetle.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+
+sed -i "s|\(version = \"\)\(.*\)\"|\1$latestVersion\"|" $nixFile
+retrieve_hash "https://github.com/tigerbeetle/tigerbeetle/releases/download/${latestVersion}/tigerbeetle-x86_64-linux.zip"
+sed -i "s|\(\"x86_64-linux\" = \"\)\(.*\)\"|\1$retrieved_hash\"|" $nixFile
+retrieve_hash "https://github.com/tigerbeetle/tigerbeetle/releases/download/${latestVersion}/tigerbeetle-aarch64-linux.zip"
+sed -i "s|\(\"aarch64-linux\" = \"\)\(.*\)\"|\1$retrieved_hash\"|" $nixFile
+retrieve_hash "https://github.com/tigerbeetle/tigerbeetle/releases/download/${latestVersion}/tigerbeetle-universal-macos.zip"
+sed -i "s|\(\"universal-macos\" = \"\)\(.*\)\"|\1$retrieved_hash\"|" $nixFile
