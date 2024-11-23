From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-updater-scripts: update-source-version option to update SOURCE_DATE_EPOCH
Date: Sat, 23 Nov 2024 21:02:25 +0000
Message-ID: <358569.patch.2a37ed22649e@nixpkgs.nixlore.dev>
In-Reply-To: <358569@nixpkgs.nixlore.dev>
References: <358569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358569/commits/2a37ed22649e183028bd877d571726cade4a6d2a
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option to conveniently update the SOURCE_DATE_EPOCH attr
---
 .../scripts/update-source-version             | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 626c8f8261c0..c6e68d32c368 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -12,7 +12,8 @@ usage() {
     echo "Usage: $scriptName <attr> <version> [<new-source-hash>] [<new-source-url>]"
     echo "                              [--version-key=<version-key>] [--source-key=<source-key>]"
     echo "                              [--system=<system>] [--file=<file-to-update>] [--rev=<revision>]"
-    echo "                              [--ignore-same-hash] [--ignore-same-version] [--print-changes]"
+    echo "                              [--source-date-epoch=<source-date-epoch>] [--ignore-same-hash]"
+    echo "                              [--ignore-same-version] [--print-changes]"
     echo ""
     echo "The <version> positional argument is also optional when passing --ignore-same-version."
 }
@@ -41,6 +42,9 @@ for arg in "$@"; do
         --rev=*)
             newRevision="${arg#*=}"
         ;;
+        --source-date-epoch=*)
+            newSourceDateEpoch="${arg#*=}"
+        ;;
         --ignore-same-hash)
             ignoreSameHash="true"
         ;;
@@ -170,6 +174,13 @@ if [[ -n "$newRevision" ]]; then
     fi
 fi
 
+if [[ -n "$newSourceDateEpoch" ]]; then
+    oldSourceDateEpoch=$(nix-instantiate $systemArg --eval -E "with $importTree; $attr.SOURCE_DATE_EPOCH" | tr -d '"')
+    if [[ -z "$oldSourceDateEpoch" ]]; then
+        die "Couldn't evaluate source SOURCE_DATE_EPOCH from '$attr'!"
+    fi
+fi
+
 # Escape regex metacharacter that are allowed in store path names
 oldVersionEscaped=$(echo "$oldVersion" | sed -re 's|[.+]|\\&|g')
 
@@ -251,6 +262,14 @@ if [[ -n "$newRevision" ]]; then
     fi
 fi
 
+# Replace new SOURCE_DATE_EPOCH, if given
+if [[ -n "$newSourceDateEpoch" ]]; then
+    sed -i.cmp "$nixFile" -re "s|$oldSourceDateEpoch|$newSourceDateEpoch|"
+    if cmp -s "$nixFile" "$nixFile.cmp"; then
+        die "Failed to replace source SOURCE_DATE_EPOCH '$oldSourceDateEpoch' to '$newSourceDateEpoch' in '$attr'!"
+    fi
+fi
+
 # If new hash not given on the command line, recalculate it ourselves.
 if [[ -z "$newHash" ]]; then
     nix-build $systemArg --no-out-link -A "$attr.$sourceKey" 2>"$attr.fetchlog" >/dev/null || true
