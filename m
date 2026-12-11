From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscodium: update script updates vscode-extensions.github.copilot-chat_vscodium
Date: Fri, 11 Dec 2026 21:43:04 +0000
Message-ID: <601038.patch.d492de413027@nixpkgs.nixlore.dev>
In-Reply-To: <601038@nixpkgs.nixlore.dev>
References: <601038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601038/commits/d492de41302798b7571802742bb9b0757eb8d439
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../editors/vscode/update-vscodium.sh           | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index 9527099dd307..d0671852975d 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
+#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts prefetch-npm-deps
 
 set -eou pipefail
 
@@ -28,3 +28,18 @@ for i in \
 done
 
 update-source-version vscodium $latestUpstream --version-key=vscodeVersion --ignore-same-version --ignore-same-hash
+
+# Copilot uses proposed APIs from the VS Code release underlying VSCodium.
+copilotAttr=vscode-extensions.github.copilot-chat_vscodium
+copilotSource=$(nix --extra-experimental-features nix-command store prefetch-file \
+    --json --unpack --name source \
+    "https://github.com/microsoft/vscode/archive/refs/tags/$latestUpstream.tar.gz")
+copilotSourcePath=$(jq -r '.storePath' <<< "$copilotSource")
+copilotSourceHash=$(jq -r '.hash' <<< "$copilotSource")
+copilotVersion=$(jq -er '.version' "$copilotSourcePath/extensions/copilot/package.json")
+copilotNpmDepsHash=$(prefetch-npm-deps "$copilotSourcePath/extensions/copilot/package-lock.json")
+
+NIXPKGS_ALLOW_UNFREE=1 update-source-version "$copilotAttr" "$copilotVersion" "$copilotSourceHash" \
+    --source-key=vscodeSrc --ignore-same-version --ignore-same-hash
+NIXPKGS_ALLOW_UNFREE=1 update-source-version "$copilotAttr" "$copilotVersion" "$copilotNpmDepsHash" \
+    --source-key=src.npmDeps --ignore-same-version --ignore-same-hash
