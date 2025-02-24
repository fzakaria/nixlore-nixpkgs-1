From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trezor-suite: add updateScript
Date: Mon, 24 Feb 2025 18:10:18 +0000
Message-ID: <384827.patch.16b750e110fa@nixpkgs.nixlore.dev>
In-Reply-To: <384827@nixpkgs.nixlore.dev>
References: <384827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384827/commits/16b750e110fa20d78a29c6d80a596db870b545ee
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trezor-suite/package.nix |  2 ++
 pkgs/by-name/tr/trezor-suite/update.sh   | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100755 pkgs/by-name/tr/trezor-suite/update.sh

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index 5cc2d64203d6..0406bbbff72e 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -62,6 +62,8 @@ appimageTools.wrapType2 rec {
     ln -sf ${tor}/bin/tor $out/share/${pname}/resources/bin/tor/tor
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Trezor Suite - Desktop App for managing crypto";
     homepage = "https://suite.trezor.io";
diff --git a/pkgs/by-name/tr/trezor-suite/update.sh b/pkgs/by-name/tr/trezor-suite/update.sh
new file mode 100755
index 000000000000..7afa0854c63a
--- /dev/null
+++ b/pkgs/by-name/tr/trezor-suite/update.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl yq
+set -eu -o pipefail
+
+target="$(dirname "$(readlink -f "$0")")/package.nix"
+host="https://data.trezor.io"
+metadata_aarch64=$(curl "$host/suite/releases/desktop/latest/latest-linux-arm64.yml")
+metadata_x64=$(curl "$host/suite/releases/desktop/latest/latest-linux.yml")
+hash_aarch64=$(echo "$metadata_aarch64" | yq .sha512 -r)
+hash_x64=$(echo "$metadata_x64" | yq .sha512 -r)
+version=$(echo "$metadata_x64" | yq .version -r)
+
+sed -i "s@version = .*;@version = \"$version\";@g" "$target"
+sed -i "s@aarch64-linux = \"sha512.*@aarch64-linux = \"sha512-$hash_aarch64\";@" "$target"
+sed -i "s@x86_64-linux = \"sha512.*@x86_64-linux = \"sha512-$hash_x64\";@" "$target"
