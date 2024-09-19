From: "1adept" <69433209+1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushell: remove update script
Date: Thu, 19 Sep 2024 19:14:19 +0000
Message-ID: <343096.patch.06967a84064c@nixpkgs.nixlore.dev>
In-Reply-To: <343096@nixpkgs.nixlore.dev>
References: <343096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343096/commits/06967a84064cb81e5a4f05c1a32f5d1b2f4870fb
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just use the provided update scripts.
This is not needed
---
 pkgs/shells/nushell/update.sh | 70 -----------------------------------
 1 file changed, 70 deletions(-)
 delete mode 100644 pkgs/shells/nushell/update.sh

diff --git a/pkgs/shells/nushell/update.sh b/pkgs/shells/nushell/update.sh
deleted file mode 100644
index 9a8015e74600..000000000000
--- a/pkgs/shells/nushell/update.sh
+++ /dev/null
@@ -1,70 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash
-#!nix-shell -p git nix-update nixpkgs-review nixfmt-rfc-style
-
-set -euxo pipefail
-
-basedir="$(git rev-parse --show-toplevel)"
-cd "$basedir"
-
-branch="update-nushell"
-nuPath="pkgs/shells/nushell"
-
-function staged() {
-    if git status --porcelain | grep -q -E "^[AM].? +$1"; then
-        return 0
-    else
-        return 1
-    fi
-}
-
-function version() {
-    grep '\s*version = ' "$nuPath/default.nix" | cut -d'"' -f 2 | head --lines 1
-}
-
-git checkout -B "$branch"
-
-version_old=$(version)
-if ! staged "$nuPath/default.nix"; then
-    nix-update nushell
-    git add "$nuPath/default.nix"
-fi
-version_new=$(version)
-
-declare -a plugins=(formats query polars gstat)
-for plugin in "${plugins[@]}"; do
-    attr="nushellPlugins.$plugin"
-    pluginPath="$nuPath/plugins/$plugin.nix"
-
-    if staged "$pluginPath"; then
-        echo "Skipping '$plugin' because it's alredy staged"
-        continue
-    fi
-
-    echo "Attempting to build $attr"
-
-    set +e
-    newHash=$(nix build ".#$attr" 2> \
-        >(grep got |
-            awk -F' ' '{ print $2 }'))
-    set -e
-
-    # New hash ?
-    if [ -n "$newHash" ]; then
-        # Add the new hash
-        sed -i "s!cargoHash = ".*";!cargoHash = \"$newHash\";!" "$pluginPath"
-        nixfmt "$pluginPath"
-
-        echo "Building $plugin again with new hash $newHash"
-        nix build ".#$attr"
-        git add "$pluginPath"
-        echo "Plugin $plugin built sucessfully"
-    else
-        echo "No new hash for '$plugin'"
-    fi
-done
-
-git commit -m "nushell: $version_old -> $version_new"
-
-echo "Starting nixpkgs-review"
-nixpkgs-review rev "$branch"
