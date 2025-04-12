From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-runner: improve update script
Date: Sat, 12 Apr 2025 12:34:32 +0000
Message-ID: <398130.patch.d3f7e98831ab@nixpkgs.nixlore.dev>
In-Reply-To: <398130@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130/commits/d3f7e98831ab2e6235b499142caca8919ff8bd93
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get latest version from github releases instead of git tags
- use long option names in update script
---
 pkgs/by-name/vs/vscode-runner/update.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-runner/update.sh b/pkgs/by-name/vs/vscode-runner/update.sh
index 6bf963990836..faef7c5b66e6 100755
--- a/pkgs/by-name/vs/vscode-runner/update.sh
+++ b/pkgs/by-name/vs/vscode-runner/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p yq ripgrep common-updater-scripts dart
+#!nix-shell -i bash -p yq jq common-updater-scripts dart
 
 set -xeu -o pipefail
 
@@ -10,10 +10,8 @@ NIXPKGS_DIR="$PWD"
 
 # Get latest version number from GitHub
 version="$(
-  list-git-tags --url=https://github.com/Merrit/vscode-runner |
-    rg '^v(.*)' -r '$1' |
-    sort --version-sort |
-    tail -n1
+  curl --silent https://api.github.com/repos/Merrit/vscode-runner/releases/latest |
+    jq '.tag_name | ltrimstr("v")' --raw-output
 )"
 
 # Update to latest version
