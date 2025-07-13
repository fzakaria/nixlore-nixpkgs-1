From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] intel-oneapi-basekit: make updateScript not redownload current version
Date: Sun, 13 Jul 2025 19:39:27 +0000
Message-ID: <424900.patch.0d4ef5bef4e5@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/0d4ef5bef4e5bf02959d7006b468bd0e116569f5
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-basekit/update.sh | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/in/intel-oneapi-basekit/update.sh b/pkgs/by-name/in/intel-oneapi-basekit/update.sh
index 7879e70a293f..895428999126 100755
--- a/pkgs/by-name/in/intel-oneapi-basekit/update.sh
+++ b/pkgs/by-name/in/intel-oneapi-basekit/update.sh
@@ -66,6 +66,19 @@ FINAL_URL="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$UUID/int
 echo "  -> Version: $VERSION"
 echo "  -> UUID:    $UUID"
 echo "  -> Final URL: $FINAL_URL"
+#
+# --- Check if version already matches ---
+if [[ -f "$TARGET_FILE" ]]; then
+  CURRENT_VERSION=$(rg '^\s*version\s*=\s*"([^"]+)"' -o -r '$1' "$TARGET_FILE" || true)
+  if [[ "$CURRENT_VERSION" == "$VERSION" ]]; then
+    echo "Version $VERSION is already up-to-date in $TARGET_FILE. Skipping update."
+    exit 0
+  fi
+  echo "  -> Current version: $CURRENT_VERSION (will update to $VERSION)"
+else
+  echo "Error: Target file '$TARGET_FILE' not found." >&2
+  exit 1
+fi
 
 echo "Prefetching URL to calculate SRI hash..."
 SHA=$(nix-prefetch-url --type sha256 "$FINAL_URL")
