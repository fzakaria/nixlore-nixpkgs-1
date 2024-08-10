From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.cli: Add `escapeBashArg{,s}`
Date: Sat, 10 Aug 2024 18:17:46 +0000
Message-ID: <333744.patch.c10e3fcb3c68@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744/commits/c10e3fcb3c68745ecea66c13cfd9d57685823ce9
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These utilities are like `escapeShellArg{,s}` except that they will
leave the string undisturbed if it doesn't need to be quoted (because
it doesn't have any special characters).  This can help generate
nicer-looking command lines.
---
 lib/default.nix    |  2 +-
 lib/strings.nix    | 61 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 25 +++++++++++++++++++
 3 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..1db6e5c45bbf 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -103,7 +103,7 @@ let
       concatImapStringsSep concatLines makeSearchPath makeSearchPathOutput
       makeLibraryPath makeIncludePath makeBinPath optionalString
       hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
-      escapeShellArg escapeShellArgs
+      escapeBashArg escapeBashArgs escapeShellArg escapeShellArgs
       isStorePath isStringLike
       isValidPosixName toShellVar toShellVars trim trimWith
       escapeRegex escapeURL escapeXML replaceChars lowerChars
diff --git a/lib/strings.nix b/lib/strings.nix
index aafbdffaa7bc..d658e49144bb 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1080,6 +1080,67 @@ rec {
   */
   escapeShellArgs = concatMapStringsSep " " escapeShellArg;
 
+  /**
+    This is like `escapeShellArg` except it won't quote the argument if not
+    necessary.
+
+    # Inputs
+
+    `string`
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    escapeBashArg :: string -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.escapeBashArg` usage example
+
+    ```nix
+    escapeBashArg "foo'bar"
+    => "'foo'\\''bar'"
+    escapeBashArg "foobar"
+    => "foobar"
+    ```
+
+    :::
+  */
+  escapeBashArg = arg:
+    if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" arg == null
+    then arg
+    else escapeShellArg arg;
+
+  /**
+    This is like `escapeShellArg` except it won't quote the arguments if not
+    necessary.
+
+    # Inputs
+
+    `args`
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    escapeBashArgs :: [string] -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.escapeBashArgs` usage example
+
+    ```nix
+    escapeBashArgs ["one" "two three" "four'five"]
+    => "one 'two three' 'four'\\''five'"
+    ```
+
+    :::
+  */
+  escapeBashArgs = concatMapStringsSep " " escapeBashArg;
+
   /**
     Test whether the given `name` is a valid POSIX shell variable name.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d59f5586b82d..aaf8ef64b833 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -470,6 +470,31 @@ runTests {
     expected = [ "A" "B" ];
   };
 
+  testEscapeShellArg = {
+    expr = strings.escapeShellArg "esc'ape\nme";
+    expected = "'esc'\\''ape\nme'";
+  };
+
+  testEscapeShellArgs = {
+    expr = strings.escapeShellArgs ["one" "two three" "four'five"];
+    expected = "'one' 'two three' 'four'\\''five'";
+  };
+
+  testEscapeBashArgQuote = {
+    expr = strings.escapeBashArg "foo'bar";
+    expected = "'foo'\\''bar'";
+  };
+
+  testEscapeBashArgPlain = {
+    expr = strings.escapeBashArg "foobar";
+    expected = "foobar";
+  };
+
+  testEscapeBashArgs = {
+    expr = strings.escapeBashArgs ["one" "two three" "four'five"];
+    expected = "one 'two three' 'four'\\''five'";
+  };
+
   testSplitStringsDerivation = {
     expr = take 3  (strings.splitString "/" (derivation {
       name = "name";
