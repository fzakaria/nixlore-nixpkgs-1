From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] signal-desktop-bin: fix update script for darwin
Date: Sat, 24 May 2025 23:45:33 +0000
Message-ID: <410662.patch.58b9124d4597@nixpkgs.nixlore.dev>
In-Reply-To: <410662@nixpkgs.nixlore.dev>
References: <410662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410662/commits/58b9124d4597e1b581dd05d1781cd9e01938e24a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28eb5dec4b034989cf758f74a1ea976c9c43594d)
---
 pkgs/by-name/si/signal-desktop-bin/update.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index 3205a41a1abf..10b73d331c91 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -17,6 +17,8 @@ latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
 latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
 latestPrettyVersionAarch64="${latestVersionAarch64%-*}"
 
+darwinHash="$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "https://updates.signal.org/desktop/signal-desktop-mac-universal-${latestVersion}.dmg")")"
+
 echo "Updating signal-desktop for x86_64-linux"
 update-source-version signal-desktop-bin "$latestVersion" \
   --system=x86_64-linux \
@@ -29,6 +31,5 @@ update-source-version signal-desktop-bin "$latestPrettyVersionAarch64" "" \
   --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
 
 echo "Updating signal-desktop for darwin"
-update-source-version signal-desktop-bin "$latestVersion" \
-  --system=aarch64-darwin \
-  --file="$SCRIPT_DIR/signal-desktop-darwin.nix"
+sed -i "s|version = \".*\";|version = \"${latestVersion}\";|" "$SCRIPT_DIR/signal-desktop-darwin.nix"
+sed -i "s|hash = \"sha256-[^\"]*\";|hash = \"${darwinHash}\";|" "$SCRIPT_DIR/signal-desktop-darwin.nix"
