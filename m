From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/tests/modules.sh: Add DUMP_TRACES
Date: Sat, 04 Jan 2025 20:42:54 +0000
Message-ID: <370967.patch.a1598bbd4052@nixpkgs.nixlore.dev>
In-Reply-To: <370967@nixpkgs.nixlore.dev>
References: <370967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370967/commits/a1598bbd405259c71c465992804c882bea58ef86
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index ffd9390fe32b..39a4aeb2c97b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -8,6 +8,9 @@
 # [nixpkgs]$ lib/tests/modules.sh
 # or:
 # [nixpkgs]$ nix-build lib/tests/release.nix
+#
+# You may show all error traces, even for successful tests, by setting DUMP_TRACES=1
+# This can answer some questions about the occurrence of certain addErrorContext traces.
 
 set -o errexit -o noclobber -o nounset -o pipefail
 shopt -s failglob inherit_errexit
@@ -20,6 +23,14 @@ cd "$DIR"/modules
 pass=0
 fail=0
 
+if [[ -z "${DUMP_TRACES:-}" ]]; then
+    dump_traces() { :; }
+else
+    dump_traces() {
+        echo "$@"
+    }
+fi
+
 # loc
 #   prints the location of the call of to the function that calls it
 # loc n
@@ -96,6 +107,7 @@ checkConfigError() {
     else
         if echo "$err" | grep -zP --silent "$errorContains" ; then
             ((++pass))
+            dump_traces "$err"
         else
             logStartFailure
             echo "ACTUAL:"
@@ -128,6 +140,7 @@ checkConfigNotError() {
             logEndFailure
         else
             ((++pass))
+            dump_traces "$err"
         fi
     fi
 }
