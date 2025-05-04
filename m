From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] by-name: use more robust directory detection in Bash scripts
Date: Sun, 04 May 2025 23:07:17 +0000
Message-ID: <404239.patch.ae2e397f1d06@nixpkgs.nixlore.dev>
In-Reply-To: <404239@nixpkgs.nixlore.dev>
References: <404239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404239/commits/ae2e397f1d06a64c53efa89df23185a56e13f00a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/update.sh           |  4 +++-
 pkgs/by-name/bi/bicep/updater.sh                   |  5 ++++-
 pkgs/by-name/bi/bilibili/update.sh                 |  4 +++-
 pkgs/by-name/br/brave/update.sh                    |  4 ++--
 pkgs/by-name/bt/btcpayserver/update.sh             |  5 +++--
 pkgs/by-name/ca/cavalier/update.sh                 |  4 +++-
 pkgs/by-name/ch/chatgpt/update.sh                  |  4 +++-
 pkgs/by-name/ch/chrysalis/update.sh                |  4 +++-
 pkgs/by-name/cl/claude-code/update.sh              |  4 +++-
 pkgs/by-name/co/codebuff/update.sh                 |  4 +++-
 pkgs/by-name/co/coder/update.sh                    |  4 +++-
 pkgs/by-name/cr/crc/update.sh                      |  4 +++-
 pkgs/by-name/de/denaro/update.sh                   |  4 +++-
 pkgs/by-name/di/discordchatexporter-cli/updater.sh |  4 +++-
 .../di/discordchatexporter-desktop/updater.sh      |  5 ++++-
 pkgs/by-name/du/duckdb/update.sh                   |  5 ++++-
 pkgs/by-name/ej/ejabberd/update.sh                 |  3 ++-
 pkgs/by-name/el/electrs/update.sh                  |  5 +++--
 pkgs/by-name/el/element-desktop/update.sh          |  4 +++-
 pkgs/by-name/gi/gitkraken/update.sh                |  5 +++--
 pkgs/by-name/gn/gnucash/update.sh                  |  5 ++++-
 pkgs/by-name/gr/graphite-cli/update.sh             |  5 ++++-
 pkgs/by-name/gr/gren/update.sh                     |  6 +++---
 pkgs/by-name/ho/homepage-dashboard/update.sh       |  5 ++++-
 pkgs/by-name/im/immich/update.sh                   |  4 +++-
 pkgs/by-name/in/invidious/update.sh                |  4 +++-
 pkgs/by-name/io/iosevka-bin/update-bin.sh          |  4 +++-
 pkgs/by-name/jd/jdt-language-server/update.sh      |  5 ++++-
 pkgs/by-name/je/jekyll/update.sh                   |  4 ++--
 pkgs/by-name/la/laravel/update.sh                  |  4 ++--
 pkgs/by-name/mo/mongosh/update.sh                  |  4 +++-
 pkgs/by-name/ms/msgraph-cli/update.sh              |  6 +++++-
 pkgs/by-name/mu/multipass/update.sh                |  4 +++-
 pkgs/by-name/nb/nbxplorer/update.sh                |  4 ++--
 pkgs/by-name/nb/nbxplorer/util/update-common.sh    |  5 +++--
 pkgs/by-name/ng/ngrok/update.sh                    |  4 +++-
 pkgs/by-name/ni/nix-output-monitor/update.sh       |  7 ++++---
 pkgs/by-name/ni/nixfmt-rfc-style/update.sh         |  8 +++++---
 pkgs/by-name/no/node-gyp/update.sh                 |  5 ++++-
 pkgs/by-name/no/node-red/update.sh                 |  4 +++-
 pkgs/by-name/oa/oama/update.sh                     |  6 +++---
 pkgs/by-name/od/odoo/update.sh                     |  7 ++++---
 pkgs/by-name/od/odoo16/update.sh                   |  7 ++++---
 pkgs/by-name/od/odoo17/update.sh                   |  7 ++++---
 pkgs/by-name/om/omnisharp-roslyn/update.sh         |  4 +++-
 pkgs/by-name/op/opengist/update.sh                 |  9 ++++++---
 pkgs/by-name/os/osu-lazer-bin/update.sh            |  5 ++++-
 pkgs/by-name/pa/parca/update.sh                    |  5 ++++-
 pkgs/by-name/po/pomerium/updater.sh                |  5 ++++-
 pkgs/by-name/pr/protoc-gen-es/update.sh            |  5 ++++-
 pkgs/by-name/qq/qq/update.sh                       |  4 +++-
 pkgs/by-name/ro/roslyn-ls/update.sh                |  4 +++-
 pkgs/by-name/ry/ryubing/updater.sh                 |  5 ++++-
 pkgs/by-name/rz/rzls/update.sh                     |  4 +++-
 pkgs/by-name/sh/shopify-cli/update.sh              |  5 +++--
 pkgs/by-name/si/signal-desktop-bin/update.sh       | 10 ++++++----
 pkgs/by-name/si/signal-desktop/update.sh           | 14 +++++++-------
 pkgs/by-name/su/sunshine/updater.sh                |  5 ++++-
 pkgs/by-name/sv/svelte-language-server/update.sh   |  4 +++-
 pkgs/by-name/sy/sysdig-cli-scanner/update.sh       |  4 ++--
 pkgs/by-name/ta/tabnine/update.sh                  | 12 ++++++------
 pkgs/by-name/tr/trilium-next-desktop/update.sh     |  4 +++-
 pkgs/by-name/ty/typesense/update.sh                |  5 ++++-
 pkgs/by-name/un/unsure/update.sh                   |  6 ++++--
 pkgs/by-name/vi/viddy/update.sh                    |  4 ++--
 pkgs/by-name/vu/vue-language-server/update.sh      |  5 ++++-
 pkgs/by-name/wi/windmill/update-librusty.sh        |  7 ++++---
 pkgs/by-name/ya/yarn-lock-converter/update.sh      |  4 +++-
 pkgs/by-name/ya/yazi-unwrapped/update.sh           |  5 +++--
 pkgs/by-name/zo/zoom-us/update.sh                  |  5 +++--
 70 files changed, 242 insertions(+), 116 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/update.sh b/pkgs/by-name/_1/_1password-gui/update.sh
index 1d31ef972f76..1ff488883e24 100755
--- a/pkgs/by-name/_1/_1password-gui/update.sh
+++ b/pkgs/by-name/_1/_1password-gui/update.sh
@@ -4,7 +4,9 @@
 
 set -euo pipefail
 
-cd -- "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 mk_url() {
   local \
diff --git a/pkgs/by-name/bi/bicep/updater.sh b/pkgs/by-name/bi/bicep/updater.sh
index 77763e8759a5..3ee48e04f558 100755
--- a/pkgs/by-name/bi/bicep/updater.sh
+++ b/pkgs/by-name/bi/bicep/updater.sh
@@ -2,7 +2,10 @@
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 
 set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- ${SCRIPT_DIRECTORY}
 
 deps_file="$(realpath "./deps.json")"
 new_version="$(curl -s "https://api.github.com/repos/azure/bicep/releases?per_page=1" | jq -r '.[0].name')"
diff --git a/pkgs/by-name/bi/bilibili/update.sh b/pkgs/by-name/bi/bilibili/update.sh
index 5bd8dea6fdfd..57dcb52a6d97 100755
--- a/pkgs/by-name/bi/bilibili/update.sh
+++ b/pkgs/by-name/bi/bilibili/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 payload=$(curl https://api.github.com/repos/msojocs/bilibili-linux/releases/latest)
 version=$(jq -r .tag_name <<< "$payload" | cut -c 2-)
diff --git a/pkgs/by-name/br/brave/update.sh b/pkgs/by-name/br/brave/update.sh
index f806154aa9dc..870931a44f0a 100755
--- a/pkgs/by-name/br/brave/update.sh
+++ b/pkgs/by-name/br/brave/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused nix jq
 
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
 latestVersion="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/brave/brave-browser/releases/latest" | jq -r '.tag_name' | sed 's/^v//')"
 
@@ -10,7 +10,7 @@ hashAmd64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "
 hashAarch64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-v${latestVersion}-darwin-arm64.zip")")"
 hashAmd64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-v${latestVersion}-darwin-x64.zip")")"
 
-cat > $SCRIPT_DIR/package.nix << EOF
+cat > $SCRIPT_DIRECTORY/package.nix << EOF
 # Expression generated by update.sh; do not edit it by hand!
 { stdenv, callPackage, ... }@args:
 
diff --git a/pkgs/by-name/bt/btcpayserver/update.sh b/pkgs/by-name/bt/btcpayserver/update.sh
index e1e513702535..ea936b50a1fb 100755
--- a/pkgs/by-name/bt/btcpayserver/update.sh
+++ b/pkgs/by-name/bt/btcpayserver/update.sh
@@ -1,8 +1,9 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-cd "$scriptDir"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 echo "Updating nbxplorer"
 ../../nb/nbxplorer/update.sh
diff --git a/pkgs/by-name/ca/cavalier/update.sh b/pkgs/by-name/ca/cavalier/update.sh
index 1dc8cd08998e..a7d238cd1ccb 100755
--- a/pkgs/by-name/ca/cavalier/update.sh
+++ b/pkgs/by-name/ca/cavalier/update.sh
@@ -4,6 +4,8 @@
 
 set -eu -o pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
     https://api.github.com/repos/NickvisionApps/Cavalier/releases/latest | jq -e -r .tag_name)
 old_version=$(nix-instantiate --eval -A cavalier.version | jq -e -r)
@@ -15,4 +17,4 @@ fi
 
 update-source-version cavalier "$version"
 
-$(nix-build -A cavalier.fetch-deps --no-out-link) "$(dirname -- "${BASH_SOURCE[0]}")/deps.nix"
+$(nix-build -A cavalier.fetch-deps --no-out-link) "${SCRIPT_DIRECTORY}/deps.nix"
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 03b9176ed146..4d2557dfa446 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -10,7 +10,9 @@ DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@u
 
 HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix hash convert --hash-algo sha256)
 
-SOURCE_NIX="$(dirname ${BASH_SOURCE[0]})/source.nix"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+SOURCE_NIX="${SCRIPT_DIRECTORY}/source.nix"
 
 cat > "${SOURCE_NIX}" << _EOF_
 {
diff --git a/pkgs/by-name/ch/chrysalis/update.sh b/pkgs/by-name/ch/chrysalis/update.sh
index 182d47a9285a..27e231107678 100755
--- a/pkgs/by-name/ch/chrysalis/update.sh
+++ b/pkgs/by-name/ch/chrysalis/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+cd -- "${SCRIPT_DIRECTORY}"
+
 DRV_DIR="$PWD"
 
 relinfo=$(curl -sL 'https://api.github.com/repos/keyboardio/chrysalis/releases' | jq 'map(select(.prerelease == false)) | max_by(.tag_name)')
diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
index 923307d4df3c..6d2b5daceb9b 100755
--- a/pkgs/by-name/cl/claude-code/update.sh
+++ b/pkgs/by-name/cl/claude-code/update.sh
@@ -6,7 +6,9 @@ set -euo pipefail
 version=$(npm view @anthropic-ai/claude-code version)
 
 # Generate updated lock file
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 npm i --package-lock-only @anthropic-ai/claude-code@"$version"
 rm -f package.json
 
diff --git a/pkgs/by-name/co/codebuff/update.sh b/pkgs/by-name/co/codebuff/update.sh
index 42d231f07b65..73f72567191e 100755
--- a/pkgs/by-name/co/codebuff/update.sh
+++ b/pkgs/by-name/co/codebuff/update.sh
@@ -6,7 +6,9 @@ set -euo pipefail
 version=$(npm view codebuff version)
 
 # Generate updated lock file
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 npm i --package-lock-only codebuff@"$version"
 rm -f package.json
 
diff --git a/pkgs/by-name/co/coder/update.sh b/pkgs/by-name/co/coder/update.sh
index 6c12ef73b191..439f80f54a3d 100755
--- a/pkgs/by-name/co/coder/update.sh
+++ b/pkgs/by-name/co/coder/update.sh
@@ -3,7 +3,9 @@
 
 set -eu -o pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # The released tagged as "latest" is always stable.
 LATEST_STABLE_VERSION=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --fail -sSL https://api.github.com/repos/coder/coder/releases/latest | jq -r '.tag_name | sub("^v"; "")')
diff --git a/pkgs/by-name/cr/crc/update.sh b/pkgs/by-name/cr/crc/update.sh
index d022177a9354..e6c72884fe71 100755
--- a/pkgs/by-name/cr/crc/update.sh
+++ b/pkgs/by-name/cr/crc/update.sh
@@ -6,8 +6,10 @@ set -x -eu -o pipefail
 WORKDIR=$(mktemp -d)
 trap "rm -rf ${WORKDIR}" EXIT
 
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
 NIXPKGS_CRC_FOLDER=$(
-    cd $(dirname ${BASH_SOURCE[0]})
+    cd -- ${SCRIPT_DIRECTORY}
     pwd -P
 )
 cd ${NIXPKGS_CRC_FOLDER}
diff --git a/pkgs/by-name/de/denaro/update.sh b/pkgs/by-name/de/denaro/update.sh
index 545cbf1e827a..3a46989cddc2 100755
--- a/pkgs/by-name/de/denaro/update.sh
+++ b/pkgs/by-name/de/denaro/update.sh
@@ -15,4 +15,6 @@ fi
 
 update-source-version denaro "$version"
 
-$(nix-build -A denaro.fetch-deps --no-out-link) "$(dirname -- "${BASH_SOURCE[0]}")/deps.nix"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+$(nix-build -A denaro.fetch-deps --no-out-link) "${SCRIPT_DIRECTORY}/deps.nix"
diff --git a/pkgs/by-name/di/discordchatexporter-cli/updater.sh b/pkgs/by-name/di/discordchatexporter-cli/updater.sh
index d61235ef5c6f..4253bd928c2b 100755
--- a/pkgs/by-name/di/discordchatexporter-cli/updater.sh
+++ b/pkgs/by-name/di/discordchatexporter-cli/updater.sh
@@ -1,7 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 new_version="$(curl -s "https://api.github.com/repos/tyrrrz/DiscordChatExporter/releases?per_page=1" | jq -r '.[0].name')"
 old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
diff --git a/pkgs/by-name/di/discordchatexporter-desktop/updater.sh b/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
index 0487fd1c392c..58c24f258c53 100755
--- a/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
+++ b/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
@@ -1,7 +1,10 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- ${SCRIPT_DIRECTORY}
 
 new_version="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/tyrrrz/DiscordChatExporter/releases?per_page=1" | jq -r '.[0].name')"
 old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
diff --git a/pkgs/by-name/du/duckdb/update.sh b/pkgs/by-name/du/duckdb/update.sh
index c440e2d5b1e2..6cb7e8003cff 100755
--- a/pkgs/by-name/du/duckdb/update.sh
+++ b/pkgs/by-name/du/duckdb/update.sh
@@ -3,7 +3,10 @@
 # shellcheck shell=bash
 
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd "${SCRIPT_DIRECTORY}"
 
 repo=duckdb
 owner=duckdb
diff --git a/pkgs/by-name/ej/ejabberd/update.sh b/pkgs/by-name/ej/ejabberd/update.sh
index af29359a58b3..4ab587f0fe24 100755
--- a/pkgs/by-name/ej/ejabberd/update.sh
+++ b/pkgs/by-name/ej/ejabberd/update.sh
@@ -16,7 +16,8 @@ fi
 update-source-version ejabberd "$version"
 
 sqlite=$(nix-build . -A sqlite.dev --no-link)
-rebardeps=$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")/rebar-deps.nix
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+rebardeps=${SCRIPT_DIRECTORY}/rebar-deps.nix
 tmpdir=$(mktemp -d)
 cp -r $(nix-build . --no-out-link -A ejabberd.src)/. "$tmpdir"
 cd "$tmpdir"
diff --git a/pkgs/by-name/el/electrs/update.sh b/pkgs/by-name/el/electrs/update.sh
index db6a2fa5639f..ec459aecf9d1 100755
--- a/pkgs/by-name/el/electrs/update.sh
+++ b/pkgs/by-name/el/electrs/update.sh
@@ -4,8 +4,9 @@ set -euo pipefail
 
 # Fetch latest release, GPG-verify the tag, update derivation
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../..)
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+nixpkgs=$(realpath "$SCRIPT_DIRECTORY"/../../../..)
 
 oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).electrs.version" | tr -d '"')
 version=$(curl -s --show-error "https://api.github.com/repos/romanz/electrs/releases/latest" | jq -r '.tag_name' | tail -c +2)
diff --git a/pkgs/by-name/el/element-desktop/update.sh b/pkgs/by-name/el/element-desktop/update.sh
index 20251b2644a4..f6ad8925cbbf 100755
--- a/pkgs/by-name/el/element-desktop/update.sh
+++ b/pkgs/by-name/el/element-desktop/update.sh
@@ -22,7 +22,9 @@ version="${version#v}"
 web_src="https://raw.githubusercontent.com/element-hq/element-web/v$version"
 web_src_hash=$(nix-prefetch-github element-hq element-web --rev v${version} | jq -r .hash)
 
-cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}" || exit 1
 
 web_tmpdir=$(mktemp -d)
 trap 'rm -rf "$web_tmpdir"' EXIT
diff --git a/pkgs/by-name/gi/gitkraken/update.sh b/pkgs/by-name/gi/gitkraken/update.sh
index b1f7938347e0..6290b53bdf71 100755
--- a/pkgs/by-name/gi/gitkraken/update.sh
+++ b/pkgs/by-name/gi/gitkraken/update.sh
@@ -3,8 +3,9 @@
 
 set -euo pipefail
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../..)
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+nixpkgs=$(realpath "${SCRIPT_DIRECTORY}"/../../../..)
 
 # All architectures are released together, therefore we get the latest version from the linux release
 # NOTE: for some reason, the darwin RELEASES (ie. /darwin/RELEASES) file returns a frozen version...
diff --git a/pkgs/by-name/gn/gnucash/update.sh b/pkgs/by-name/gn/gnucash/update.sh
index b339fd4a7c7c..d16cdb8cc8f9 100755
--- a/pkgs/by-name/gn/gnucash/update.sh
+++ b/pkgs/by-name/gn/gnucash/update.sh
@@ -18,7 +18,10 @@ src_hash=$(nix-hash --to-sri --type sha256 "$src_hash")
 src_doc_hash=$(nix-prefetch-github Gnucash gnucash-docs --rev "$latest_version" | jq -r .hash)
 src_doc_hash=$(nix-hash --to-sri --type sha256 "$src_doc_hash")
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 sed -i default.nix -e "s|$old_src_hash|$src_hash|"
 sed -i default.nix -e "s|$old_src_doc_hash|$src_doc_hash|"
 sed -i default.nix -e "/ version =/s|\"${UPDATE_NIX_OLD_VERSION}\"|\"${latest_version}\"|"
diff --git a/pkgs/by-name/gr/graphite-cli/update.sh b/pkgs/by-name/gr/graphite-cli/update.sh
index 2f89e6fcd18b..eb277f96b668 100755
--- a/pkgs/by-name/gr/graphite-cli/update.sh
+++ b/pkgs/by-name/gr/graphite-cli/update.sh
@@ -2,7 +2,10 @@
 #! nix-shell -i bash -p gnused nix nodejs prefetch-npm-deps wget
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+pushd -- "${SCRIPT_DIRECTORY}"
 
 version=$(npm view @withgraphite/graphite-cli version)
 tarball="graphite-cli-$version.tgz"
diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
index 1b697ecb88dd..f8f9c125d67f 100755
--- a/pkgs/by-name/gr/gren/update.sh
+++ b/pkgs/by-name/gr/gren/update.sh
@@ -3,9 +3,9 @@
 
 set -euo pipefail
 
-# This is the directory of this update.sh script.
-script_dir="$(dirname "${BASH_SOURCE[0]}")"
-derivation_file="${script_dir}/generated-package.nix"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+derivation_file="${SCRIPT_DIRECTORY}/generated-package.nix"
 latest_version="$(curl --silent 'https://api.github.com/repos/gren-lang/compiler/releases/latest' | jq --raw-output '.tag_name')"
 
 echo "Updating gren to version ${latest_version}."
diff --git a/pkgs/by-name/ho/homepage-dashboard/update.sh b/pkgs/by-name/ho/homepage-dashboard/update.sh
index 55ca003e8e23..01abb52234c7 100755
--- a/pkgs/by-name/ho/homepage-dashboard/update.sh
+++ b/pkgs/by-name/ho/homepage-dashboard/update.sh
@@ -3,7 +3,10 @@
 # shellcheck shell=bash
 set -euo pipefail
 nixpkgs="$(pwd)"
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # Generate the patch file that makes homepage-dashboard aware of the NIXPKGS_HOMEPAGE_CACHE_DIR environment variable.
 # Generating the patch this way ensures that both the patch is included, and the lock file is updated.
diff --git a/pkgs/by-name/im/immich/update.sh b/pkgs/by-name/im/immich/update.sh
index 1e11085e3adf..a58ada51f93d 100755
--- a/pkgs/by-name/im/immich/update.sh
+++ b/pkgs/by-name/im/immich/update.sh
@@ -2,7 +2,9 @@
 #!nix-shell -i bash -p curl jq prefetch-npm-deps nix-prefetch-github coreutils ripgrep
 
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
 version=$(curl -s "https://api.github.com/repos/immich-app/immich/releases/latest" | jq -r ".tag_name")
diff --git a/pkgs/by-name/in/invidious/update.sh b/pkgs/by-name/in/invidious/update.sh
index a23cc7de0cfe..1153d37c11ec 100755
--- a/pkgs/by-name/in/invidious/update.sh
+++ b/pkgs/by-name/in/invidious/update.sh
@@ -7,7 +7,9 @@ pkg='invidious'
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 info() {
     if [ -t 2 ]; then
diff --git a/pkgs/by-name/io/iosevka-bin/update-bin.sh b/pkgs/by-name/io/iosevka-bin/update-bin.sh
index 287ca1cdade4..40e4e4307222 100755
--- a/pkgs/by-name/io/iosevka-bin/update-bin.sh
+++ b/pkgs/by-name/io/iosevka-bin/update-bin.sh
@@ -2,7 +2,9 @@
 #! nix-shell -i bash -p curl jq
 
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 release=$(curl -s https://api.github.com/repos/be5invis/Iosevka/releases/latest)
 
diff --git a/pkgs/by-name/jd/jdt-language-server/update.sh b/pkgs/by-name/jd/jdt-language-server/update.sh
index 153d2024b1cb..1b1c60ae8362 100755
--- a/pkgs/by-name/jd/jdt-language-server/update.sh
+++ b/pkgs/by-name/jd/jdt-language-server/update.sh
@@ -3,7 +3,10 @@
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 DRV_DIR="$PWD"
 
 # scrape the downloads page for release info
diff --git a/pkgs/by-name/je/jekyll/update.sh b/pkgs/by-name/je/jekyll/update.sh
index 6d97872e2bf6..261bfb8c5462 100755
--- a/pkgs/by-name/je/jekyll/update.sh
+++ b/pkgs/by-name/je/jekyll/update.sh
@@ -3,10 +3,10 @@
 
 set -o errexit -o nounset
 
-script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 for directory in "basic" "full"; do
-  pushd "$script_dir/$directory"
+  pushd "$SCRIPT_DIRECTORY/$directory"
   rm -f Gemfile.lock gemset.nix
   BUNDLE_FORCE_RUBY_PLATFORM=true bundix --magic
   rm -rf .bundle vendor
diff --git a/pkgs/by-name/la/laravel/update.sh b/pkgs/by-name/la/laravel/update.sh
index e041bf63d80d..a71f0a4af276 100755
--- a/pkgs/by-name/la/laravel/update.sh
+++ b/pkgs/by-name/la/laravel/update.sh
@@ -5,7 +5,7 @@ set -eou pipefail
 
 PACKAGE_NAME="laravel"
 PACKAGE_VERSION=$(nix eval --raw -f. $PACKAGE_NAME.version)
-PACKAGE_DIR="$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
 # Get latest version from git
 GIT_VERSION="$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/laravel/installer/releases/latest" | jq '.tag_name' --raw-output)"
@@ -23,7 +23,7 @@ trap 'rm -rf -- "${TMPDIR}"' EXIT
 
 git clone --depth 1 --branch "${GIT_VERSION}" https://github.com/laravel/installer.git "${TMPDIR}/laravel"
 composer -d "${TMPDIR}/laravel" install
-cp "${TMPDIR}/laravel/composer.lock" "${PACKAGE_DIR}/composer.lock"
+cp "${TMPDIR}/laravel/composer.lock" "${SCRIPT_DIRECTORY}/composer.lock"
 
 # update package.nix version, hash and vendorHash
 nix-update $PACKAGE_NAME --version="${NEW_VERSION}"
diff --git a/pkgs/by-name/mo/mongosh/update.sh b/pkgs/by-name/mo/mongosh/update.sh
index 08ceb076093b..7ff07df35fde 100755
--- a/pkgs/by-name/mo/mongosh/update.sh
+++ b/pkgs/by-name/mo/mongosh/update.sh
@@ -4,7 +4,9 @@
 
 set -exuo pipefail
 
-cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 TMPDIR="$(mktemp -d)"
 trap 'rm -r -- "$TMPDIR"' EXIT
diff --git a/pkgs/by-name/ms/msgraph-cli/update.sh b/pkgs/by-name/ms/msgraph-cli/update.sh
index d1bc45f25dac..66fda977f203 100755
--- a/pkgs/by-name/ms/msgraph-cli/update.sh
+++ b/pkgs/by-name/ms/msgraph-cli/update.sh
@@ -2,7 +2,11 @@
 #!nix-shell -i bash -p curl gnused nixfmt-rfc-style common-updater-scripts
 set -eEuo pipefail
 [ -z "${DEBUG:-}" ] || set -x
-cd "${BASH_SOURCE[0]%/*}"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
+
 # run: nix-shell maintainers/scripts/update.nix --argstr package msgraph-cli
 
 package_file="./package.nix"
diff --git a/pkgs/by-name/mu/multipass/update.sh b/pkgs/by-name/mu/multipass/update.sh
index 3af55611db86..35ef45ab0ee1 100755
--- a/pkgs/by-name/mu/multipass/update.sh
+++ b/pkgs/by-name/mu/multipass/update.sh
@@ -4,7 +4,9 @@
 
 set -euo pipefail
 
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # Download the latest pubspec.lock (which is a YAML file), convert it to JSON and write it to
 # the package directory as pubspec.lock.json
diff --git a/pkgs/by-name/nb/nbxplorer/update.sh b/pkgs/by-name/nb/nbxplorer/update.sh
index 5db2723ef8e9..652b755e4427 100755
--- a/pkgs/by-name/nb/nbxplorer/update.sh
+++ b/pkgs/by-name/nb/nbxplorer/update.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
-getVersionFromTags=1 "$scriptDir"/util/update-common.sh nbxplorer "$scriptDir"/deps.nix
+getVersionFromTags=1 "$SCRIPT_DIRECTORY"/util/update-common.sh nbxplorer "$SCRIPT_DIRECTORY"/deps.nix
diff --git a/pkgs/by-name/nb/nbxplorer/util/update-common.sh b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
index e9b05253c403..e20f155ecbd8 100755
--- a/pkgs/by-name/nb/nbxplorer/util/update-common.sh
+++ b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
@@ -13,8 +13,9 @@ pkgName=$1
 : ${getVersionFromTags:=}
 : ${refetch:=}
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../../..)
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+nixpkgs=$(realpath "$SCRIPT_DIRECTORY"/../../../../..)
 
 evalNixpkgs() {
   nix eval --impure --raw --expr "(with import \"$nixpkgs\" {}; $1)"
diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index 60649faf05cb..bdea93d91129 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -3,7 +3,9 @@
 
 set -eu -o pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 get_download_info() {
     xh --json \
diff --git a/pkgs/by-name/ni/nix-output-monitor/update.sh b/pkgs/by-name/ni/nix-output-monitor/update.sh
index 71f4e2634fd7..4f6546f087e5 100755
--- a/pkgs/by-name/ni/nix-output-monitor/update.sh
+++ b/pkgs/by-name/ni/nix-output-monitor/update.sh
@@ -6,10 +6,11 @@
 
 set -eo pipefail
 
-# This is the directory of this update.sh script.
-script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
-derivation_file="${script_dir}/generated-package.nix"
+cd -- "${SCRIPT_DIRECTORY}"
+
+derivation_file="${SCRIPT_DIRECTORY}/generated-package.nix"
 
 # This is the latest released version of nix-output-monitor on GitHub.
 new_version=$(curl --silent "https://code.maralorn.de/api/v1/repos/maralorn/nix-output-monitor/releases" | jq '.[0].tag_name' --raw-output)
diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/update.sh b/pkgs/by-name/ni/nixfmt-rfc-style/update.sh
index 9213c7396452..4577f2be07ce 100755
--- a/pkgs/by-name/ni/nixfmt-rfc-style/update.sh
+++ b/pkgs/by-name/ni/nixfmt-rfc-style/update.sh
@@ -7,10 +7,12 @@
 set -eo pipefail
 
 # This is the directory of this update.sh script.
-script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
-derivation_file="${script_dir}/generated-package.nix"
-date_file="${script_dir}/date.txt"
+cd -- "${SCRIPT_DIRECTORY}"
+
+derivation_file="${SCRIPT_DIRECTORY}/generated-package.nix"
+date_file="${SCRIPT_DIRECTORY}/date.txt"
 
 # This is the latest version of nixfmt-rfc-style branch on GitHub.
 new_version=$(curl --silent https://api.github.com/repos/nixos/nixfmt/git/refs/heads/master | jq '.object.sha' --raw-output)
diff --git a/pkgs/by-name/no/node-gyp/update.sh b/pkgs/by-name/no/node-gyp/update.sh
index 6b61bacd49f7..a9894eb28f41 100755
--- a/pkgs/by-name/no/node-gyp/update.sh
+++ b/pkgs/by-name/no/node-gyp/update.sh
@@ -2,7 +2,10 @@
 #! nix-shell -i bash -p gnused jq nix-prefetch-github nodejs prefetch-npm-deps wget
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 version=$(npm view node-gyp version)
 
diff --git a/pkgs/by-name/no/node-red/update.sh b/pkgs/by-name/no/node-red/update.sh
index b5fc888b20dd..4bbfd1b87721 100755
--- a/pkgs/by-name/no/node-red/update.sh
+++ b/pkgs/by-name/no/node-red/update.sh
@@ -3,7 +3,9 @@
 
 set -eu -o pipefail
 
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 tag=$(curl -sfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/node-red/node-red/releases/latest | jq -r .tag_name)
 
diff --git a/pkgs/by-name/oa/oama/update.sh b/pkgs/by-name/oa/oama/update.sh
index 45af4b99fe59..60ee84f1f625 100755
--- a/pkgs/by-name/oa/oama/update.sh
+++ b/pkgs/by-name/oa/oama/update.sh
@@ -3,9 +3,9 @@
 
 set -euo pipefail
 
-# This is the directory of this update.sh script.
-script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
-derivation_file="${script_dir}/generated-package.nix"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+derivation_file="${SCRIPT_DIRECTORY}/generated-package.nix"
 latest_version="$(curl --silent https://api.github.com/repos/pdobsan/oama/releases/latest | jq --raw-output '.tag_name')"
 
 echo "Updating oama to version ${latest_version}."
diff --git a/pkgs/by-name/od/odoo/update.sh b/pkgs/by-name/od/odoo/update.sh
index 2265f9048c0e..385d848ce908 100755
--- a/pkgs/by-name/od/odoo/update.sh
+++ b/pkgs/by-name/od/odoo/update.sh
@@ -4,8 +4,9 @@
 
 set -euo pipefail
 
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-PKG=$(basename "$SCRIPT_DIR")
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PKG=$(basename "$SCRIPT_DIRECTORY")
 
 LATEST="18" # increment manually
 VERSION="${PKG/#odoo}"
@@ -25,7 +26,7 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
     exit 0
 fi
 
-cd "$SCRIPT_DIR"
+cd "$SCRIPT_DIRECTORY"
 
 sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
 sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
diff --git a/pkgs/by-name/od/odoo16/update.sh b/pkgs/by-name/od/odoo16/update.sh
index 2265f9048c0e..385d848ce908 100755
--- a/pkgs/by-name/od/odoo16/update.sh
+++ b/pkgs/by-name/od/odoo16/update.sh
@@ -4,8 +4,9 @@
 
 set -euo pipefail
 
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-PKG=$(basename "$SCRIPT_DIR")
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PKG=$(basename "$SCRIPT_DIRECTORY")
 
 LATEST="18" # increment manually
 VERSION="${PKG/#odoo}"
@@ -25,7 +26,7 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
     exit 0
 fi
 
-cd "$SCRIPT_DIR"
+cd "$SCRIPT_DIRECTORY"
 
 sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
 sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
diff --git a/pkgs/by-name/od/odoo17/update.sh b/pkgs/by-name/od/odoo17/update.sh
index 2265f9048c0e..385d848ce908 100755
--- a/pkgs/by-name/od/odoo17/update.sh
+++ b/pkgs/by-name/od/odoo17/update.sh
@@ -4,8 +4,9 @@
 
 set -euo pipefail
 
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-PKG=$(basename "$SCRIPT_DIR")
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PKG=$(basename "$SCRIPT_DIRECTORY")
 
 LATEST="18" # increment manually
 VERSION="${PKG/#odoo}"
@@ -25,7 +26,7 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
     exit 0
 fi
 
-cd "$SCRIPT_DIR"
+cd "$SCRIPT_DIRECTORY"
 
 sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
 sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
diff --git a/pkgs/by-name/om/omnisharp-roslyn/update.sh b/pkgs/by-name/om/omnisharp-roslyn/update.sh
index 6acb7d7e1a0a..7b2fe2068c2c 100755
--- a/pkgs/by-name/om/omnisharp-roslyn/update.sh
+++ b/pkgs/by-name/om/omnisharp-roslyn/update.sh
@@ -4,7 +4,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 new_version="$(curl -s "https://api.github.com/repos/OmniSharp/omnisharp-roslyn/releases/latest" | jq -r '.name')"
 old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
diff --git a/pkgs/by-name/op/opengist/update.sh b/pkgs/by-name/op/opengist/update.sh
index 219894eb27ef..b0a3981516c0 100755
--- a/pkgs/by-name/op/opengist/update.sh
+++ b/pkgs/by-name/op/opengist/update.sh
@@ -7,7 +7,10 @@ set -eou pipefail
 set -x
 
 NIXPKGS_DIR="$(git rev-parse --show-toplevel)"
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # Get latest release
 OPENGIST_RELEASE=$(
@@ -32,7 +35,7 @@ pushd "$NIXPKGS_DIR" >/dev/null || exit 1
 update-source-version opengist "${latestVersion}"
 popd >/dev/null
 
-pushd "$SCRIPT_DIR" >/dev/null || exit 1
+pushd "$SCRIPT_DIRECTORY" >/dev/null || exit 1
 
 ## npm hash
 rm -f package{,-lock}.json
@@ -47,7 +50,7 @@ popd >/dev/null
 # nix-update with goModules broken for this package
 
 setKV() {
-    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "${SCRIPT_DIR}/package.nix"
+    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "${SCRIPT_DIRECTORY}/package.nix"
 }
 
 setKV vendorHash "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" # The same as lib.fakeHash
diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh
index 0b06950762b5..83824058a3f7 100755
--- a/pkgs/by-name/os/osu-lazer-bin/update.sh
+++ b/pkgs/by-name/os/osu-lazer-bin/update.sh
@@ -1,7 +1,10 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i bash -p unzip curl jq common-updater-scripts
 set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 bin_file="$(realpath ./package.nix)"
 
diff --git a/pkgs/by-name/pa/parca/update.sh b/pkgs/by-name/pa/parca/update.sh
index a20292a935e0..fbfa7d41260b 100755
--- a/pkgs/by-name/pa/parca/update.sh
+++ b/pkgs/by-name/pa/parca/update.sh
@@ -3,7 +3,10 @@
 # shellcheck shell=bash
 set -euo pipefail
 nixpkgs="$(pwd)"
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # Update the hash of the parca source code in the Nix expression.
 update_parca_source() {
diff --git a/pkgs/by-name/po/pomerium/updater.sh b/pkgs/by-name/po/pomerium/updater.sh
index 0df47268ca96..6951a4ab03fe 100755
--- a/pkgs/by-name/po/pomerium/updater.sh
+++ b/pkgs/by-name/po/pomerium/updater.sh
@@ -2,7 +2,10 @@
 #! nix-shell -i bash -p gnugrep coreutils curl wget jq nix-update prefetch-yarn-deps
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 owner="pomerium"
 repo="pomerium"
diff --git a/pkgs/by-name/pr/protoc-gen-es/update.sh b/pkgs/by-name/pr/protoc-gen-es/update.sh
index 7507fbd1fe33..ad00f1cd4275 100755
--- a/pkgs/by-name/pr/protoc-gen-es/update.sh
+++ b/pkgs/by-name/pr/protoc-gen-es/update.sh
@@ -23,7 +23,10 @@ npm-lockfile-fix package-lock.json
 npm_hash=$(prefetch-npm-deps package-lock.json)
 popd
 
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
+
 sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' package.nix
 popd
 
diff --git a/pkgs/by-name/qq/qq/update.sh b/pkgs/by-name/qq/qq/update.sh
index 0784b89dc622..e9b36d7675fe 100755
--- a/pkgs/by-name/qq/qq/update.sh
+++ b/pkgs/by-name/qq/qq/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 payload=$(curl https://im.qq.com/rainbow/linuxQQDownload | grep -oP "var params= \K\{.*\}(?=;)")
 amd64_url=$(jq -r .x64DownloadUrl.deb <<< "$payload")
diff --git a/pkgs/by-name/ro/roslyn-ls/update.sh b/pkgs/by-name/ro/roslyn-ls/update.sh
index e0d8d1194b4f..235674d723d4 100755
--- a/pkgs/by-name/ro/roslyn-ls/update.sh
+++ b/pkgs/by-name/ro/roslyn-ls/update.sh
@@ -4,7 +4,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 old_vs_version="$(sed -nE 's/\s*vsVersion = "(.*)".*/\1/p' ./package.nix)"
 new_vs_version="$(curl -s "https://api.github.com/repos/dotnet/vscode-csharp/tags?per_page=1" | jq -r '.[0].name' | sed 's/v//')"
diff --git a/pkgs/by-name/ry/ryubing/updater.sh b/pkgs/by-name/ry/ryubing/updater.sh
index 49de0f8f21eb..00c355ff7f89 100755
--- a/pkgs/by-name/ry/ryubing/updater.sh
+++ b/pkgs/by-name/ry/ryubing/updater.sh
@@ -2,7 +2,10 @@
 #! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nix-prefetch-git jq
 # shellcheck shell=bash
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # provide a github token so you don't get rate limited
 # if you use gh cli you can use:
diff --git a/pkgs/by-name/rz/rzls/update.sh b/pkgs/by-name/rz/rzls/update.sh
index a5382dc53dd6..849aed51adb3 100755
--- a/pkgs/by-name/rz/rzls/update.sh
+++ b/pkgs/by-name/rz/rzls/update.sh
@@ -3,7 +3,9 @@
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 old_rzls_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
 apiUrl="https://feeds.dev.azure.com/azure-public/vside/_apis/packaging/Feeds/msft_consumption/packages/577084ea-e5be-4fad-951b-00d0b05fb170?api-version=7.2-preview.1"
diff --git a/pkgs/by-name/sh/shopify-cli/update.sh b/pkgs/by-name/sh/shopify-cli/update.sh
index a63a81b59057..f7bafd0e4a50 100755
--- a/pkgs/by-name/sh/shopify-cli/update.sh
+++ b/pkgs/by-name/sh/shopify-cli/update.sh
@@ -7,8 +7,9 @@ set -eu -o pipefail
 tmp=$(mktemp -d)
 trap "rm -rf $tmp" EXIT
 
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
-pushd "$package_dir"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+pushd "$SCRIPT_DIRECTORY"
 
 curl -sfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/Shopify/cli/releases/latest > $tmp/latest.json
 version=$(cat $tmp/latest.json | jq -r '.tag_name')
diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index cca3e29ae12c..3be7530ce5e7 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -3,7 +3,9 @@
 
 set -ex
 
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 latestTag=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
   "https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest" \
@@ -19,15 +21,15 @@ latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch
 echo "Updating signal-desktop for x86_64-linux"
 update-source-version signal-desktop-bin "$latestVersion" \
   --system=x86_64-linux \
-  --file="$SCRIPT_DIR/signal-desktop.nix"
+  --file="$SCRIPT_DIRECTORY/signal-desktop.nix"
 
 echo "Updating signal-desktop for aarch64-linux"
 update-source-version signal-desktop-bin "$latestVersionAarch64" "" \
   "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
   --system=aarch64-linux \
-  --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
+  --file="$SCRIPT_DIRECTORY/signal-desktop-aarch64.nix"
 
 echo "Updating signal-desktop for darwin"
 update-source-version signal-desktop-bin "$latestVersion" \
   --system=aarch64-darwin \
-  --file="$SCRIPT_DIR/signal-desktop-darwin.nix"
+  --file="$SCRIPT_DIRECTORY/signal-desktop-darwin.nix"
diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
index d4dca6e74ef8..414af9be2db7 100755
--- a/pkgs/by-name/si/signal-desktop/update.sh
+++ b/pkgs/by-name/si/signal-desktop/update.sh
@@ -3,7 +3,7 @@
 
 set -ex
 
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 curl_github() {
   curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
@@ -27,13 +27,13 @@ ringrtcVersion=`jq -r '.dependencies."@signalapp/ringrtc"' <<< $packageJson`
 ringrtcVersionProperties="`curl_github "https://raw.githubusercontent.com/signalapp/ringrtc/refs/tags/v$ringrtcVersion/config/version.properties"`"
 webrtcVersion="`grep --only-matching "^webrtc.version=.*$" <<< $ringrtcVersionProperties | sed "s/webrtc.version=//g"`"
 
-sed -E -i "s/(nodejs_)../\1$nodeVersion/" $SCRIPT_DIR/package.nix
-sed -E -i "s/(electron_)../\1$electronVersion/" $SCRIPT_DIR/package.nix
-sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIR/package.nix
+sed -E -i "s/(nodejs_)../\1$nodeVersion/" $SCRIPT_DIRECTORY/package.nix
+sed -E -i "s/(electron_)../\1$electronVersion/" $SCRIPT_DIRECTORY/package.nix
+sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIRECTORY/package.nix
 
-sed -E -i "s/(withAppleEmojis \? )false/\1true/" $SCRIPT_DIR/package.nix
+sed -E -i "s/(withAppleEmojis \? )false/\1true/" $SCRIPT_DIRECTORY/package.nix
 nix-update signal-desktop --subpackage sticker-creator --version="$latestVersion"
-sed -E -i "s/(withAppleEmojis \? )true/\1false/" $SCRIPT_DIR/package.nix
+sed -E -i "s/(withAppleEmojis \? )true/\1false/" $SCRIPT_DIRECTORY/package.nix
 update-source-version signal-desktop \
   --ignore-same-version \
   --source-key=pnpmDeps
@@ -61,4 +61,4 @@ update-source-version signal-desktop.ringrtc \
   --ignore-same-version \
   --source-key=cargoDeps.vendorStaging
 
-gclient2nix generate "https://github.com/signalapp/webrtc@$webrtcVersion" > $SCRIPT_DIR/webrtc-sources.json
+gclient2nix generate "https://github.com/signalapp/webrtc@$webrtcVersion" > $SCRIPT_DIRECTORY/webrtc-sources.json
diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index 7e187a3e0ec1..fbff6dd76da2 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -2,7 +2,10 @@
 #! nix-shell -i bash -p gnugrep gnused coreutils curl wget jq nix-update prefetch-npm-deps nodejs
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 version=$(curl -s "https://api.github.com/repos/LizardByte/sunshine/tags" | jq -r .[0].name | grep -oP "^v\K.*")
 url="https://raw.githubusercontent.com/LizardByte/sunshine/v$version/"
diff --git a/pkgs/by-name/sv/svelte-language-server/update.sh b/pkgs/by-name/sv/svelte-language-server/update.sh
index 40d1ef0175dc..b5ae455085e4 100755
--- a/pkgs/by-name/sv/svelte-language-server/update.sh
+++ b/pkgs/by-name/sv/svelte-language-server/update.sh
@@ -2,7 +2,9 @@
 #! nix-shell -i bash -p gnused nix nodejs prefetch-npm-deps wget
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 version=$(npm view svelte-language-server version)
 tarball="svelte-language-server-$version.tgz"
diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
index b5b3191e21ff..daaf0b8f3bff 100755
--- a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
@@ -6,8 +6,8 @@ set -euo pipefail
 LATEST_VERSION=$(curl -L -s https://download.sysdig.com/scanning/sysdig-cli-scanner/latest_version.txt)
 SUPPORTED_OPERATING_SYSTEMS=("linux" "darwin")
 SUPPORTED_ARCHITECTURES=("x86_64" "aarch64")
-SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
-VERSIONS_FILE="${SCRIPT_DIR}/sysdig-cli-scanner.versions.nix"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+VERSIONS_FILE="${SCRIPT_DIRECTORY}/sysdig-cli-scanner.versions.nix"
 
 main() {
   echo "{" > "$VERSIONS_FILE"
diff --git a/pkgs/by-name/ta/tabnine/update.sh b/pkgs/by-name/ta/tabnine/update.sh
index 5269a027198b..af71fbb63289 100755
--- a/pkgs/by-name/ta/tabnine/update.sh
+++ b/pkgs/by-name/ta/tabnine/update.sh
@@ -4,7 +4,7 @@
 
 set -euo pipefail
 
-SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 function prefetch-sri() {
     nix-prefetch-url "$1" 2>/dev/null |
@@ -17,7 +17,7 @@ declare -A platforms=(
     [aarch64-apple-darwin]="aarch64-darwin"
 )
 
-old_version="$(jq -r '.version' "$SCRIPT_DIR/sources.json")"
+old_version="$(jq -r '.version' "$SCRIPT_DIRECTORY/sources.json")"
 new_version="$(curl -sS https://update.tabnine.com/bundles/version)"
 
 echo "Updating $old_version -> $new_version"
@@ -39,12 +39,12 @@ for platform in "${!platforms[@]}"; do
     cat <<<"$(jq --arg nix_platform "$nix_platform" --arg platform "$platform" --arg hash "$hash" '.platforms += {($nix_platform): {name: $platform, hash: $hash}}' "$sources_tmp")" >"$sources_tmp"
 done
 
-cp "$sources_tmp" "$SCRIPT_DIR/sources.json"
+cp "$sources_tmp" "$SCRIPT_DIRECTORY/sources.json"
 
-if [[ `git status --porcelain "$SCRIPT_DIR/sources.json"` ]]; then
-    git add "$SCRIPT_DIR/sources.json"
+if [[ `git status --porcelain "$SCRIPT_DIRECTORY/sources.json"` ]]; then
+    git add "$SCRIPT_DIRECTORY/sources.json"
     git commit -m "tabnine: $old_version -> $new_version"
 else
-    echo "No changes made to $SCRIPT_DIR/sources.json, skipping commit"
+    echo "No changes made to $SCRIPT_DIRECTORY/sources.json, skipping commit"
 fi
 
diff --git a/pkgs/by-name/tr/trilium-next-desktop/update.sh b/pkgs/by-name/tr/trilium-next-desktop/update.sh
index e2820a90dc7e..7a22dec97ccb 100755
--- a/pkgs/by-name/tr/trilium-next-desktop/update.sh
+++ b/pkgs/by-name/tr/trilium-next-desktop/update.sh
@@ -2,7 +2,9 @@
 #!nix-shell -i bash -p coreutils curl jq
 set -euo pipefail
 
-cd $(dirname "${BASH_SOURCE[0]}")
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd ${SCRIPT_DIRECTORY}
 
 setKV () {
     sed -i "s|$2 = \".*\"|$2 = \"${3:-}\"|" $1
diff --git a/pkgs/by-name/ty/typesense/update.sh b/pkgs/by-name/ty/typesense/update.sh
index 3dec74232f46..07265de10ab5 100755
--- a/pkgs/by-name/ty/typesense/update.sh
+++ b/pkgs/by-name/ty/typesense/update.sh
@@ -2,7 +2,10 @@
 #!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils
 # shellcheck shell=bash
 set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
 version=$(curl -s "https://api.github.com/repos/typesense/typesense/releases/latest" | jq -r ".tag_name")
diff --git a/pkgs/by-name/un/unsure/update.sh b/pkgs/by-name/un/unsure/update.sh
index e0620d22e354..d0c6eb334c9f 100755
--- a/pkgs/by-name/un/unsure/update.sh
+++ b/pkgs/by-name/un/unsure/update.sh
@@ -5,7 +5,9 @@ set -o errexit -o nounset -o pipefail
 
 # TODO: Expand to get new version automatically once implemented upstream
 
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 # Create new pubspec.lock.json
 cleanup() {
@@ -21,4 +23,4 @@ if ! [[ -f pubspec.lock ]]; then
     dart pub --directory="${tmpdir}" update
 fi
 
-yq . "${tmpdir}/pubspec.lock" >"${package_dir}/pubspec.lock.json"
+yq . "${tmpdir}/pubspec.lock" >"${SCRIPT_DIRECTORY}/pubspec.lock.json"
diff --git a/pkgs/by-name/vi/viddy/update.sh b/pkgs/by-name/vi/viddy/update.sh
index cae2ff9ac2a6..821fbd699dc9 100755
--- a/pkgs/by-name/vi/viddy/update.sh
+++ b/pkgs/by-name/vi/viddy/update.sh
@@ -7,7 +7,7 @@
 set -eou pipefail
 
 NIXPKGS_DIR="$PWD"
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 # Get latest release
 VIDDY_RELEASE=$(
@@ -35,6 +35,6 @@ echo "Updating viddy $oldVersion -> $latestVersion"
 nix-update viddy --version "$latestVersion"
 
 # Build date
-sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' "$SCRIPT_DIR/package.nix"
+sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' "$SCRIPT_DIRECTORY/package.nix"
 
 
diff --git a/pkgs/by-name/vu/vue-language-server/update.sh b/pkgs/by-name/vu/vue-language-server/update.sh
index 36321e8a3063..0a26cb275da1 100755
--- a/pkgs/by-name/vu/vue-language-server/update.sh
+++ b/pkgs/by-name/vu/vue-language-server/update.sh
@@ -2,7 +2,10 @@
 #! nix-shell -i bash -p gnused nix nodejs prefetch-npm-deps wget
 
 set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+pushd "${SCRIPT_DIRECTORY}"
 
 version=$(npm view @vue/language-server version)
 tarball="language-server-$version.tgz"
diff --git a/pkgs/by-name/wi/windmill/update-librusty.sh b/pkgs/by-name/wi/windmill/update-librusty.sh
index 7ee601b4c573..b57cfd15ad2c 100755
--- a/pkgs/by-name/wi/windmill/update-librusty.sh
+++ b/pkgs/by-name/wi/windmill/update-librusty.sh
@@ -6,9 +6,10 @@ set -eu -o pipefail
 
 # ASSUMES; The Cargo.lock file inside this directory holds the correct librusty version
 
-PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
-OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
-NEW_VERSION="$(grep --after-context 5 'name = "v8"' "$PACKAGE_DIR/Cargo.lock" | grep 'version =' | sed -E 's/version = "//;s/"//')"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+OUTPUT_FILE="$SCRIPT_DIRECTORY/librusty_v8.nix"
+NEW_VERSION="$(grep --after-context 5 'name = "v8"' "$SCRIPT_DIRECTORY/Cargo.lock" | grep 'version =' | sed -E 's/version = "//;s/"//')"
 
 CURRENT_VERSION=""
 if [ -f "$OUTPUT_FILE" ]; then
diff --git a/pkgs/by-name/ya/yarn-lock-converter/update.sh b/pkgs/by-name/ya/yarn-lock-converter/update.sh
index 72d46b470f28..7748aac8c03d 100755
--- a/pkgs/by-name/ya/yarn-lock-converter/update.sh
+++ b/pkgs/by-name/ya/yarn-lock-converter/update.sh
@@ -4,7 +4,9 @@
 
 set -exuo pipefail
 
-cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 TMPDIR="$(mktemp -d)"
 trap 'rm -r -- "$TMPDIR"' EXIT
diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
index 6b32e2d8c347..31fba2989417 100755
--- a/pkgs/by-name/ya/yazi-unwrapped/update.sh
+++ b/pkgs/by-name/ya/yazi-unwrapped/update.sh
@@ -4,7 +4,8 @@
 set -eux
 
 NIXPKGS_DIR="$PWD"
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
 # Get latest release
 YAZI_RELEASE=$(
@@ -30,7 +31,7 @@ echo "Updating code sources"
 
 update-source-version yazi-unwrapped "${latestVersion}" --source-key=passthru.srcs.code_src
 
-pushd "$SCRIPT_DIR"
+pushd "$SCRIPT_DIRECTORY"
 echo "Updating build date"
 
 sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' package.nix
diff --git a/pkgs/by-name/zo/zoom-us/update.sh b/pkgs/by-name/zo/zoom-us/update.sh
index b7d7be55f1b8..db822d0711c7 100755
--- a/pkgs/by-name/zo/zoom-us/update.sh
+++ b/pkgs/by-name/zo/zoom-us/update.sh
@@ -3,8 +3,9 @@
 
 set -eu -o pipefail
 
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../..)
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
+
+nixpkgs=$(realpath "$SCRIPT_DIRECTORY"/../../../..)
 
 echo >&2 "=== Obtaining version data from https://zoom.us/rest/download ..."
 linux_data=$(curl -Ls 'https://zoom.us/rest/download?os=linux' | jq .result.downloadVO)
