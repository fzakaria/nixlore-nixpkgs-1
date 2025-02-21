From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_4: 4.0.6 -> 4.0.8
Date: Fri, 21 Feb 2025 23:21:33 +0000
Message-ID: <384072.patch.17967b403a66@nixpkgs.nixlore.dev>
In-Reply-To: <384072@nixpkgs.nixlore.dev>
References: <384072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384072/commits/17967b403a66db6150e3d13e1867233b67b1d517
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 10 ++---
 pkgs/by-name/ta/tailwindcss_4/update.sh   | 47 +++++++++++++----------
 2 files changed, 31 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 388a39759bb4..50737525d8d2 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 let
-  version = "4.0.6";
+  version = "4.0.8";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
@@ -22,10 +22,10 @@ let
 
   hash =
     {
-      aarch64-darwin = "sha256-FopnfuGYBjjQkfPHdIWacpom9WsAVRwHPQ/14waWR7s=";
-      aarch64-linux = "sha256-y+9d53skmoSZPhbtk9vUkhKNzIE1A868Lnkw7Cot/PU=";
-      x86_64-darwin = "sha256-rFjaDtPjJO9W6G//7Uu5CJE+pB0sqLrMByC5pv4FA4E=";
-      x86_64-linux = "sha256-14EMXenpvPsKlnu5kebNu3MmfWwa7UYfAgEkh5EwVRM=";
+      aarch64-darwin = "sha256-3OsBB5LGJ7vFIFs+6hZO17ixYa27SQmRpCfYPWMU2rE=";
+      aarch64-linux = "sha256-4Ek3542HWUYWAZveyWe/Hhr/0BdxLjrvnXOTAaglCwE=";
+      x86_64-darwin = "sha256-Er7fG/GQt74A1GHXLNKqJEW2NbAFBPr6rLm8E10HPsc=";
+      x86_64-linux = "sha256-6mI2CWI8Eocn7G9eoTphk1cL+tR+rnKQ3VTXSVcBBPk=";
     }
     .${system} or throwSystem;
 in
diff --git a/pkgs/by-name/ta/tailwindcss_4/update.sh b/pkgs/by-name/ta/tailwindcss_4/update.sh
index 3f50e10768e1..4de30bbb3bc6 100755
--- a/pkgs/by-name/ta/tailwindcss_4/update.sh
+++ b/pkgs/by-name/ta/tailwindcss_4/update.sh
@@ -1,30 +1,35 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts gnused jq nix-prefetch
-set -eou pipefail
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts jq
+
+set -euo pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
 
-CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss.version . | jq -r .)
-LATEST_VERSION=$(list-git-tags --url=https://github.com/tailwindlabs/tailwindcss | rg 'v4[0-9\.]*$' | sed -e 's/^v//' | sort -V | tail -n 1)
-sed -i "s/version = \".*\"/version = \"${LATEST_VERSION}\"/" "$ROOT/package.nix"
+fetch_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${VER}/tailwindcss-${ARCH}"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")"
+}
 
-if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
-    echo "tailwindcss_4 already at latest version $CURRENT_VERSION, exiting"
-    exit 0
-fi
+replace_hash() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
 
-function updatePlatform() {
-    NIXPLAT=$1
-    TAILWINDPLAT=$2
-    echo "Updating tailwindcss_4 for $NIXPLAT"
+VER=$(list-git-tags --url=https://github.com/tailwindlabs/tailwindcss | rg 'v4[0-9\.]*$' | sed -e 's/^v//' | sort -V | tail -n 1)
 
-    URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
-    HASH=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
+LINUX_X64_HASH=$(fetch_arch "$VER" "linux-x64")
+LINUX_AARCH64_HASH=$(fetch_arch "$VER" "linux-arm64")
+DARWIN_X64_HASH=$(fetch_arch "$VER" "macos-x64")
+DARWIN_AARCH64_HASH=$(fetch_arch "$VER" "macos-arm64")
 
-    sed -i "s,$NIXPLAT = \"sha256.*\",$NIXPLAT = \"${HASH}\"," "$ROOT/package.nix"
-}
+sed -i "s/version = \".*\"/version = \"$VER\"/" "$NIX_DRV"
 
-updatePlatform aarch64-darwin macos-arm64
-updatePlatform aarch64-linux linux-arm64
-updatePlatform x86_64-darwin macos-x64
-updatePlatform x86_64-linux linux-x64
+replace_hash "x86_64-linux" "$LINUX_X64_HASH"
+replace_hash "aarch64-linux" "$LINUX_AARCH64_HASH"
+replace_hash "x86_64-darwin" "$DARWIN_X64_HASH"
+replace_hash "aarch64-darwin" "$DARWIN_AARCH64_HASH"
