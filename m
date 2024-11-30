From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] opentabletdriver: fix updateScript
Date: Sat, 30 Nov 2024 12:03:16 +0000
Message-ID: <360389.patch.49f647ab8a1d@nixpkgs.nixlore.dev>
In-Reply-To: <360389@nixpkgs.nixlore.dev>
References: <360389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360389/commits/49f647ab8a1d21e3b13624281d19a6e7e3007af5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/update.sh | 29 +++++++++++-----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/opentabletdriver/update.sh b/pkgs/by-name/op/opentabletdriver/update.sh
index 665f5ac526aa..24f6ec1ffbc4 100755
--- a/pkgs/by-name/op/opentabletdriver/update.sh
+++ b/pkgs/by-name/op/opentabletdriver/update.sh
@@ -1,24 +1,23 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq common-updater-scripts
+#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq common-updater-scripts nixfmt-rfc-style
 set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
 
-new_version="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/OpenTabletDriver/OpenTabletDriver/releases" | jq -r  'map(select(.prerelease == false)) | .[0].tag_name' | cut -c2-)"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
+verlte() {
+    printf '%s\n' "$1" "$2" | sort -C -V
+}
+
+new_version="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/OpenTabletDriver/OpenTabletDriver/releases" |
+    jq -r  'map(select(.prerelease == false)) | .[0].tag_name' |
+    cut -c2-)"
+old_version="$(nix --extra-experimental-features 'nix-command' eval --file default.nix opentabletdriver.version --raw)"
 
-if [[ "$new_version" == "$old_version" ]]; then
+if verlte "$new_version" "$old_version"; then
   echo "Already up to date!"
   [[ "${1}" != "--force" ]] && exit 0
 fi
 
-# Updating the hash of deb package manually since there seems to be no way to do it automatically
-oldDebPkgUrl="https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v${old_version}/OpenTabletDriver.deb";
-newDebPkgUrl="https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v${new_version}/OpenTabletDriver.deb";
-oldDebSha256=$(nix-prefetch-url "$oldDebPkgUrl")
-newDebSha256=$(nix-prefetch-url "$newDebPkgUrl")
-echo "oldDebSha256: $oldDebSha256 newDebSha256: $newDebSha256"
-sed -i ./default.nix -re "s|\"$oldDebSha256\"|\"$newDebSha256\"|"
-
-pushd ../../../..
 update-source-version opentabletdriver "$new_version"
-$(nix-build -A opentabletdriver.fetch-deps --no-out-link)
+eval "$(nix-build -A opentabletdriver.fetch-deps --no-out-link)"
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+nixfmt deps.nix
