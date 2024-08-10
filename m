From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Unify `escapeBashArg` and `escapeShellArg`
Date: Sat, 10 Aug 2024 18:17:47 +0000
Message-ID: <333744.patch.5425adb36c96@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744/commits/5425adb36c96797549920d1f31e087bfe306571c
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @infinisil
---
 lib/strings.nix    | 77 ++++++++--------------------------------------
 lib/tests/misc.nix | 23 +++-----------
 2 files changed, 16 insertions(+), 84 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d658e49144bb..5c60464d5555 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1026,7 +1026,8 @@ rec {
     replaceStrings (builtins.attrNames toEscape) (lib.mapAttrsToList (_: c: "%${fixedWidthString 2 "0" (lib.toHexString c)}") toEscape);
 
   /**
-    Quote `string` to be used safely within the Bourne shell.
+    Quote `string` to be used safely within the Bourne shell if it has any
+    special characters.
 
 
     # Inputs
@@ -1051,10 +1052,17 @@ rec {
 
     :::
   */
-  escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
+  escapeShellArg = arg:
+    let
+      string = toString arg;
+    in
+      if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" string == null
+      then string
+      else "'${replaceStrings ["'"] ["'\\''"] string}'";
 
   /**
-    Quote all arguments to be safely passed to the Bourne shell.
+    Quote all arguments that have special characters to be safely passed to the
+    Bourne shell.
 
     # Inputs
 
@@ -1073,73 +1081,12 @@ rec {
 
     ```nix
     escapeShellArgs ["one" "two three" "four'five"]
-    => "'one' 'two three' 'four'\\''five'"
-    ```
-
-    :::
-  */
-  escapeShellArgs = concatMapStringsSep " " escapeShellArg;
-
-  /**
-    This is like `escapeShellArg` except it won't quote the argument if not
-    necessary.
-
-    # Inputs
-
-    `string`
-    : 1\. Function argument
-
-    # Type
-
-    ```
-    escapeBashArg :: string -> string
-    ```
-
-    # Examples
-    :::{.example}
-    ## `lib.strings.escapeBashArg` usage example
-
-    ```nix
-    escapeBashArg "foo'bar"
-    => "'foo'\\''bar'"
-    escapeBashArg "foobar"
-    => "foobar"
-    ```
-
-    :::
-  */
-  escapeBashArg = arg:
-    if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" arg == null
-    then arg
-    else escapeShellArg arg;
-
-  /**
-    This is like `escapeShellArg` except it won't quote the arguments if not
-    necessary.
-
-    # Inputs
-
-    `args`
-    : 1\. Function argument
-
-    # Type
-
-    ```
-    escapeBashArgs :: [string] -> string
-    ```
-
-    # Examples
-    :::{.example}
-    ## `lib.strings.escapeBashArgs` usage example
-
-    ```nix
-    escapeBashArgs ["one" "two three" "four'five"]
     => "one 'two three' 'four'\\''five'"
     ```
 
     :::
   */
-  escapeBashArgs = concatMapStringsSep " " escapeBashArg;
+  escapeShellArgs = concatMapStringsSep " " escapeShellArg;
 
   /**
     Test whether the given `name` is a valid POSIX shell variable name.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index aaf8ef64b833..0375235e254a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -477,21 +477,6 @@ runTests {
 
   testEscapeShellArgs = {
     expr = strings.escapeShellArgs ["one" "two three" "four'five"];
-    expected = "'one' 'two three' 'four'\\''five'";
-  };
-
-  testEscapeBashArgQuote = {
-    expr = strings.escapeBashArg "foo'bar";
-    expected = "'foo'\\''bar'";
-  };
-
-  testEscapeBashArgPlain = {
-    expr = strings.escapeBashArg "foobar";
-    expected = "foobar";
-  };
-
-  testEscapeBashArgs = {
-    expr = strings.escapeBashArgs ["one" "two three" "four'five"];
     expected = "one 'two three' 'four'\\''five'";
   };
 
@@ -594,12 +579,12 @@ runTests {
     '';
     expected = ''
       STRing01='just a '\'''string'\''''
-      declare -a _array_=('with' 'more strings')
+      declare -a _array_=(with 'more strings')
       declare -A assoc=(['with some']='strings
       possibly newlines
       ')
-      drv='/drv'
-      path='/path'
+      drv=/drv
+      path=/path
       stringable='hello toString'
     '';
   };
@@ -1779,7 +1764,7 @@ runTests {
       verbose = true;
     };
 
-    expected = "'-X' 'PUT' '--data' '{\"id\":0}' '--retry' '3' '--url' 'https://example.com/foo' '--url' 'https://example.com/bar' '--verbose'";
+    expected = "-X PUT --data '{\"id\":0}' --retry 3 --url https://example.com/foo --url https://example.com/bar --verbose";
   };
 
   testSanitizeDerivationNameLeadingDots = testSanitizeDerivationName {
