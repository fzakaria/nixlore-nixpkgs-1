From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pkgs (treewide): use more robust directory detection in Bash scripts
Date: Sun, 04 May 2025 23:07:18 +0000
Message-ID: <404239.patch.20f6a7fffd2d@nixpkgs.nixlore.dev>
In-Reply-To: <404239@nixpkgs.nixlore.dev>
References: <404239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404239/commits/20f6a7fffd2d05f842a34ba1cc19c358de4bf97c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/timoni/update.sh | 4 +++-
 pkgs/by-name/au/autocorrect/update.sh                 | 4 +++-
 pkgs/by-name/db/dbeaver-bin/update.sh                 | 5 ++++-
 pkgs/by-name/om/ombi/update.sh                        | 8 ++++----
 pkgs/misc/lilypond/update.sh                          | 6 ++++--
 pkgs/misc/translatelocally-models/update.sh           | 4 +++-
 6 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
index 4e997beeece5..9b22bd287d1e 100755
--- a/pkgs/applications/networking/cluster/timoni/update.sh
+++ b/pkgs/applications/networking/cluster/timoni/update.sh
@@ -2,7 +2,9 @@
 #!nix-shell -i bash -p curl gnused nix jq
 set -euo pipefail
 
-PKG_DIR=$(dirname "${BASH_SOURCE[@]}")
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+PKG_DIR=$SCRIPT_DIRECTORY
 FILE="$PKG_DIR/default.nix"
 NIXPKGS_ROOT=$(cd $PKG_DIR && git rev-parse --show-toplevel)
 ATTR="timoni"
diff --git a/pkgs/by-name/au/autocorrect/update.sh b/pkgs/by-name/au/autocorrect/update.sh
index 64af26872631..403f51d45822 100755
--- a/pkgs/by-name/au/autocorrect/update.sh
+++ b/pkgs/by-name/au/autocorrect/update.sh
@@ -4,6 +4,8 @@
 
 set -euo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 version=$(curl -s https://api.github.com/repos/huacnlee/autocorrect/releases/latest | jq -r .tag_name)
 update-source-version autocorrect "${version#v}"
 
@@ -12,4 +14,4 @@ trap 'rm -rf -- "${tmp}"' EXIT
 
 git clone --depth 1 --branch "${version}" https://github.com/huacnlee/autocorrect.git "${tmp}/autocorrect"
 cargo generate-lockfile --manifest-path "${tmp}/autocorrect/Cargo.toml"
-cp "${tmp}/autocorrect/Cargo.lock" "$(dirname "$0")/Cargo.lock"
+cp "${tmp}/autocorrect/Cargo.lock" "${SCRIPT_DIRECTORY}/Cargo.lock"
diff --git a/pkgs/by-name/db/dbeaver-bin/update.sh b/pkgs/by-name/db/dbeaver-bin/update.sh
index cda09005e38e..95115460d177 100755
--- a/pkgs/by-name/db/dbeaver-bin/update.sh
+++ b/pkgs/by-name/db/dbeaver-bin/update.sh
@@ -1,6 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
-BASEDIR="$(dirname "$0")/../../../.."
+
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
+BASEDIR="${SCRIPT_DIRECTORY}/../../../.."
 
 latestVersion=$(curl "https://api.github.com/repos/dbeaver/dbeaver/tags" | jq -r '.[0].name')
 currentVersion=$(nix-instantiate --eval -E "with import ${BASEDIR} {}; lib.getVersion dbeaver-bin" | tr -d '"')
diff --git a/pkgs/by-name/om/ombi/update.sh b/pkgs/by-name/om/ombi/update.sh
index 9b49180b6f11..6034050cf860 100755
--- a/pkgs/by-name/om/ombi/update.sh
+++ b/pkgs/by-name/om/ombi/update.sh
@@ -3,7 +3,7 @@
 
 set -e
 
-dirname="$(dirname "$0")"
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 
 updateHash()
 {
@@ -17,15 +17,15 @@ updateHash()
     hash=$(nix-prefetch-url --type sha256 $url)
     sriHash="$(nix hash to-sri --type sha256 $hash)"
 
-    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
+    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "${SCRIPT_DIRECTORY}/default.nix"
 }
 
 updateVersion()
 {
-    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
+    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "${SCRIPT_DIRECTORY}/default.nix"
 }
 
-currentVersion=$(cd $dirname && nix eval --raw -f ../../.. ombi.version)
+currentVersion=$(cd ${SCRIPT_DIRECTORY} && nix eval --raw -f ../../.. ombi.version)
 
 latestTag=$(curl https://api.github.com/repos/Ombi-App/Ombi/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr $latestTag : 'v\(.*\)')"
diff --git a/pkgs/misc/lilypond/update.sh b/pkgs/misc/lilypond/update.sh
index a2dc8e48242d..41fbbe6a92cc 100755
--- a/pkgs/misc/lilypond/update.sh
+++ b/pkgs/misc/lilypond/update.sh
@@ -3,13 +3,15 @@
 
 set -euo pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 if [ $# -gt 0 ] && [ "$1" = "unstable" ]; then
     ATTR="lilypond-unstable"
-    FILE="$(dirname "${BASH_SOURCE[@]}")/unstable.nix"
+    FILE="${SCRIPT_DIRECTORY})/unstable.nix"
     QUERY="VERSION_DEVEL="
 else
     ATTR="lilypond"
-    FILE="$(dirname "${BASH_SOURCE[@]}")/default.nix"
+    FILE="${SCRIPT_DIRECTORY}/default.nix"
     QUERY="VERSION_STABLE="
 fi
 
diff --git a/pkgs/misc/translatelocally-models/update.sh b/pkgs/misc/translatelocally-models/update.sh
index 4c75508211b6..dfb6b8d15fc5 100755
--- a/pkgs/misc/translatelocally-models/update.sh
+++ b/pkgs/misc/translatelocally-models/update.sh
@@ -3,6 +3,8 @@
 
 set -eu -o pipefail
 
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+
 curl https://translatelocally.com/models.json \
   | jq '.models | map(with_entries(select([.key] | inside([
       "name",
@@ -11,4 +13,4 @@ curl https://translatelocally.com/models.json \
       "url",
       "checksum"
     ]))))' \
-  > "$(dirname "$0")/models.json"
+  > "${SCRIPT_DIRECTORY}/models.json"
