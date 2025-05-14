From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] althttpd: add updateScript
Date: Wed, 14 May 2025 18:03:35 +0000
Message-ID: <407091.patch.dec5f03ecc62@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091/commits/dec5f03ecc6272717308ecadfba0abadc9a0d767
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix |  3 +++
 pkgs/by-name/al/althttpd/update.sh   | 40 ++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100755 pkgs/by-name/al/althttpd/update.sh

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index f467d0fd03f1..3faf0c936441 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchfossil,
   openssl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -23,6 +24,8 @@ stdenv.mkDerivation {
     install -Dm755 -t $out/bin althttpd
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Althttpd webserver";
     homepage = "https://sqlite.org/althttpd/";
diff --git a/pkgs/by-name/al/althttpd/update.sh b/pkgs/by-name/al/althttpd/update.sh
new file mode 100755
index 000000000000..66cb9c236d63
--- /dev/null
+++ b/pkgs/by-name/al/althttpd/update.sh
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
+echo "Fetching latest althttpd revision..." >&2
+
+# Run nix-prefetch-fossil and capture output
+output=$("$prefetch_fossil" https://sqlite.org/althttpd trunk 2>&1)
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
+new_version="unstable-$commit_date"
+
+echo "Updating althttpd to $new_version (rev $new_rev)" >&2
+
+# Use update-source-version from the nixpkgs root
+(
+    cd "$nixpkgs"
+    update-source-version althttpd "$new_version" "$new_hash" \
+        --file="pkgs/by-name/al/althttpd/package.nix" \
+        --rev="$new_rev"
+)
