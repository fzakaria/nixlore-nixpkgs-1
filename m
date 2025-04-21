From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeShellWrapper: --add-flag to match new makeBinaryWrapper --add-flag
Date: Mon, 21 Apr 2025 21:31:24 +0000
Message-ID: <400650.patch.884ab1627a67@nixpkgs.nixlore.dev>
In-Reply-To: <400650@nixpkgs.nixlore.dev>
References: <400650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400650/commits/884ab1627a674fcc6f74a3310615b3ed72989b2c
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also added its paired argument, --append-flag
---
 .../build-support/setup-hooks/make-wrapper.sh | 20 ++++++++--
 pkgs/test/make-wrapper/default.nix            | 39 ++++++++++++++++++-
 2 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index cba158bd31ea..7cefedc165ad 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -22,10 +22,14 @@ assertExecutable() {
 # --unset        VAR     : remove VAR from the environment
 # --chdir        DIR     : change working directory (use instead of --run "cd DIR")
 # --run          COMMAND : run command before the executable
-# --add-flags    ARGS    : prepend ARGS to the invocation of the executable
+# --add-flags    ARGS    : prepend ARGS to the invocation of the executable, to be split as if provided to a command
 #                          (that is, *before* any arguments passed on the command line)
-# --append-flags ARGS    : append ARGS to the invocation of the executable
+# --append-flags ARGS    : append ARGS to the invocation of the executable, to be split as if provided to a command
 #                          (that is, *after* any arguments passed on the command line)
+# --add-flag    ARG      : prepend ARG to the invocation of the executable, escaped as a single argument
+#                           (these are added before arguments provided to --add-flags)
+# --append-flag ARG      : append ARG to the invocation of the executable, escaped as a single argument
+#                           (these are added before arguments provided to --append-flags)
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
 # --suffix
@@ -39,7 +43,7 @@ makeShellWrapper() {
     local original="$1"
     local wrapper="$2"
     local params varName value command separator n fileNames
-    local argv0 flagsBefore flagsAfter flags
+    local argv0 flagsBefore flagsAfter flags flagAfter flagBefore
 
     assertExecutable "$original"
 
@@ -164,6 +168,14 @@ makeShellWrapper() {
                 contents="$(cat "$fileName")"
                 addValue "$p" "$varName" "$separator" "$contents"
             done
+        elif [[ "$p" == "--add-flag" ]]; then
+            flags="$(printf '%q' "${params[$((n + 1))]}")"
+            n=$((n + 1))
+            flagBefore="${flagBefore-} $flags"
+        elif [[ "$p" == "--append-flag" ]]; then
+            flags="$(printf '%q' "${params[$((n + 1))]}")"
+            n=$((n + 1))
+            flagAfter="${flagAfter-} $flags"
         elif [[ "$p" == "--add-flags" ]]; then
             flags="${params[$((n + 1))]}"
             n=$((n + 1))
@@ -187,7 +199,7 @@ makeShellWrapper() {
     done
 
     echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
-         "${flagsBefore-}" '"$@"' "${flagsAfter-}" >> "$wrapper"
+         "${flagBefore-}" "${flagsBefore-}" '"$@"' "${flagAfter-}" "${flagsAfter-}" >> "$wrapper"
 
     chmod +x "$wrapper"
 }
diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
index db54a01946a1..5d85fc23e4d8 100644
--- a/pkgs/test/make-wrapper/default.nix
+++ b/pkgs/test/make-wrapper/default.nix
@@ -46,6 +46,25 @@ let
         makeWrapper "${wrapped}" "$out/bin/${name}" ${lib.escapeShellArgs args}
       '';
 
+  mkArgTest =
+    cmd: toExpect:
+    let
+      args = lib.escapeShellArgs toExpect;
+    in
+    ''
+      output=( $(${cmd}) )
+      args=( ${args} )
+      if [[ "''${output[@]}" != "''${args[@]}" ]]; then
+        echo "test failed: the output of ${cmd} was "\'"''${output[@]}', expected '"${args}"'"
+        echo "the wrapper contents:"
+        for i in ${cmd}; do
+          if [[ $i =~ ^test- ]]; then
+            cat $(which $i)
+          fi
+        done
+        exit 1
+      fi
+    '';
   mkTest = cmd: toExpect: ''
     output="$(${cmd})"
     if [[ "$output" != '${toExpect}' ]]; then
@@ -122,6 +141,16 @@ runCommand "make-wrapper-test"
         ];
         wrapped = wrappedBinaryArgs;
       })
+      (mkWrapperBinary {
+        name = "test-arg";
+        args = [
+          "--add-flag"
+          "abc 'aaaaa' jkhhjk"
+          "--append-flag"
+          "xyz ggg"
+        ];
+        wrapped = wrappedBinaryArgs;
+      })
       (mkWrapperBinary {
         name = "test-prefix";
         args = [
@@ -225,7 +254,15 @@ runCommand "make-wrapper-test"
     + mkTest "VAR=foo test-unset" "VAR="
 
     # --add-flags and --append-flags work
-    + mkTest "test-args" "abc xyz"
+    + mkArgTest "test-args" [
+      "abc"
+      "xyz"
+    ]
+    # --add-flag and --append-flag work
+    + mkArgTest "test-arg" [
+      "abc 'aaaaa' jkhhjk"
+      "xyz ggg"
+    ]
     # given flags are kept
     + mkTest "test-args foo" "abc foo xyz"
 
