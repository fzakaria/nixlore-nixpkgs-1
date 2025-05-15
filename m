From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.ms-dotnettools.csharp: remove update script
Date: Thu, 15 May 2025 04:48:55 +0000
Message-ID: <407244.patch.04fa62d4f93d@nixpkgs.nixlore.dev>
In-Reply-To: <407244@nixpkgs.nixlore.dev>
References: <407244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407244/commits/04fa62d4f93d25af20e7c38c9eb894fe64330bca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ms-dotnettools.csharp/default.nix         |  2 -
 .../ms-dotnettools.csharp/update.sh           | 46 -------------------
 2 files changed, 48 deletions(-)
 delete mode 100755 pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/update.sh

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
index 4cce24b6b7d9..2192aaa69faf 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
@@ -134,8 +134,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     )
   '';
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "Official C# support for Visual Studio Code";
     homepage = "https://github.com/dotnet/vscode-csharp";
diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/update.sh b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/update.sh
deleted file mode 100755
index a77818da7f23..000000000000
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/update.sh
+++ /dev/null
@@ -1,46 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix common-updater-scripts
-# shellcheck shell=bash
-set -euo pipefail
-
-export LC_ALL=C
-
-PUBLISHER=ms-dotnettools
-EXTENSION=csharp
-
-response=$(curl -s 'https://marketplace.visualstudio.com/_apis/public/gallery/extensionquery' \
-    -H 'accept: application/json;api-version=3.0-preview.1' \
-    -H 'content-type: application/json' \
-    --data-raw '{"filters":[{"criteria":[{"filterType":7,"value":"'"$PUBLISHER.$EXTENSION"'"}]}],"flags":16}')
-
-# Find the latest version compatible with stable vscode version
-latest_version=$(jq --raw-output '
-.results[0].extensions[0].versions
-| map(select(has("properties")))
-| map(select(.properties | map(select(.key == "Microsoft.VisualStudio.Code.Engine")) | .[0].value | test("\\^[0-9.]+$")))
-| map(select(.properties | map(select(.key == "Microsoft.VisualStudio.Code.PreRelease")) | .[0].value != "true"))
-| .[0].version' <<<"$response")
-
-getDownloadUrl() {
-    nix-instantiate \
-        --eval \
-        --strict \
-        --json \
-        'pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix' \
-        --attr url \
-        --argstr publisher $PUBLISHER \
-        --argstr name $EXTENSION \
-        --argstr version "$latest_version" \
-        --argstr arch "$1" | jq . --raw-output
-}
-
-update_hash() {
-    local hash
-    hash=$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$(getDownloadUrl "$2")")")
-    update-source-version vscode-extensions.$PUBLISHER.$EXTENSION "$latest_version" "$hash" --system="$1" --ignore-same-version
-}
-
-update_hash x86_64-linux linux-x64
-update_hash aarch64-linux linux-arm64
-update_hash x86_64-darwin darwin-x64
-update_hash aarch64-darwin darwin-arm64
