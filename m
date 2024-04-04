From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: add addFlagTo function to add flags to a variable without creating duplicates
Date: Thu, 04 Apr 2024 20:10:10 +0000
Message-ID: <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634/commits/0671103759a4d7eeb935c0830dd688ffcd7ead6d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh |  29 ++++++++++
 pkgs/test/stdenv/default.nix | 101 +++++++++++++++++++++++++++++++++++
 2 files changed, 130 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2a6d38ddbeb9..5730e24cdabc 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -334,6 +334,35 @@ appendToVar() {
     fi
 }
 
+# Add flag to a given variable if the variable does not yet contain the flag.
+# The variable to add to can be either an array or a string.
+# Usage: addFlagTo NIX_CFLAGS_COMPILE "-Wblabla"
+#        addFlagTo NIX_CFLAGS_COMPILE "-isystem foobar"
+#        addFlagTo NIX_CFLAGS_COMPILE "--foo=\"bar baz\""
+addFlagTo() {
+    local varname="$1"
+    # Use a different name as in appendToVar to avoid a name clash
+    local -n _nameref="$1"
+
+        # check if variable already exist and if it does then do extra checks
+    if declare -p "$1" 2> /dev/null | grep -q '^'; then
+        type="$(declare -p "$1")"
+        if [[ "$type" =~ "declare -A" ]]; then
+            echo "addFlagTo(): ERROR: trying to use addFlagTo on an associative array." >&2
+            return 1
+        fi
+    fi
+
+    shift
+
+    # If the variable already contains the flag, we don't add it again
+    if [[ "${_nameref[*]}" =~ ^(.* )*"${*}"( .*)*$ ]]; then
+        echo "${_nameref}"
+    else
+        appendToVar "${varname}" "${@}"
+    fi
+}
+
 # Accumulate into `flagsArray` the flags from the named variables.
 #
 # If __structuredAttrs, the variables are all treated as arrays
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index 00f1ce90ef3a..0029b2066924 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -96,6 +96,68 @@ let
         '';
       } // extraAttrs);
 
+  testAddFlagsTo = { name, stdenv', extraAttrs ? { } }:
+    stdenv'.mkDerivation
+      ({
+        inherit name;
+        env = {
+          string = "qux";
+        };
+
+        passAsFile = [ "buildCommand" ] ++ lib.optionals (extraAttrs ? extraTest) [ "extraTest" ];
+        buildCommand = ''
+          declare -p string
+          addFlagTo string hello
+          expected="qux hello"
+          [[ "$string" = "$expected" ]] || (echo "'\$string' was not '$expected', got '$string'" && false)
+          addFlagTo string foo
+          addFlagTo string hello
+          addFlagTo string bar
+          addFlagTo string "baz"
+          # Add the same flags again, to test that they don't get added twice
+          addFlagTo string foo
+          addFlagTo string hello
+          # Add a flag with quotes and containing some other flags as a substring
+          addFlagTo string --say=\"hello world\"
+          # And make sure it doesn't get added twice
+          addFlagTo string --say=\"hello world\"
+          expected="qux hello foo bar baz --say=\"hello world\""
+          [[ "$string" = "$expected" ]] \
+            || (echo "'\$string' was not '$expected', got '$string'" && false)
+          addFlagTo string "-bar baz"
+          addFlagTo string "-bar baz"
+          expected="qux hello foo bar baz --say=\"hello world\" -bar baz"
+          [[ "$string" = "$expected" ]] \
+            || (echo "'\$string' was not '$expected', got '$string'" && false)
+
+          # Check that we handle word boundaries correctly
+          string=""
+          addFlagTo string --foo-bar
+          addFlagTo string bar
+          expected=" --foo-bar bar"
+          [[ "$string" = "$expected" ]] \
+            || (echo "'\$string' was not '$expected', got '$string'" && false)
+
+          declare -A associativeArray=(["X"]="Y")
+          [[ $(addFlagTo associativeArray "fail" 2>&1) =~ "trying to use" ]] || (echo "addFlagTo did not catch prepending associativeArray" && false)
+
+          # test appending to a unset variable
+          addFlagTo nonExistent created hello
+          typeset -p nonExistent
+          if [[ -n $__structuredAttrs ]]; then
+            expected="created hello"
+            [[ "''${nonExistent[*]}" == "$expected" ]] || (echo "'\$nonExistent' was not '$expected', got '''''${nonExistent[*]}'" && false)
+          else
+            expected=" created hello"
+            [[ "$nonExistent" == "$expected" ]] || (echo "'\$nonExistent' was not '$expected', got '$nonExistent'" && false)
+          fi
+
+          eval "$extraTest"
+
+          touch $out
+        '';
+      } // extraAttrs);
+
 in
 
 {
@@ -196,6 +258,11 @@ in
     stdenv' = bootStdenv;
   };
 
+  test-add-flags-to = testAddFlagsTo {
+    name = "test-add-flags-to";
+    stdenv' = bootStdenv;
+  };
+
   test-structured-env-attrset = testEnvAttrset {
     name = "test-structured-env-attrset";
     stdenv' = bootStdenv;
@@ -255,6 +322,40 @@ in
       };
     };
 
+    test-add-flags-to = testAddFlagsTo {
+      name = "test-add-flags-to";
+      stdenv' = bootStdenvStructuredAttrsByDefault;
+      extraAttrs = {
+        # will be a bash indexed array in attrs.sh
+        # declare -a list=('a' 'b' )
+        # and a json array in attrs.json
+        # "list":["a","b"]
+        list = [ "a" "b" ];
+        extraTest = ''
+          declare -p list
+          addFlagTo list hello
+          declare -p list
+          addFlagTo list "\"--foo bar\""
+          addFlagTo list bar
+          # test that quoted strings work
+          addFlagTo list "world"
+          declare -p list
+
+          local -a expected=(
+            "a"
+            "b"
+            "hello"
+            "\"--foo bar\""
+            bar
+            "world"
+          )
+          for i in {-1..3}; do
+            [[ "''${list[$i]}" == "''${expected[$i]}" ]] || (echo "first element of '\$list' was not '''''${expected[$i]}, got '''''${list[$i]}'" && false)
+          done
+        '';
+      };
+    };
+
     test-golden-example-structuredAttrs =
       let
         goldenSh = earlyPkgs.writeText "goldenSh" ''
