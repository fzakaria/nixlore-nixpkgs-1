From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamviewer: fixed update script to work in a similar way to vscode
Date: Tue, 15 Jul 2025 19:49:25 +0000
Message-ID: <425550.patch.b88d237b5c3b@nixpkgs.nixlore.dev>
In-Reply-To: <425550@nixpkgs.nixlore.dev>
References: <425550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425550/commits/b88d237b5c3b9316c45cbdf7946e8dc85f05851c
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/teamviewer/update-teamviewer.sh    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh b/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
index e8d2f681851a..46002360cbb1 100755
--- a/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
+++ b/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
@@ -1,7 +1,17 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p nix-update curl
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl gnugrep jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
 
-TEAMVIEWER_VER=$(curl -s https://www.teamviewer.com/en-us/download/linux/ | grep -oP 'Current version: <span data-dl-version-label>\K[0-9]+\.[0-9]+\.[0-9]+')
+set -euo pipefail
 
-nix-update --version "$TEAMVIEWER_VER" --system x86_64-linux teamviewer
-nix-update --version "skip" --system aarch64-linux teamviewer
+current_version=$(nix eval --raw -f . teamviewer.version)
+latest_version=$(curl -s https://www.teamviewer.com/en-us/download/portal/linux/ | grep -oP 'Current version: <span data-dl-version-label>\K[0-9]+\.[0-9]+\.[0-9]+')
+
+echo "current version: $current_version"
+echo "latest version:  $latest_version"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+update-source-version teamviewer "$latest_version"
