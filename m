From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] opentabletdriver: simpler update script
Date: Fri, 20 Dec 2024 12:24:00 +0000
Message-ID: <366791.patch.a040d1d12255@nixpkgs.nixlore.dev>
In-Reply-To: <366791@nixpkgs.nixlore.dev>
References: <366791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366791/commits/a040d1d1225582314214a48c2828290adebb37c2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/update.sh | 27 +++++-----------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/op/opentabletdriver/update.sh b/pkgs/by-name/op/opentabletdriver/update.sh
index 24f6ec1ffbc4..61eac4b8b5da 100755
--- a/pkgs/by-name/op/opentabletdriver/update.sh
+++ b/pkgs/by-name/op/opentabletdriver/update.sh
@@ -1,23 +1,8 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq common-updater-scripts nixfmt-rfc-style
-set -eo pipefail
+#!nix-shell --pure -i bash -p bash nix nix-update git cacert
+set -euo pipefail
 
-verlte() {
-    printf '%s\n' "$1" "$2" | sort -C -V
-}
-
-new_version="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/OpenTabletDriver/OpenTabletDriver/releases" |
-    jq -r  'map(select(.prerelease == false)) | .[0].tag_name' |
-    cut -c2-)"
-old_version="$(nix --extra-experimental-features 'nix-command' eval --file default.nix opentabletdriver.version --raw)"
-
-if verlte "$new_version" "$old_version"; then
-  echo "Already up to date!"
-  [[ "${1}" != "--force" ]] && exit 0
-fi
-
-update-source-version opentabletdriver "$new_version"
-eval "$(nix-build -A opentabletdriver.fetch-deps --no-out-link)"
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
-nixfmt deps.nix
+prev_version=$(nix eval --raw -f. opentabletdriver.version)
+nix-update opentabletdriver
+[[ $(nix eval --raw -f. opentabletdriver.version) == "$prev_version" ]] ||
+  "$(nix-build . -A opentabletdriver.fetch-deps --no-out-link)"
