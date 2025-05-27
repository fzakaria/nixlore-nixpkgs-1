From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitkraken: update sources urls
Date: Tue, 27 May 2025 09:33:30 +0000
Message-ID: <411344.patch.6aa0799611ba@nixpkgs.nixlore.dev>
In-Reply-To: <411344@nixpkgs.nixlore.dev>
References: <411344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411344/commits/6aa0799611ba5e75ba9dea2a80af0f11e5e87453
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 6 +++---
 pkgs/by-name/gi/gitkraken/update.sh   | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index ddacf4887a9b..0486e295dbf1 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -62,17 +62,17 @@ let
 
   srcs = {
     x86_64-linux = fetchzip {
-      url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
+      url = "https://api.gitkraken.dev/releases/production/linux/x64/${version}/gitkraken-amd64.tar.gz";
       hash = "sha256-42NP+23PlyIiqzwjpktz8ipJ5tjzbbszSB9qkeE5jVU=";
     };
 
     x86_64-darwin = fetchzip {
-      url = "https://release.axocdn.com/darwin/GitKraken-v${version}.zip";
+      url = "https://api.gitkraken.dev/releases/production/darwin/x64/${version}/GitKraken-v${version}.zip";
       hash = "sha256-/GiHFVz9RyC/bliA8m2YwCwnUQfxT9C0qR+YPr6zdqQ=";
     };
 
     aarch64-darwin = fetchzip {
-      url = "https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip";
+      url = "https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip";
       hash = "sha256-CfhloCczC2z1AHNh0vGXk9Np+BnFI0U/QrPIFBWsYjs=";
     };
   };
diff --git a/pkgs/by-name/gi/gitkraken/update.sh b/pkgs/by-name/gi/gitkraken/update.sh
index b1f7938347e0..8c75dc1a4977 100755
--- a/pkgs/by-name/gi/gitkraken/update.sh
+++ b/pkgs/by-name/gi/gitkraken/update.sh
@@ -9,13 +9,13 @@ nixpkgs=$(realpath "$scriptDir"/../../../..)
 # All architectures are released together, therefore we get the latest version from the linux release
 # NOTE: for some reason, the darwin RELEASES (ie. /darwin/RELEASES) file returns a frozen version...
 echo >&2 "=== Obtaining version data from release.axocdn.com..."
-version=$(curl -fsSL https://release.axocdn.com/linux/RELEASES | jq -r '.name')
+version=$(curl -fsSL https://api.gitkraken.dev/releases/production/linux/x64/RELEASES | jq -r '.name')
 
 # Hardcoded URLs to compute hashes
 declare -A tarballs=(
-  ["x86_64-linux"]="https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz"
-  ["x86_64-darwin"]="https://release.axocdn.com/darwin/GitKraken-v${version}.zip"
-  ["aarch64-darwin"]="https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip"
+  ["x86_64-linux"]="https://api.gitkraken.dev/releases/production/linux/x64/${version}/gitkraken-amd64.tar.gz"
+  ["x86_64-darwin"]="https://api.gitkraken.dev/releases/production/darwin/x64/${version}/GitKraken-v${version}.zip"
+  ["aarch64-darwin"]="https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip"
 )
 
 for arch in "${!tarballs[@]}"; do
