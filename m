From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbgate: improve update script
Date: Wed, 07 May 2025 03:32:57 +0000
Message-ID: <404825.patch.76fd618399b1@nixpkgs.nixlore.dev>
In-Reply-To: <404825@nixpkgs.nixlore.dev>
References: <404825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404825/commits/76fd618399b15963655e4395a6786614f5d95e60
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the script runnable from any directory now, not only the root of nixpkgs
---
 pkgs/by-name/db/dbgate/update.sh | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbgate/update.sh b/pkgs/by-name/db/dbgate/update.sh
index a7acfa2c0e91..c0ef17152bb4 100755
--- a/pkgs/by-name/db/dbgate/update.sh
+++ b/pkgs/by-name/db/dbgate/update.sh
@@ -3,9 +3,11 @@
 
 set -euo pipefail
 
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; dbgate.version or (lib.getVersion dbgate)" | tr -d '"')
+BASEDIR="$(dirname "$0")/../../../.."
+
+currentVersion=$(nix-instantiate --eval -E "with import $BASEDIR {}; dbgate.version or (lib.getVersion dbgate)" | tr -d '"')
 nix-update dbgate
-latestVersion=$(nix-instantiate --eval -E "with import ./. {}; dbgate.version or (lib.getVersion dbgate)" | tr -d '"')
+latestVersion=$(nix-instantiate --eval -E "with import $BASEDIR {}; dbgate.version or (lib.getVersion dbgate)" | tr -d '"')
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "package is up-to-date: $currentVersion"
@@ -17,6 +19,6 @@ for system in \
     aarch64-linux \
     x86_64-darwin \
     aarch64-darwin; do
-    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; dbgate.src.url" --system "$system" | tr -d '"')))
-    update-source-version dbgate $latestVersion $hash --system=$system --ignore-same-version
+    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import $BASEDIR {}; dbgate.src.url" --system "$system" | tr -d '"')))
+    (cd $BASEDIR && update-source-version dbgate $latestVersion $hash --system=$system --ignore-same-version)
 done
