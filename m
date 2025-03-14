From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode/extensions/update_installed_exts.sh: add json output format
Date: Fri, 14 Mar 2025 12:24:32 +0000
Message-ID: <389795.patch.66939e56e8eb@nixpkgs.nixlore.dev>
In-Reply-To: <389795@nixpkgs.nixlore.dev>
References: <389795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389795/commits/66939e56e8ebc87a1cd99ad9f1e7d89e02897fc9
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/update_installed_exts.sh       | 49 +++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index 4ba98dacdcd1..6e7241c40b2d 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -3,6 +3,8 @@
 # shellcheck shell=bash
 set -eu -o pipefail
 
+# pass <vscode exec or -> <format> to specify format as either json or nix (default nix)
+
 # can be added to your configuration with the following command and snippet:
 # $ ./pkgs/applications/editors/vscode/extensions/update_installed_exts.sh > extensions.nix
 #
@@ -58,7 +60,9 @@ EOF
     rm -Rf "$EXTTMP"
     # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.
 
-    cat <<-EOF
+    case $FORMAT in
+        nix)
+            cat <<-EOF
   {
     name = "$2";
     publisher = "$1";
@@ -66,15 +70,34 @@ EOF
     hash = "$HASH";
   }
 EOF
+            ;;
+        json)
+            cat <<EOF
+$COMMA
+    {
+        "name": "$2",
+        "publisher": "$1",
+        "version": "$VER",
+        "hash": "$HASH"
+EOF
+            printf '    }'
+            ;;
+    esac
 }
 
 # See if we can find our `code` binary somewhere.
-if [ $# -ne 0 ]; then
+if [ $# -ne 0 ] && [ $1 != "-" ]; then
     CODE=$1
 else
     CODE=$(command -v code || command -v codium)
 fi
 
+if [ $# -ge 2 ]; then
+    FORMAT=$2
+else
+    FORMAT=nix
+fi
+
 if [ -z "$CODE" ]; then
     # Not much point continuing.
     fail "VSCode executable not found"
@@ -84,15 +107,33 @@ fi
 trap clean_up EXIT
 
 # Begin the printing of the nix expression that will house the list of extensions.
-printf '{ extensions = [\n'
+case $FORMAT in
+    nix)
+        printf '{ extensions = [\n'
+        ;;
+    json)
+        # in json mode, the newline is printed by each entry, which makes printing correct commas easier
+        printf '['
+        ;;
+esac
 
 # Note that we are only looking to update extensions that are already installed.
+# comma is for json output
+COMMA=
 for i in $($CODE --list-extensions)
 do
     OWNER=$(echo "$i" | cut -d. -f1)
     EXT=$(echo "$i" | cut -d. -f2)
 
     get_vsixpkg "$OWNER" "$EXT"
+    COMMA=,
 done
 # Close off the nix expression.
-printf '];\n}'
+case $FORMAT in
+    nix)
+        printf '];\n}'
+        ;;
+    json)
+        printf '\n]\n'
+        ;;
+esac
