From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] maintainers/scripts/get-maintainer.sh: Put inline documentation at the top of the file
Date: Sat, 09 Dec 2023 13:52:27 +0000
Message-ID: <273140.patch.a30c979f3786@nixpkgs.nixlore.dev>
In-Reply-To: <273140@nixpkgs.nixlore.dev>
References: <273140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273140/commits/a30c979f37866155ee72fa6e296129b8cb21a86b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/get-maintainer.sh | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
index 81fd6e38d901..3061d2ccc72f 100755
--- a/maintainers/scripts/get-maintainer.sh
+++ b/maintainers/scripts/get-maintainer.sh
@@ -2,9 +2,21 @@
 #!nix-shell -i bash -p jq ncurses
 # shellcheck shell=bash
 
+# Get a nixpkgs maintainer's metadata as a JSON object
+#  see HELP_MESSAGE just below, or README.md.
+
 set -euo pipefail
 
 declare -A SELECTORS=( [handle]= [email]= [github]= [githubId]= [matrix]= [name]= )
+HELP_MESSAGE="usage: '$0' [selector] value
+examples:
+  get-maintainer.sh nicoo
+  get-maintainer.sh githubId 1155801
+
+\`selector\` defaults to 'handle', can be one of:
+  ${!SELECTORS[*]}
+"
+
 MAINTAINERS_DIR="$(dirname "$0")/.."
 
 die() {
@@ -20,7 +32,7 @@ listAsJSON() {
 
 parseArgs() {
   [ $# -gt 0 -a $# -lt 3 ] || {
-      usage
+      echo "$HELP_MESSAGE"
       die "invalid number of arguments (must be 1 or 2)"
   }
 
@@ -39,17 +51,6 @@ parseArgs() {
   shift
 }
 
-usage() {
-    local name="$(basename "$0")"
-    cat <<MSG
-usage: '$0' [selector] value
-example: $name nicoo; $name githubId 1155801
-
-selector defaults to 'handle', can be one of:
-  ${!SELECTORS[*]}
-MSG
-}
-
 query() {
   # explode { a: A, b: B, ... } into A + {handle: a}, B + {handle: b}, ...
   local explode="to_entries[] | .value + { \"handle\": .key }"
