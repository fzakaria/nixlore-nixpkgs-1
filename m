From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] duckdb: format `update.sh`
Date: Thu, 06 Feb 2025 16:50:30 +0000
Message-ID: <379866.patch.63f8b4269b69@nixpkgs.nixlore.dev>
In-Reply-To: <379866@nixpkgs.nixlore.dev>
References: <379866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379866/commits/63f8b4269b6958d5b7871f2d951a469d3a452317
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/update.sh | 27 ++++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/update.sh b/pkgs/development/libraries/duckdb/update.sh
index f3acd176ee86..925d7f6be1a8 100755
--- a/pkgs/development/libraries/duckdb/update.sh
+++ b/pkgs/development/libraries/duckdb/update.sh
@@ -5,37 +5,46 @@
 set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-nixpkgs=$(while [[ ! -e .git ]]; do [[ ${PWD} != / ]] || exit 1; cd ..; done; echo "${PWD}")
+nixpkgs=$(
+  while [[ ! -e .git ]]; do
+    [[ ${PWD} != / ]] || exit 1
+    cd ..
+  done
+  echo "${PWD}"
+)
 
 repo=duckdb
 owner=duckdb
 
 msg() {
-    echo "$*" >&2
+  echo "$*" >&2
 }
 
 json_get() {
-    jq -r "$1" < 'versions.json'
+  jq -r "$1" < 'versions.json'
 }
 
 json_set() {
-    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
+  jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
 }
 
 get_latest() {
-    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
-        "https://api.github.com/repos/${owner}/${repo}/releases/latest" | jq -r .tag_name
+  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
+    "https://api.github.com/repos/${owner}/${repo}/releases/latest" | jq -r .tag_name
 }
 
 get_sha() {
-    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
-        "https://api.github.com/repos/${owner}/${repo}/git/ref/tags/$1" | jq -r .object.sha
+  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s \
+    "https://api.github.com/repos/${owner}/${repo}/git/ref/tags/$1" | jq -r .object.sha
 }
 
 tag=$(get_latest)
 version=${tag/v/}
 
-[[ ${version} = $(json_get .version) ]] && { msg "${version} is up to date"; exit 0; }
+[[ ${version} == $(json_get .version) ]] && {
+  msg "${version} is up to date"
+  exit 0
+}
 
 sha=$(get_sha "${tag}")
 sri=$(nix-prefetch -I nixpkgs="${nixpkgs}" -E "duckdb.overrideAttrs { version = \"${version}\"; }")
