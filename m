From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] by-name: use more robust directory detection in Bash scripts
Date: Sun, 04 May 2025 23:07:16 +0000
Message-ID: <404239.patch.7551fb882d33@nixpkgs.nixlore.dev>
In-Reply-To: <404239@nixpkgs.nixlore.dev>
References: <404239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404239/commits/7551fb882d3340020c007ba882211a503bcc3d08
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/adi1090x-plymouth-themes/update.sh      | 10 +++++-----
 pkgs/by-name/at/attic-client/update.sh         |  5 ++++-
 .../az/azure-static-sites-client/update.sh     |  6 +++---
 pkgs/by-name/ca/cacert/update.sh               |  3 ++-
 pkgs/by-name/co/collabora-online/update.sh     |  9 +++++----
 pkgs/by-name/da/dart-sass/update.sh            |  4 +++-
 pkgs/by-name/du/duckstation-bin/update.sh      |  4 +++-
 pkgs/by-name/en/ente-auth/update.sh            |  5 ++++-
 pkgs/by-name/fl/flut-renamer/update.sh         |  7 ++++---
 pkgs/by-name/fl/fluxcd/update.sh               |  4 +++-
 pkgs/by-name/gy/gyroflow/gyroflow-open.sh      |  7 +++++--
 pkgs/by-name/ib/ibm-plex/update.sh             | 18 ++++++++++--------
 pkgs/by-name/ke/keycastr/update.sh             |  4 +++-
 .../le/lessc/plugins/clean-css/update.sh       |  7 ++++---
 pkgs/by-name/li/libhsts/update.sh              |  4 +++-
 pkgs/by-name/lo/loopwm/update.sh               |  4 +++-
 pkgs/by-name/pc/pcsx2-bin/update.sh            |  4 +++-
 pkgs/by-name/pr/protoc-gen-dart/update.sh      |  5 ++++-
 pkgs/by-name/pr/prowlarr/update.sh             |  8 ++++----
 pkgs/by-name/pr/proxypin/update.sh             |  7 ++++---
 pkgs/by-name/re/readarr/update.sh              |  8 ++++----
 pkgs/by-name/re/redmine/update.sh              |  5 +++--
 pkgs/by-name/ru/rure/update.sh                 |  4 +++-
 pkgs/by-name/sh/sharedown/update.sh            |  7 ++++---
 pkgs/by-name/si/simple-live-app/update.sh      |  7 ++++---
 pkgs/by-name/ug/uglify-js/update.sh            |  9 +++++----
 .../by-name/vm/vmware-horizon-client/update.sh |  4 +++-
 pkgs/by-name/vs/vscode-runner/update.sh        |  4 +++-
 pkgs/by-name/vu/vulkan-cts/update.sh           |  6 +++++-
 pkgs/by-name/wa/warp-terminal/update.sh        |  5 ++++-
 pkgs/by-name/wh/whisparr/update.sh             |  8 ++++----
 pkgs/by-name/wi/windsend/update.sh             |  7 ++++---
 pkgs/by-name/xc/xcursor-pro/update.sh          | 11 ++++++-----
 pkgs/by-name/ze/zerotierone/update.sh          |  4 +++-
 pkgs/by-name/zr/zram-generator/update.sh       |  4 +++-
 35 files changed, 137 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/ad/adi1090x-plymouth-themes/update.sh b/pkgs/by-name/ad/adi1090x-plymouth-themes/update.sh
index 0fe5db726b3f..25a3d82b1bad 100755
--- a/pkgs/by-name/ad/adi1090x-plymouth-themes/update.sh
+++ b/pkgs/by-name/ad/adi1090x-plymouth-themes/update.sh
@@ -3,6 +3,8 @@
 
 set -eo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 curl_args=( '--silent' )
 
 # optionally takes a GITHUB_TOKEN to overcome api rate limiting.
@@ -12,9 +14,7 @@ if [ -n "$GITHUB_TOKEN" ]; then curl_args+=( --header "authorization: Bearer ${G
 curl_args+=( --url https://api.github.com/repos/adi1090x/plymouth-themes/releases/latest )
 theme_archives=$(curl "${curl_args[@]}" | jq -r '.assets' )
 
-dirname="$(dirname "$0")"
-
-printf '{\n' > "$dirname/shas.nix"
+printf '{\n' > "${SCRIPT_DIRECTORY}/shas.nix"
 
 while
   read -r file_path
@@ -22,7 +22,7 @@ do
     name="$(basename $file_path)"
     name="${name/.tar.gz/}"
 
-    printf '  "%s" = {\n    url = "%s";\n    sha = "%s";\n  };\n' "${name}" "$file_path" "$(nix-prefetch-url "$file_path")" >>"$dirname/shas.nix"
+    printf '  "%s" = {\n    url = "%s";\n    sha = "%s";\n  };\n' "${name}" "$file_path" "$(nix-prefetch-url "$file_path")" >>"${SCRIPT_DIRECTORY}/shas.nix"
 done < <(jq -r '.[].browser_download_url' <<<"$theme_archives")
 
-printf '}\n' >> "$dirname/shas.nix"
+printf '}\n' >> "${SCRIPT_DIRECTORY}/shas.nix"
diff --git a/pkgs/by-name/at/attic-client/update.sh b/pkgs/by-name/at/attic-client/update.sh
index e6ec0ab1296b..3b5c6e6c8c6c 100755
--- a/pkgs/by-name/at/attic-client/update.sh
+++ b/pkgs/by-name/at/attic-client/update.sh
@@ -15,7 +15,10 @@ fi
 
 set -x
 
-cd "$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 rev="$1"
 
 set -euo pipefail
diff --git a/pkgs/by-name/az/azure-static-sites-client/update.sh b/pkgs/by-name/az/azure-static-sites-client/update.sh
index 156771e7f12b..738d35ceee3c 100755
--- a/pkgs/by-name/az/azure-static-sites-client/update.sh
+++ b/pkgs/by-name/az/azure-static-sites-client/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
-curl -O --silent --output-dir "$dirname" 'https://swalocaldeploy.azureedge.net/downloads/versions.json'
-echo "" >> "$dirname/versions.json"
+curl -O --silent --output-dir "${SCRIPT_DIRECTORY}" 'https://swalocaldeploy.azureedge.net/downloads/versions.json'
+echo "" >> "${SCRIPT_DIRECTORY}/versions.json"
diff --git a/pkgs/by-name/ca/cacert/update.sh b/pkgs/by-name/ca/cacert/update.sh
index d578102ad56b..30ea3bac527b 100755
--- a/pkgs/by-name/ca/cacert/update.sh
+++ b/pkgs/by-name/ca/cacert/update.sh
@@ -21,8 +21,9 @@
 
 set -ex
 
-BASEDIR="$(dirname "$0")/../../../.."
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
+BASEDIR="${SCRIPT_DIRECTORY}/../../../.."
 
 CURRENT_PATH=$(nix-build --no-out-link -A cacert.out)
 PATCHED_PATH=$(nix-build --no-out-link -E "with import $BASEDIR {}; (cacert.override { nssOverride = nss_latest; }).out")
diff --git a/pkgs/by-name/co/collabora-online/update.sh b/pkgs/by-name/co/collabora-online/update.sh
index 4fb4eb12deb2..aecb277714f2 100755
--- a/pkgs/by-name/co/collabora-online/update.sh
+++ b/pkgs/by-name/co/collabora-online/update.sh
@@ -4,8 +4,9 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR/.."
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}/.."
 while ! test -f default.nix; do cd .. ; done
 NIXPKGS_DIR="$PWD"
 
@@ -26,7 +27,7 @@ cd "$TMPDIR"
 src="$(nix-build --no-link "$NIXPKGS_DIR" -A collabora-online.src)"
 cp "$src"/browser/package.json .
 npm install --package-lock-only
-cp ./package-lock.json "$PACKAGE_DIR"
+cp ./package-lock.json "${SCRIPT_DIRECTORY}"
 
 prev_npm_hash="$(nix-instantiate "$NIXPKGS_DIR" \
   --eval --json \
@@ -35,4 +36,4 @@ prev_npm_hash="$(nix-instantiate "$NIXPKGS_DIR" \
 )"
 new_npm_hash="$(prefetch-npm-deps ./package-lock.json)"
 
-sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "$PACKAGE_DIR/package.nix"
+sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "${SCRIPT_DIRECTORY}/package.nix"
diff --git a/pkgs/by-name/da/dart-sass/update.sh b/pkgs/by-name/da/dart-sass/update.sh
index 595349e1387c..8cf4ea8d836b 100755
--- a/pkgs/by-name/da/dart-sass/update.sh
+++ b/pkgs/by-name/da/dart-sass/update.sh
@@ -3,7 +3,9 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PACKAGE_DIR="$SCRIPT_DIRECTORY"
 cd "$PACKAGE_DIR/.."
 while ! test -f default.nix; do cd .. ; done
 NIXPKGS_DIR="$PWD"
diff --git a/pkgs/by-name/du/duckstation-bin/update.sh b/pkgs/by-name/du/duckstation-bin/update.sh
index 50d6017f7ccc..1ca2cdc1bbf7 100755
--- a/pkgs/by-name/du/duckstation-bin/update.sh
+++ b/pkgs/by-name/du/duckstation-bin/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "$0")" || exit 1
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY} || exit 1
 
 # Grab latest version, ignoring "latest" and "preview" tags
 LATEST_VER="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/stenzek/duckstation/releases" | jq -r '.[].tag_name' | grep '^v' | head -n 1 | sed 's/^v//')"
diff --git a/pkgs/by-name/en/ente-auth/update.sh b/pkgs/by-name/en/ente-auth/update.sh
index ed5d30529b60..2376d07d5d13 100755
--- a/pkgs/by-name/en/ente-auth/update.sh
+++ b/pkgs/by-name/en/ente-auth/update.sh
@@ -2,7 +2,10 @@
 #!nix-shell -i bash -p curl gojq nix-prefetch-github common-updater-scripts
 
 set -eou pipefail
-pkg_dir="$(dirname "$0")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+pkg_dir="${SCRIPT_DIRECTORY}"
 
 gh-curl () {
   curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$1"
diff --git a/pkgs/by-name/fl/flut-renamer/update.sh b/pkgs/by-name/fl/flut-renamer/update.sh
index e1e23f9bc891..fb03e5401971 100755
--- a/pkgs/by-name/fl/flut-renamer/update.sh
+++ b/pkgs/by-name/fl/flut-renamer/update.sh
@@ -3,8 +3,9 @@
 
 set -eou pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR"/..
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}"/..
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
 
@@ -30,5 +31,5 @@ TMPDIR="$(mktemp -d)"
 cp --recursive --no-preserve=mode "$src"/* $TMPDIR
 cd $TMPDIR
 flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
+yq . pubspec.lock >"${SCRIPT_DIRECTORY}"/pubspec.lock.json
 rm -rf $TMPDIR
diff --git a/pkgs/by-name/fl/fluxcd/update.sh b/pkgs/by-name/fl/fluxcd/update.sh
index bc229dd6c72e..d8c2013f9868 100755
--- a/pkgs/by-name/fl/fluxcd/update.sh
+++ b/pkgs/by-name/fl/fluxcd/update.sh
@@ -3,8 +3,10 @@
 
 set -x -eu -o pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
-FLUXCD_PATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
+FLUXCD_PATH="${SCRIPT_DIRECTORY}"
 
 OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; fluxcd.version or (builtins.parseDrvName fluxcd.name).version" | tr -d '"')"
 LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/fluxcd/flux2/releases/latest | jq -r '.tag_name')
diff --git a/pkgs/by-name/gy/gyroflow/gyroflow-open.sh b/pkgs/by-name/gy/gyroflow/gyroflow-open.sh
index 9bdcad70d99d..dd81af31bff3 100644
--- a/pkgs/by-name/gy/gyroflow/gyroflow-open.sh
+++ b/pkgs/by-name/gy/gyroflow/gyroflow-open.sh
@@ -1,6 +1,9 @@
 #!/usr/bin/env bash
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 if [ "$#" -ge 1 ]; then
-    exec "$(dirname "$0")"/gyroflow --open "$@"
+    exec "${SCRIPT_DIRECTORY}/gyroflow --open "$@"
 else
-    exec "$(dirname "$0")"/gyroflow "$@"
+    exec "${SCRIPT_DIRECTORY}/gyroflow "$@"
 fi
diff --git a/pkgs/by-name/ib/ibm-plex/update.sh b/pkgs/by-name/ib/ibm-plex/update.sh
index dd91a5521e9d..695a90c66924 100755
--- a/pkgs/by-name/ib/ibm-plex/update.sh
+++ b/pkgs/by-name/ib/ibm-plex/update.sh
@@ -3,6 +3,8 @@
 #  shellcheck shell=bash
 set -eo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 families=(
     "serif"
     "sans"
@@ -22,22 +24,22 @@ families=(
 
 version=$(curl --silent 'https://api.github.com/repos/IBM/plex/releases/latest' | jq -r '.tag_name | sub("^@ibm/[\\w-]+@"; "")')
 
-dirname="$(dirname "$0")"
-echo \""${version}"\" >"$dirname/version-new.nix"
-if diff -q "$dirname/version-new.nix" "$dirname/version.nix"; then
+
+echo \""${version}"\" >"${SCRIPT_DIRECTORY}/version-new.nix"
+if diff -q "${SCRIPT_DIRECTORY}/version-new.nix" "${SCRIPT_DIRECTORY}/version.nix"; then
     echo No new version available, current: "$version"
-    rm "$dirname/version-new.nix"
+    rm "${SCRIPT_DIRECTORY}/version-new.nix"
     exit 0
 else
     echo Updated to version "$version"
-    mv "$dirname/version-new.nix" "$dirname/version.nix"
+    mv "${SCRIPT_DIRECTORY}/version-new.nix" "${SCRIPT_DIRECTORY}/version.nix"
 fi
 
-printf '{\n' > "$dirname/hashes.nix"
+printf '{\n' > "${SCRIPT_DIRECTORY}/hashes.nix"
 
 for family in "${families[@]}"; do
     url="https://github.com/IBM/plex/releases/download/%40ibm%2Fplex-${family}%40${version}/ibm-plex-${family}.zip"
-    printf '  "%s" = "%s";\n' "$family" "$(nix-prefetch-url --unpack "$url" | xargs nix hash convert --hash-algo sha256)" >>"$dirname/hashes.nix"
+    printf '  "%s" = "%s";\n' "$family" "$(nix-prefetch-url --unpack "$url" | xargs nix hash convert --hash-algo sha256)" >>"${SCRIPT_DIRECTORY}/hashes.nix"
 done
 
-printf '}\n' >> "$dirname/hashes.nix"
+printf '}\n' >> "${SCRIPT_DIRECTORY}/hashes.nix"
diff --git a/pkgs/by-name/ke/keycastr/update.sh b/pkgs/by-name/ke/keycastr/update.sh
index b564ff9f52e0..687f602dc834 100755
--- a/pkgs/by-name/ke/keycastr/update.sh
+++ b/pkgs/by-name/ke/keycastr/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "$0")" || exit 1
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}" || exit 1
 
 # Grab latest release version
 LATEST_VER="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/keycastr/keycastr/releases/latest" | jq -r '.tag_name' | sed 's/^v//')"
diff --git a/pkgs/by-name/le/lessc/plugins/clean-css/update.sh b/pkgs/by-name/le/lessc/plugins/clean-css/update.sh
index 78d1d063a9e9..b5241ed695ec 100755
--- a/pkgs/by-name/le/lessc/plugins/clean-css/update.sh
+++ b/pkgs/by-name/le/lessc/plugins/clean-css/update.sh
@@ -3,8 +3,9 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR/.."
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}/.."
 while ! test -f flake.nix; do cd .. ; done
 NIXPKGS_DIR="$PWD"
 
@@ -28,4 +29,4 @@ prev_npm_hash="$(
   | jq -r .
 )"
 new_npm_hash="$(prefetch-npm-deps "$src/package-lock.json")"
-sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "$PACKAGE_DIR/default.nix"
+sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "${SCRIPT_DIRECTORY}/default.nix"
diff --git a/pkgs/by-name/li/libhsts/update.sh b/pkgs/by-name/li/libhsts/update.sh
index f80966e08c9a..9fff538ca6fe 100755
--- a/pkgs/by-name/li/libhsts/update.sh
+++ b/pkgs/by-name/li/libhsts/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail -x
 
-cd "$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 chromium_version=$(curl -s "https://api.github.com/repos/chromium/chromium/tags" | jq -r 'map(select(.prerelease | not)) | .[1].name')
 sha256=$(nix-prefetch-url "https://raw.github.com/chromium/chromium/$chromium_version/net/http/transport_security_state_static.json")
diff --git a/pkgs/by-name/lo/loopwm/update.sh b/pkgs/by-name/lo/loopwm/update.sh
index 82b720fa98fd..4ad8acf28ebc 100755
--- a/pkgs/by-name/lo/loopwm/update.sh
+++ b/pkgs/by-name/lo/loopwm/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "$0")" || exit 1
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}" || exit 1
 
 # Grab latest release version
 LOOPWM_LATEST_VER="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/MrKai77/Loop/releases/latest" | jq -r '.tag_name' | sed 's/^v//')"
diff --git a/pkgs/by-name/pc/pcsx2-bin/update.sh b/pkgs/by-name/pc/pcsx2-bin/update.sh
index 8748a75a3bbc..c7ef16696d8a 100755
--- a/pkgs/by-name/pc/pcsx2-bin/update.sh
+++ b/pkgs/by-name/pc/pcsx2-bin/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "$0")" || exit 1
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}" || exit 1
 
 # Grab latest version, ignoring "latest" and "preview" tags
 LATEST_VER="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/PCSX2/pcsx2/releases" | jq -r '.[0].tag_name' | sed 's/^v//')"
diff --git a/pkgs/by-name/pr/protoc-gen-dart/update.sh b/pkgs/by-name/pr/protoc-gen-dart/update.sh
index 888315460c49..e0f8a270ff55 100755
--- a/pkgs/by-name/pr/protoc-gen-dart/update.sh
+++ b/pkgs/by-name/pr/protoc-gen-dart/update.sh
@@ -3,7 +3,10 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PACKAGE_DIR="${SCRIPT_DIRECTORY}"
+
 cd "$PACKAGE_DIR/.."
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
diff --git a/pkgs/by-name/pr/prowlarr/update.sh b/pkgs/by-name/pr/prowlarr/update.sh
index 17fcde224089..984ed3223cef 100755
--- a/pkgs/by-name/pr/prowlarr/update.sh
+++ b/pkgs/by-name/pr/prowlarr/update.sh
@@ -3,7 +3,7 @@
 
 set -eou pipefail
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 updateHash()
 {
@@ -19,15 +19,15 @@ updateHash()
     hash=$(nix-prefetch-url --type sha256 $url)
     sriHash="$(nix hash to-sri --type sha256 $hash)"
 
-    sed -i "s|$system = \"sha256-[a-zA-Z0-9\/+-=]*\";|$system = \"$sriHash\";|g" "$dirname/package.nix"
+    sed -i "s|$system = \"sha256-[a-zA-Z0-9\/+-=]*\";|$system = \"$sriHash\";|g" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
 updateVersion()
 {
-    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/package.nix"
+    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
-currentVersion=$(cd $dirname && nix eval --raw -f ../../../.. prowlarr.version)
+currentVersion=$(cd ${SCRIPT_DIRECTORY} && nix eval --raw -f ../../../.. prowlarr.version)
 
 latestTag=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr $latestTag : 'v\(.*\)')"
diff --git a/pkgs/by-name/pr/proxypin/update.sh b/pkgs/by-name/pr/proxypin/update.sh
index a9c584fe312d..05dcf12b0f85 100755
--- a/pkgs/by-name/pr/proxypin/update.sh
+++ b/pkgs/by-name/pr/proxypin/update.sh
@@ -3,8 +3,9 @@
 
 set -eou pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR"/..
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}"/..
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
 
@@ -30,5 +31,5 @@ TMPDIR="$(mktemp -d)"
 cp --recursive --no-preserve=mode "$src"/* $TMPDIR
 cd $TMPDIR
 flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
+yq . pubspec.lock >"${SCRIPT_DIRECTORY}"/pubspec.lock.json
 rm -rf $TMPDIR
diff --git a/pkgs/by-name/re/readarr/update.sh b/pkgs/by-name/re/readarr/update.sh
index 4334c3aa8527..1374c6abde8e 100755
--- a/pkgs/by-name/re/readarr/update.sh
+++ b/pkgs/by-name/re/readarr/update.sh
@@ -3,7 +3,7 @@
 
 set -e
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 updateHash()
 {
@@ -17,15 +17,15 @@ updateHash()
     hash=$(nix-prefetch-url --type sha256 $url)
     sriHash="$(nix hash to-sri --type sha256 $hash)"
 
-    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/package.nix"
+    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
 updateVersion()
 {
-    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/package.nix"
+    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
-currentVersion=$(cd $dirname && nix eval --raw -f ../../../.. readarr.version)
+currentVersion=$(cd ${SCRIPT_DIRECTORY} && nix eval --raw -f ../../../.. readarr.version)
 
 # We cannot use the latest releases as in the past Readarr released old version with v2.0 and then went back to 0.1
 latestTag=$(curl https://api.github.com/repos/Readarr/Readarr/releases | jq -r ".[0].tag_name")
diff --git a/pkgs/by-name/re/redmine/update.sh b/pkgs/by-name/re/redmine/update.sh
index 11ad8e6e5b25..386e936da1cb 100755
--- a/pkgs/by-name/re/redmine/update.sh
+++ b/pkgs/by-name/re/redmine/update.sh
@@ -5,8 +5,9 @@
 #   1. Copy Gemfile from new Redmine version to this folder
 #   2. Manually modify the database lines in Gemfile (diff the two files, it's obvious)
 
-pkg_dir="$(dirname "$0")"
-cd ${pkg_dir}
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 for file in "gemset.nix" "Gemfile.lock"; do
   if [ -f ${file} ]; then
diff --git a/pkgs/by-name/ru/rure/update.sh b/pkgs/by-name/ru/rure/update.sh
index 4ee38a3d57b5..58e1886cf894 100755
--- a/pkgs/by-name/ru/rure/update.sh
+++ b/pkgs/by-name/ru/rure/update.sh
@@ -4,7 +4,9 @@
 
 set -eu
 
-cd "$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 crate=rure
 
diff --git a/pkgs/by-name/sh/sharedown/update.sh b/pkgs/by-name/sh/sharedown/update.sh
index 574f24c2273c..256ae156dae9 100755
--- a/pkgs/by-name/sh/sharedown/update.sh
+++ b/pkgs/by-name/sh/sharedown/update.sh
@@ -3,6 +3,8 @@
 
 set -euo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/kylon/Sharedown/releases/latest" | jq -r '.tag_name')
 currentVersion=$(nix-instantiate --eval --expr 'with import ./. {}; sharedown.version' | tr -d '"')
 
@@ -13,12 +15,11 @@ fi
 
 update-source-version sharedown "$latestVersion"
 
-dirname="$(realpath "$(dirname "$0")")"
 sourceDir="$(nix-build -A sharedown.src --no-out-link)"
 tempDir="$(mktemp -d)"
 
 cp -r "$sourceDir"/* "$tempDir"
 cd "$tempDir"
 PUPPETEER_SKIP_DOWNLOAD=1 yarn install
-yarn2nix >"$dirname/yarndeps.nix"
-cp -r yarn.lock "$dirname"
+yarn2nix >"${SCRIPT_DIRECTORY}/yarndeps.nix"
+cp -r yarn.lock "${SCRIPT_DIRECTORY}"
diff --git a/pkgs/by-name/si/simple-live-app/update.sh b/pkgs/by-name/si/simple-live-app/update.sh
index 8a22cb2fc38d..6ca0e5157323 100755
--- a/pkgs/by-name/si/simple-live-app/update.sh
+++ b/pkgs/by-name/si/simple-live-app/update.sh
@@ -3,8 +3,9 @@
 
 set -eou pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR"/..
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}"/..
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
 
@@ -30,5 +31,5 @@ TMPDIR="$(mktemp -d)"
 cp --recursive --no-preserve=mode "$src"/* $TMPDIR
 cd "$TMPDIR"/simple_live_app
 flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
+yq . pubspec.lock >"${SCRIPT_DIRECTORY}"/pubspec.lock.json
 rm -rf $TMPDIR
diff --git a/pkgs/by-name/ug/uglify-js/update.sh b/pkgs/by-name/ug/uglify-js/update.sh
index 3c003b6c8694..347861d4e0b8 100755
--- a/pkgs/by-name/ug/uglify-js/update.sh
+++ b/pkgs/by-name/ug/uglify-js/update.sh
@@ -3,8 +3,9 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR/.."
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}/.."
 while ! test -f flake.nix; do cd .. ; done
 NIXPKGS_DIR="$PWD"
 
@@ -26,7 +27,7 @@ cp $src/package*.json .
 # Maybe one day upstream may ship a package-lock.json,
 # until then we must generate a fresh one
 test -f package-lock.json || npm install --package-lock-only
-cp -v package-lock.json "$PACKAGE_DIR/package-lock.json"
+cp -v package-lock.json "${SCRIPT_DIRECTORY}/package-lock.json"
 
 prev_npm_hash=$(
   nix-instantiate "$NIXPKGS_DIR" \
@@ -34,4 +35,4 @@ prev_npm_hash=$(
   | jq -r .
 )
 new_npm_hash=$(prefetch-npm-deps ./package-lock.json)
-sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "$PACKAGE_DIR/package.nix"
+sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "${SCRIPT_DIRECTORY}/package.nix"
diff --git a/pkgs/by-name/vm/vmware-horizon-client/update.sh b/pkgs/by-name/vm/vmware-horizon-client/update.sh
index cbac1ab73fa9..42df9fcf27c5 100755
--- a/pkgs/by-name/vm/vmware-horizon-client/update.sh
+++ b/pkgs/by-name/vm/vmware-horizon-client/update.sh
@@ -2,6 +2,8 @@
 #!nix-shell -p curl -p jq -p common-updater-scripts -i bash
 set -e
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=vmware_horizon_clients&version=horizon_8&dlgType=PRODUCT_BINARY'
 
 function getTarballMetaUrl {
@@ -23,5 +25,5 @@ echo "version: $ver"
 echo "tar url: $url"
 echo " sha256: $sum"
 
-cd "$(dirname "$0")/../../../../.."
+cd "${SCRIPT_DIRECTORY}/../../../../.."
 update-source-version vmware-horizon-client.unwrapped "$ver" "$sum" "$url"
diff --git a/pkgs/by-name/vs/vscode-runner/update.sh b/pkgs/by-name/vs/vscode-runner/update.sh
index faef7c5b66e6..0b31c855b066 100755
--- a/pkgs/by-name/vs/vscode-runner/update.sh
+++ b/pkgs/by-name/vs/vscode-runner/update.sh
@@ -3,7 +3,9 @@
 
 set -xeu -o pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PACKAGE_DIR="${SCRIPT_DIRECTORY}"
 cd "$PACKAGE_DIR/.."
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
diff --git a/pkgs/by-name/vu/vulkan-cts/update.sh b/pkgs/by-name/vu/vulkan-cts/update.sh
index 11081d8708dc..9a47b4c3f6c1 100755
--- a/pkgs/by-name/vu/vulkan-cts/update.sh
+++ b/pkgs/by-name/vu/vulkan-cts/update.sh
@@ -17,5 +17,9 @@ trap "rm -rf $tmpDir" EXIT
 
 curl -s "https://raw.githubusercontent.com/KhronosGroup/VK-GL-CTS/$rawVersion/external/fetch_sources.py" -o "$tmpDir/fetch_sources.py"
 sed -i '/from ctsbuild.common import/d' "$tmpDir/fetch_sources.py"
-cd "$(dirname "$0")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 PYTHONPATH="$tmpDir/" ./vk-cts-sources.py
diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
index 2ea6f06b9e18..c3862c9b413a 100755
--- a/pkgs/by-name/wa/warp-terminal/update.sh
+++ b/pkgs/by-name/wa/warp-terminal/update.sh
@@ -3,7 +3,10 @@
 #shellcheck shell=bash
 set -eu -o pipefail
 
-cd "$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 nixpkgs=../../../../.
 
 err() {
diff --git a/pkgs/by-name/wh/whisparr/update.sh b/pkgs/by-name/wh/whisparr/update.sh
index 6e9b69e65a02..7bb08b6950e4 100755
--- a/pkgs/by-name/wh/whisparr/update.sh
+++ b/pkgs/by-name/wh/whisparr/update.sh
@@ -4,12 +4,12 @@
 
 set -e
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 updateVersion() {
   version=$1
   echo "Updating the version..."
-  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "$dirname/package.nix"
+  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
 updateHash()
@@ -26,12 +26,12 @@ updateHash()
   hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
   sriHash="$(nix hash to-sri --type sha256 "$hash")"
 
-  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "$dirname/package.nix"
+  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
 echo "Checking for updates of Whisparr..."
 
-currentVersion=$(nix eval --raw -f "$dirname"/../../../.. whisparr.version)
+currentVersion=$(nix eval --raw -f "${SCRIPT_DIRECTORY}"/../../../.. whisparr.version)
 echo "Current version: \`$currentVersion\`."
 
 echo "Fetching the latest version..."
diff --git a/pkgs/by-name/wi/windsend/update.sh b/pkgs/by-name/wi/windsend/update.sh
index 4a736638c82d..796d936356ac 100755
--- a/pkgs/by-name/wi/windsend/update.sh
+++ b/pkgs/by-name/wi/windsend/update.sh
@@ -3,8 +3,9 @@
 
 set -eou pipefail
 
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR"/..
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd "${SCRIPT_DIRECTORY}"/..
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
 
@@ -30,5 +31,5 @@ TMPDIR="$(mktemp -d)"
 cp --recursive --no-preserve=mode "$src"/* $TMPDIR
 cd "$TMPDIR"/flutter/wind_send
 flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
+yq . pubspec.lock >"${SCRIPT_DIRECTORY}"/pubspec.lock.json
 rm -rf $TMPDIR
diff --git a/pkgs/by-name/xc/xcursor-pro/update.sh b/pkgs/by-name/xc/xcursor-pro/update.sh
index 5b720f4ffc9a..f1d882a8e71d 100755
--- a/pkgs/by-name/xc/xcursor-pro/update.sh
+++ b/pkgs/by-name/xc/xcursor-pro/update.sh
@@ -5,16 +5,17 @@ latest_release=$(curl --silent https://api.github.com/repos/ful1e5/XCursor-pro/r
 version=$(jq -r '.tag_name' <<<"$latest_release")
 version="${version#*v}"
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 if [ "$UPDATE_NIX_OLD_VERSION" = "$version" ]; then
     printf 'No new version available, current: %s\n' $version
     exit 0
 else
     printf 'Updated to version %s\n' $version
-    sed -i "s/version = \"$UPDATE_NIX_OLD_VERSION\"/version = \"$version\"/" "$dirname/package.nix"
+    sed -i "s/version = \"$UPDATE_NIX_OLD_VERSION\"/version = \"$version\"/" "${SCRIPT_DIRECTORY}/package.nix"
 fi
 
-printf '{\n' > "$dirname/sources.nix"
+printf '{\n' > "${SCRIPT_DIRECTORY}/sources.nix"
 
 while
   read -r name
@@ -28,9 +29,9 @@ do
         printf '    url = \"%s\";\n' "$url"
         printf '    sha256 = \"%s\";\n' "$(nix-prefetch-url "$url")"
         printf '  };\n'
-    } >> "$dirname/sources.nix"
+    } >> "${SCRIPT_DIRECTORY}/sources.nix"
 done < <(jq -r '.assets[] |
                 select(.name | endswith(".tar.xz") and (contains("all") | not)) |
                 .name, .browser_download_url' <<<"$latest_release")
 
-printf '}\n' >> "$dirname/sources.nix"
+printf '}\n' >> "${SCRIPT_DIRECTORY}/sources.nix"
diff --git a/pkgs/by-name/ze/zerotierone/update.sh b/pkgs/by-name/ze/zerotierone/update.sh
index 7df1f08d3253..9b65218cab13 100755
--- a/pkgs/by-name/ze/zerotierone/update.sh
+++ b/pkgs/by-name/ze/zerotierone/update.sh
@@ -1,7 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq common-updater-scripts
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 version=$(curl --silent "https://api.github.com/repos/zerotier/ZeroTierOne/releases" | jq '.[0].tag_name' --raw-output)
 
-curl --silent "https://raw.githubusercontent.com/zerotier/ZeroTierOne/$version/rustybits/Cargo.lock" > "$(dirname "$0")/Cargo.lock"
+curl --silent "https://raw.githubusercontent.com/zerotier/ZeroTierOne/$version/rustybits/Cargo.lock" > "${SCRIPT_DIRECTORY}/Cargo.lock"
 update-source-version zerotierone "$version"
diff --git a/pkgs/by-name/zr/zram-generator/update.sh b/pkgs/by-name/zr/zram-generator/update.sh
index eae3c3dce27d..2e9796b388a1 100755
--- a/pkgs/by-name/zr/zram-generator/update.sh
+++ b/pkgs/by-name/zr/zram-generator/update.sh
@@ -4,6 +4,8 @@
 
 set -euo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 version=$(curl -s https://api.github.com/repos/systemd/zram-generator/tags | jq -r '.[0].name')
 update-source-version zram-generator "${version#v}"
 
@@ -12,4 +14,4 @@ trap 'rm -rf -- "${tmp}"' EXIT
 
 git clone --depth 1 --branch "${version}" https://github.com/systemd/zram-generator.git "${tmp}/zram-generator"
 cargo generate-lockfile --manifest-path "${tmp}/zram-generator/Cargo.toml"
-cp "${tmp}/zram-generator/Cargo.lock" "$(dirname "$0")/Cargo.lock"
+cp "${tmp}/zram-generator/Cargo.lock" "${SCRIPT_DIRECTORY}/Cargo.lock"
