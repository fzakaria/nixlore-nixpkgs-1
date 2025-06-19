From: "SkrOYC" <80350228+SkrOYC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-code: 1.0.24 -> 1.0.29, fix update script
Date: Thu, 19 Jun 2025 04:14:36 +0000
Message-ID: <418046.patch.0af8299d60ea@nixpkgs.nixlore.dev>
In-Reply-To: <418046@nixpkgs.nixlore.dev>
References: <418046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418046/commits/0af8299d60ea22f527c5ff91e72f8ca9aba2dcc5
X-GitHub-Login: SkrOYC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update package from version 1.0.24 to 1.0.29
- Fix update.sh script issues:
  * Replace deprecated nodePackages.npm with nodejs in nix-shell
  * Add proper error handling and progress logging
  * Fix directory management for nix-update execution
  * Add nixpkgs root directory detection
  * Improve robustness with absolute paths and validation
- Update source hash and npmDepsHash for new version
- Regenerate package-lock.json with updated dependencies

The update script now works reliably and can be used for future updates.
---
 pkgs/by-name/cl/claude-code/package.nix |  6 ++--
 pkgs/by-name/cl/claude-code/update.sh   | 42 ++++++++++++++++++++++---
 2 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 33b3efdb1307..6db4da1d1f76 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "claude-code";
-  version = "1.0.24";
+  version = "1.0.29";
 
   nodejs = nodejs_20; # required for sandboxed Nix builds on Darwin
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-${version}.tgz";
-    hash = "sha256-12nmnVM0/+rhWrkIQXttASKPZgGQMvrzWF/JDwR7If4=";
+    hash = "sha256-IQnDrtHeK1F7+yKtPXvfhb6iZq6IKQsn8p7WY8s3jgg=";
   };
 
-  npmDepsHash = "sha256-0jrARMOuJCU5MEigk0iYspUUHCB6APbCxPpqcp+5ktA=";
+  npmDepsHash = "sha256-Lhzl/Wgvn42ODu18jd0CIuCXziSX25C9ec7yNxdPi2w=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
index 923307d4df3c..a97e716bf20c 100755
--- a/pkgs/by-name/cl/claude-code/update.sh
+++ b/pkgs/by-name/cl/claude-code/update.sh
@@ -1,15 +1,49 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nodePackages.npm nix-update
+#!nix-shell -i bash -p nodejs nix-update
 
 set -euo pipefail
 
+# Get the package directory (absolute path)
+PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
+# Get latest version from npm registry
+echo "Fetching latest version from npm registry..."
 version=$(npm view @anthropic-ai/claude-code version)
 
+if [ -z "$version" ]; then
+    echo "Error: Could not retrieve version from npm registry"
+    exit 1
+fi
+
+echo "Latest version: $version"
+
 # Generate updated lock file
-cd "$(dirname "${BASH_SOURCE[0]}")"
+echo "Generating package-lock.json for version $version..."
+cd "$PACKAGE_DIR"
+
+# Create a temporary package.json for dependency resolution
 npm i --package-lock-only @anthropic-ai/claude-code@"$version"
+
+# Clean up the temporary package.json
 rm -f package.json
 
-# Update version and hashes
-cd -
+echo "Successfully generated package-lock.json"
+
+# Update version and hashes using nix-update
+echo "Updating package definition with nix-update..."
+
+# nix-update needs to be run from nixpkgs root
+NIXPKGS_ROOT="$PACKAGE_DIR"
+while [ ! -f "$NIXPKGS_ROOT/default.nix" ] && [ "$NIXPKGS_ROOT" != "/" ]; do
+    NIXPKGS_ROOT="$(dirname "$NIXPKGS_ROOT")"
+done
+
+if [ ! -f "$NIXPKGS_ROOT/default.nix" ]; then
+    echo "Error: Could not find nixpkgs root directory"
+    exit 1
+fi
+
+cd "$NIXPKGS_ROOT"
 nix-update claude-code --version "$version"
+
+echo "Update completed successfully!"
