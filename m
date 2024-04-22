From: "matus.benko" <matus.benko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mockoon: add update.sh
Date: Mon, 22 Apr 2024 19:39:19 +0000
Message-ID: <306091.patch.6d3f5f0165f6@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091/commits/6d3f5f0165f6d3bb2d4e336f2b39035259f87471
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mockoon/default.nix |  2 +-
 pkgs/tools/networking/mockoon/update.sh   | 24 +++++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/tools/networking/mockoon/update.sh

diff --git a/pkgs/tools/networking/mockoon/default.nix b/pkgs/tools/networking/mockoon/default.nix
index fa7183061698..dcf6291abc6b 100644
--- a/pkgs/tools/networking/mockoon/default.nix
+++ b/pkgs/tools/networking/mockoon/default.nix
@@ -31,7 +31,7 @@ appimageTools.wrapType2 {
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = ./update.sh;
 
   meta = with lib; {
     description = "The easiest and quickest way to run mock APIs locally";
diff --git a/pkgs/tools/networking/mockoon/update.sh b/pkgs/tools/networking/mockoon/update.sh
new file mode 100755
index 000000000000..19ef17369593
--- /dev/null
+++ b/pkgs/tools/networking/mockoon/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/mockoon/mockoon/releases/latest | jq -e -r .tag_name)
+# remove 'v' prefix
+version="${version#v}"
+
+pname=$(nix-instantiate --eval -A mockoon.pname)
+# remove surrounding double quoutes
+pname="${pname//\"}"
+# extract version from pname
+old_version=$(awk -F'-' '{print $NF}' <<< "${pname}")
+
+if [[ $version == "$old_version" ]]; then
+    echo "New version same as old version, nothing to do." >&2
+    exit 0
+fi
+
+script_dir=$(dirname "$0")
+sed -i "s/version = \"${old_version}\";/version = \"${version}\";/" "${script_dir}/default.nix"
