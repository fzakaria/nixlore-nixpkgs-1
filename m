From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pikchr: add update script
Date: Wed, 14 May 2025 18:03:37 +0000
Message-ID: <407091.patch.916dcf96aaa7@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091/commits/916dcf96aaa74683bf3faf7ddfdf9464c765da79
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikchr/package.nix |  2 ++
 pkgs/by-name/pi/pikchr/update.sh   | 40 ++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100755 pkgs/by-name/pi/pikchr/update.sh

diff --git a/pkgs/by-name/pi/pikchr/package.nix b/pkgs/by-name/pi/pikchr/package.nix
index 97a0185323a2..f89061a31ba0 100644
--- a/pkgs/by-name/pi/pikchr/package.nix
+++ b/pkgs/by-name/pi/pikchr/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "PIC-like markup language for diagrams in technical documentation";
     homepage = "https://pikchr.org";
diff --git a/pkgs/by-name/pi/pikchr/update.sh b/pkgs/by-name/pi/pikchr/update.sh
new file mode 100755
index 000000000000..c565ab5cce6b
--- /dev/null
+++ b/pkgs/by-name/pi/pikchr/update.sh
@@ -0,0 +1,40 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts jq gawk
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+# Build and run nix-prefetch-fossil from the local nixpkgs
+prefetch_fossil="$(nix-build "$nixpkgs" -A nix-prefetch-scripts --no-out-link 2>/dev/null)/bin/nix-prefetch-fossil"
+
+echo "Fetching latest pikchr revision..." >&2
+
+# Run nix-prefetch-fossil and capture output
+output=$("$prefetch_fossil" https://pikchr.org/home trunk 2>&1)
+
+# Extract JSON from output (it's at the end after the blank line)
+json_output=$(echo "$output" | gawk '/^{/{p=1} p')
+
+# Extract revision, hash, and date
+full_rev=$(echo "$json_output" | jq -r '.rev')
+new_rev="${full_rev:0:16}"  # Use 16-char prefix for consistency
+new_hash=$(echo "$json_output" | jq -r '.hash')
+commit_date=$(echo "$json_output" | jq -r '.date')
+
+# Fallback to current date if extraction fails
+if [ -z "$commit_date" ] || [ "$commit_date" = "null" ]; then
+    commit_date=$(date +%Y-%m-%d)
+fi
+new_version="0-unstable-$commit_date"
+
+echo "Updating pikchr to $new_version (rev $new_rev)" >&2
+
+# Use update-source-version from the nixpkgs root
+(
+    cd "$nixpkgs"
+    update-source-version pikchr "$new_version" "$new_hash" \
+        --file="pkgs/by-name/pi/pikchr/package.nix" \
+        --rev="$new_rev"
+)
