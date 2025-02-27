From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ray: add prefetch.sh script
Date: Thu, 27 Feb 2025 22:36:53 +0000
Message-ID: <385655.patch.440a99b8bfc6@nixpkgs.nixlore.dev>
In-Reply-To: <385655@nixpkgs.nixlore.dev>
References: <385655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385655/commits/440a99b8bfc6d9e6b0dd6cca83049e88fd85fcd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ray/prefetch.sh            | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100755 pkgs/development/python-modules/ray/prefetch.sh

diff --git a/pkgs/development/python-modules/ray/prefetch.sh b/pkgs/development/python-modules/ray/prefetch.sh
new file mode 100755
index 000000000000..81276a01783f
--- /dev/null
+++ b/pkgs/development/python-modules/ray/prefetch.sh
@@ -0,0 +1,28 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i sh -p jq
+
+outfile="ray-hashes.nix"
+# Clear file
+echo "" >$outfile
+
+prefetch() {
+    package_attr="python${1}Packages.ray"
+    echo "Fetching hash for $package_attr on $2"
+
+    expr="(import <nixpkgs> { system = \"$2\"; }).$package_attr.src.url"
+    url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
+
+    sha256=$(nix-prefetch-url "$url")
+    hash=$(nix hash convert --to sri --hash-algo sha256 "$sha256")
+
+    echo -e "  cp${1} = \"${hash}\";" >>$outfile
+    echo
+}
+
+for system in "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
+    echo "${system} = {" >>$outfile
+    for python_version in "39" "310" "311" "312"; do
+        prefetch "$python_version" "$system"
+    done
+    echo "};" >>$outfile
+done
