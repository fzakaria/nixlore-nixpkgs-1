From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] maintainers/scripts/get-maintainer.sh: More verbose help message
Date: Sun, 12 Nov 2023 17:36:59 +0000
Message-ID: <267084.patch.e5b7f26b7e00@nixpkgs.nixlore.dev>
In-Reply-To: <267084@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084/commits/e5b7f26b7e00dae0dd9d163fc5afc32ed6c0c3b2
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/get-maintainer.sh | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
index 3a76d433c5ce..fca638b7b892 100755
--- a/maintainers/scripts/get-maintainer.sh
+++ b/maintainers/scripts/get-maintainer.sh
@@ -9,7 +9,7 @@ MAINTAINERS_DIR="$(dirname $0)/.."
 
 die() {
   tput setaf 1 # red
-  echo "$@"
+  echo "'$0': $*"
   tput setaf 0 # back to black
   exit 1
 }
@@ -19,8 +19,10 @@ listAsJSON() {
 }
 
 parseArgs() {
-  [ $# -gt 0 -a $# -lt 3 ] || \
-    die "usage: '$0' [selector] value"
+  [ $# -gt 0 -a $# -lt 3 ] || {
+      usage
+      die "invalid number of arguments (must be 1 or 2)"
+  }
 
   if [ $# -eq 1 ]; then
     selector=handle
@@ -30,13 +32,24 @@ parseArgs() {
   fi
   [ -z "${SELECTORS[$selector]-n}" ] || {
     echo "Valid selectors are: ${!SELECTORS[@]}" >&2
-    die "'$0': invalid selector '$selector'"
+    die "invalid selector '$selector'"
   }
 
   value="$1"
   shift
 }
 
+usage() {
+    local name="$(basename "$0")"
+    cat <<MSG
+usage: '$0' [selector] value
+example: $name nicoo; $name githubId 1155801
+
+selector defaults to 'handle', can be one of:
+  ${!SELECTORS[*]}
+MSG
+}
+
 query() {
   # explode { a: A, b: B, ... } into A + {handle: a}, B + {handle: b}, ...
   local explode="to_entries[] | .value + { \"handle\": .key }"
