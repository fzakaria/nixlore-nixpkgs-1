From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nix: add script to update releases
Date: Fri, 01 Nov 2024 10:50:10 +0000
Message-ID: <352834.patch.17c0b43ad5e3@nixpkgs.nixlore.dev>
In-Reply-To: <352834@nixpkgs.nixlore.dev>
References: <352834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352834/commits/17c0b43ad5e3a1e7eb2c9af8814bd238a05e19e4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/update-all.sh      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100755 pkgs/tools/package-management/nix/update-all.sh

diff --git a/pkgs/tools/package-management/nix/update-all.sh b/pkgs/tools/package-management/nix/update-all.sh
new file mode 100755
index 000000000000..00a5bea82169
--- /dev/null
+++ b/pkgs/tools/package-management/nix/update-all.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update jq
+
+set -xeuo pipefail
+
+SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
+NIXPKGS_DIR=$(readlink -f "$SCRIPT_DIR/../../../..")
+cd "$NIXPKGS_DIR"
+
+nix_versions=$(nix eval --impure --json --expr "with import ./. { config.allowAliases = false; }; builtins.filter (name: builtins.match \"nix_.*\" name != null) (builtins.attrNames nixVersions)" | jq -r '.[]')
+for name in $nix_versions; do
+    minor_version=${name#nix_*_}
+    if [[ "$name" = "nix_2_3" ]]; then # not maintained by the nix team
+        continue
+    fi
+    nix-update --override-filename "$SCRIPT_DIR/default.nix" --version-regex "(2\\.${minor_version}\..+)" --build --commit "nixVersions.$name"
+done
+
+commit_json=$(curl -s https://api.github.com/repos/NixOS/nix/commits/master) # format: 2024-11-01T10:18:53Z
+date_of_commit=$(echo "$commit_json" | jq -r '.commit.author.date')
+suffix="pre$(date -d "$date_of_commit" +%Y%m%d)_"
+sed -i -e "s|\"pre[0-9]\{8\}_|\"$suffix|g" "$SCRIPT_DIR/default.nix"
+nix-update --override-filename "$SCRIPT_DIR/default.nix" --version branch --build --commit "nixVersions.git"
