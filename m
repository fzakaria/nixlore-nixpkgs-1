From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Wed, 14 May 2025 18:03:34 +0000
Message-ID: <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091/commits/71c3187076c8635b21e5b5d326642cc39a74d41f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a nix-prefetch-fossil script that follows the same pattern as the
existing nix-prefetch-git, nix-prefetch-hg, etc. scripts. This allows
users to easily fetch Fossil repositories and calculate their hashes
for use with fetchfossil in Nix expressions.

The script supports:
- Fetching from Fossil repository URLs
- Specifying revisions (defaults to "trunk")
- Checking expected hashes
- JSON output compatible with other nix-prefetch scripts
---
 .../fetchfossil/nix-prefetch-fossil           | 125 ++++++++++++++++++
 .../nix-prefetch-scripts/default.nix          |   7 +
 2 files changed, 132 insertions(+)
 create mode 100755 pkgs/build-support/fetchfossil/nix-prefetch-fossil

diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
new file mode 100755
index 000000000000..1f3c2636355e
--- /dev/null
+++ b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
@@ -0,0 +1,125 @@
+#!/bin/sh -e
+
+url=
+rev=
+expHash=
+hashType="${NIX_HASH_ALGO:-sha256}"
+
+# Parse command line arguments
+argi=0
+argfun=""
+for arg; do
+    if test -z "$argfun"; then
+        case $arg in
+            --url) argfun=set_url;;
+            --rev) argfun=set_rev;;
+            --hash) argfun=set_expHash;;
+            --help|-h)
+                echo "Usage: nix-prefetch-fossil [options] [URL [REVISION [EXPECTED-HASH]]]"
+                echo ""
+                echo "Options:"
+                echo "  --url URL       Fossil repository URL"
+                echo "  --rev REV       Fossil revision/tag/branch (default: trunk)"
+                echo "  --hash HASH     Expected hash"
+                echo "  --help          Show this help message"
+                exit 0
+                ;;
+            *)
+                argi=$((argi + 1))
+                case $argi in
+                    1) url=$arg;;
+                    2) rev=$arg;;
+                    3) expHash=$arg;;
+                    *) echo "Too many arguments" >&2; exit 1;;
+                esac
+                ;;
+        esac
+    else
+        case $argfun in
+            set_*)
+                var=${argfun#set_}
+                eval "$var='$arg'"
+                ;;
+        esac
+        argfun=""
+    fi
+done
+
+if test -z "$url"; then
+    echo "error: URL is required" >&2
+    echo "Usage: nix-prefetch-fossil [URL [REVISION [EXPECTED-HASH]]]" >&2
+    exit 1
+fi
+
+# Default to trunk if no revision specified
+if test -z "$rev"; then
+    rev="trunk"
+fi
+
+# If the hash was given, check if we already have it in store
+if test -n "$expHash"; then
+    finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" fossil-archive)
+    if nix-store --check-validity "$finalPath" 2> /dev/null; then
+        echo "$expHash"
+        exit 0
+    fi
+fi
+
+# Create temporary directory for cloning
+tmpPath="$(mktemp -d --tmpdir fossil-checkout-tmp-XXXXXXXX)"
+cleanup() { rm -rf "$tmpPath"; }
+trap cleanup EXIT
+
+# Fossil wants to write global configuration to $HOME/.fossil
+# We'll let it write to the temp directory instead
+export HOME="$tmpPath"
+
+echo "Fetching Fossil repository $url at revision $rev..." >&2
+
+# Clone the repository
+fossil clone -A nobody "$url" "$tmpPath/fossil-clone.fossil" >&2
+
+# Create directory for checkout
+checkoutDir="$tmpPath/checkout"
+mkdir -p "$checkoutDir"
+
+# Open the repository at the specified revision
+cd "$checkoutDir"
+fossil open "$tmpPath/fossil-clone.fossil" "$rev" >&2
+
+# Get the actual commit hash and date
+checkoutLine=$(fossil info | grep ^checkout:)
+# Remove 'checkout:' prefix and squeeze multiple spaces, then extract fields
+actualRev=$(echo "$checkoutLine" | sed 's/^checkout:[[:space:]]*//' | tr -s ' ' | cut -d' ' -f1)
+# Extract date (format: checkout:     HASH YYYY-MM-DD HH:MM:SS UTC)
+actualDate=$(echo "$checkoutLine" | sed 's/^checkout:[[:space:]]*//' | tr -s ' ' | cut -d' ' -f2)
+cd - >/dev/null
+
+# Remove the fossil checkout file
+rm -f "$checkoutDir/.fslckout"
+
+# Calculate the hash
+hash=$(nix-hash --type "$hashType" --base32 "$checkoutDir")
+echo "hash is $hash" >&2
+
+# Add to store if we don't have an expected hash or if it matches
+if test -z "$expHash" || test "$expHash" = "$hash"; then
+    finalPath=$(nix-store --add-fixed --recursive "$hashType" "$checkoutDir")
+    echo "path is $finalPath" >&2
+elif test -n "$expHash" && test "$expHash" != "$hash"; then
+    echo "error: hash mismatch for Fossil repository $url" >&2
+    echo "  expected: $expHash" >&2
+    echo "  actual:   $hash" >&2
+    exit 1
+fi
+
+# Output JSON result
+cat <<EOF
+{
+  "url": "$url",
+  "rev": "$actualRev",
+  "date": "$actualDate",
+  "$hashType": "$hash",
+  "hash": "$(nix-hash --to-sri --type $hashType $hash)"
+}
+EOF
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index e9c692d57f8e..64a94eb494d3 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -10,6 +10,7 @@
   cvs,
   darcs,
   findutils,
+  fossil,
   gawk,
   gitMinimal,
   git-lfs,
@@ -65,6 +66,11 @@ rec {
     gawk
     jq
   ];
+  nix-prefetch-fossil =
+    mkPrefetchScript "fossil" ../../../build-support/fetchfossil/nix-prefetch-fossil
+      [
+        fossil
+      ];
   nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [
     findutils
     gawk
@@ -94,6 +100,7 @@ rec {
       nix-prefetch-bzr
       nix-prefetch-cvs
       nix-prefetch-darcs
+      nix-prefetch-fossil
       nix-prefetch-git
       nix-prefetch-hg
       nix-prefetch-svn
