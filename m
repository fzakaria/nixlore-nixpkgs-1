From: "Konrad Stepniak" <me@th7nder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Parse flags properly
Date: Wed, 05 Feb 2025 12:35:17 +0000
Message-ID: <379593.patch.47131bd1f1c4@nixpkgs.nixlore.dev>
In-Reply-To: <379593@nixpkgs.nixlore.dev>
References: <379593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379593/commits/47131bd1f1c46d16c6e673555b3a5a47f34e6169
X-GitHub-Login: th7nder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cc-wrapper/add-clang-cc-cflags-before.sh  | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index ae0437b847cb..039263e9aaca 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -1,12 +1,23 @@
 needsTarget=true
 targetValue=""
 
-for p in "${params[@]}"; do
+declare -i n=0
+nParams=${#params[@]}
+while (("$n" < "$nParams")); do
+    p=${params[n]}
+    v=${params[n + 1]:-} # handle `p` being last one
+    n+=1
+
     case "$p" in
     -target)
+        if [ -z "$v" ]; then
+            echo "Error: -target requires an argument" >&2
+            exit 1
+        fi
         needsTarget=false
-        targetValue=$2
-        shift 2
+        targetValue=$v
+        # skip parsing the value of -target
+        n+=1
         ;;
     --target=*)
         needsTarget=false
@@ -16,7 +27,7 @@ for p in "${params[@]}"; do
 done
 
 if ! $needsTarget && [[ "$targetValue" != "@defaultTarget@" ]]; then
-    echo "Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
+    echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
 fi
 
 if $needsTarget && [[ $0 != *cpp ]]; then
