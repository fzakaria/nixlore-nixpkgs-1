From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] craftos-pc: create update script
Date: Sun, 13 Oct 2024 22:19:10 +0000
Message-ID: <348367.patch.ed292dd5a59b@nixpkgs.nixlore.dev>
In-Reply-To: <348367@nixpkgs.nixlore.dev>
References: <348367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348367/commits/ed292dd5a59bcb781c2d9427e0601d743230ed2b
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craftos-pc/package.nix |  9 ++++---
 pkgs/by-name/cr/craftos-pc/update.sh   | 35 ++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/cr/craftos-pc/update.sh

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index 764623f671fb..591d9a0742a6 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -112,9 +112,12 @@ stdenv.mkDerivation rec {
     ''}
   '';
 
-  passthru.tests = {
-    eval-hello-world = callPackage ./test-eval-hello-world { };
-    eval-periphemu = callPackage ./test-eval-periphemu { };
+  passthru = {
+    updateScript = ./update.sh;
+    tests = {
+      eval-hello-world = callPackage ./test-eval-hello-world { };
+      eval-periphemu = callPackage ./test-eval-periphemu { };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/cr/craftos-pc/update.sh b/pkgs/by-name/cr/craftos-pc/update.sh
new file mode 100755
index 000000000000..e32d919918b9
--- /dev/null
+++ b/pkgs/by-name/cr/craftos-pc/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch-github
+set -euo pipefail
+
+package_file="$(dirname "$0")/default.nix"
+
+latest_tag=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/MCJack123/craftos2/releases/latest | jq -e -r ".tag_name")
+
+version="${latest_tag:1}"
+
+function get_old_hash() {
+    local reponame="$1"
+    # HACK: We assume that the hash we want is within four lines of the first occurrence of reponame
+    grep "$reponame = fetchFromGitHub {\$" -A 4 "$package_file" | sed -n 's/.*hash = "\(.*\)".*/\1/p'
+}
+
+function get_new_hash() {
+    local reponame="$1"
+    # We assume that all repositories of interest are owned by MCJack123
+    nix-prefetch-github --json --rev "v$version" MCJack123 "$reponame" | jq -r ".hash"
+}
+
+old_src_hash="$(get_old_hash src)"
+old_lua_hash="$(get_old_hash craftos2-lua)"
+old_rom_hash="$(get_old_hash craftos2-rom)"
+
+new_src_hash="$(get_new_hash craftos2)"
+new_lua_hash="$(get_new_hash craftos2-lua)"
+new_rom_hash="$(get_new_hash craftos2-rom)"
+
+sed -i 's/version = ".*";/version = "'"$version"'";/g' "$package_file"
+sed -i "s|$old_src_hash|$new_src_hash|g" "$package_file"
+sed -i "s|$old_lua_hash|$new_lua_hash|g" "$package_file"
+sed -i "s|$old_rom_hash|$new_rom_hash|g" "$package_file"
