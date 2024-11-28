From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mihomo-party: add update script
Date: Thu, 28 Nov 2024 18:15:02 +0000
Message-ID: <359912.patch.3df9613e1620@nixpkgs.nixlore.dev>
In-Reply-To: <359912@nixpkgs.nixlore.dev>
References: <359912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359912/commits/3df9613e1620d1043189ce0b30d6413ec5fe05b7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/update.sh | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100755 pkgs/by-name/mi/mihomo-party/update.sh

diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
new file mode 100755
index 000000000000..380b997c2512
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-party/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; mihomo-party.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for i in \
+    "x86_64-linux amd64" \
+    "aarch64-linux arm64"; do
+    set -- $i
+    prefetch=$(nix-prefetch-url "https://github.com/mihomo-party-org/mihomo-party/releases/download/v$latestVersion/mihomo-party-linux-$latestVersion-$2.deb")
+    hash=$(nix hash convert --hash-algo sha256 --to sri $prefetch)
+    update-source-version mihomo-party $latestVersion $hash --system=$1 --ignore-same-version
+done
