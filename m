From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings.escapeGlob: init
Date: Mon, 23 Dec 2024 00:23:57 +0000
Message-ID: <367502.patch.43ace00b4e60@nixpkgs.nixlore.dev>
In-Reply-To: <367502@nixpkgs.nixlore.dev>
References: <367502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367502/commits/43ace00b4e60385d7c1435f231a076a52470b562
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Nixpkgs library function to obtain literal matches when globbing.
---
 lib/default.nix    |  2 +-
 lib/strings.nix    | 32 ++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 18 ++++++++++++++++++
 3 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 4345c48f3bc4..36ea1f6797bc 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -107,7 +107,7 @@ let
       escapeShellArg escapeShellArgs
       isStorePath isStringLike
       isValidPosixName toShellVar toShellVars trim trimWith
-      escapeRegex escapeURL escapeXML replaceChars lowerChars
+      escapeRegex escapeGlob escapeURL escapeXML replaceChars lowerChars
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast
       getName getVersion match split
diff --git a/lib/strings.nix b/lib/strings.nix
index 5ea86e0d7e07..16fcbd5f991a 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1063,6 +1063,38 @@ rec {
   in
     replaceStrings (builtins.attrNames toEscape) (lib.mapAttrsToList (_: c: "%${fixedWidthString 2 "0" (lib.toHexString c)}") toEscape);
 
+  /**
+    Return a glob string that matches exactly the input string with minimal modification.
+
+    It utilize the `[<char>]` glob syntax which exactly matches `<char>`,
+    and supports both Unix-like globbing and Bash Extended Globbing.
+
+    # Inputs
+
+    `string`
+    : Input string, which the output glob exactly matches.
+
+    # Type
+
+    ```
+    escapeGlob :: string -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.escapeGlob` usage example
+    ```nix-repl
+    lib.escapeGlob "Can you *hear* me?.txt"
+    => "Can you [*]hear[*] me[?].txt"
+    lib.escapeGlob "@(hi|hello)"
+    => "[@](hi|hello)"
+    lib.escapeGlob "alice@example.com"
+    => "alice@example.com"
+    ```
+    :::
+  */
+  escapeGlob = replaceStrings [ "*" "?" "[" "]" "+(" "@(" "!(" ] [ "[*]" "[?]" "[[]" "[]]" "[+](" "[@](" "[!](" ];
+
   /**
     Quote `string` to be used safely within the Bourne shell if it has any
     special characters.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 62f231cc51fd..30f4173d69d1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -474,6 +474,24 @@ runTests {
     expected = [ "A" "B" ];
   };
 
+  testEscapeGlobEmpty = {
+    expr = strings.escapeGlob "";
+    expected = "";
+  };
+
+  testEscapeGlobExamples = {
+    expr = map strings.escapeGlob [
+      "Can you *hear* me?.txt"
+      "@(hi|hello)"
+      "alice@example.com"
+    ];
+    expected = [
+      "Can you [*]hear[*] me[?].txt"
+      "[@](hi|hello)"
+      "alice@example.com"
+    ];
+  };
+
   testEscapeShellArg = {
     expr = strings.escapeShellArg "esc'ape\nme";
     expected = "'esc'\\''ape\nme'";
