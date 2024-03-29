From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/strings: add parseLinuxConfig
Date: Fri, 29 Mar 2024 08:04:38 +0000
Message-ID: <299926.patch.aeba52edc861@nixpkgs.nixlore.dev>
In-Reply-To: <299926@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926/commits/aeba52edc8619bf32a84b4a49594f5d84920a06f
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix    | 63 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 26 +++++++++++++++++++
 2 files changed, 89 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 32efc9bdb70e..923734783fee 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -35,6 +35,7 @@ rec {
     substring
     tail
     toJSON
+    tryEval
     typeOf
     unsafeDiscardStringContext
     ;
@@ -1149,6 +1150,68 @@ rec {
       in
         absolutePaths);
 
+  /*
+    Parse Linux Kernel Config text to an attribute set.
+    With `relaxed = true`, ill-formed lines will be skipped.
+
+    Example:
+      parseLinuxConfig {
+        configText = ''
+          # Kernel config
+          #
+
+          CONFIG_A=y
+          CONFIG_B=m
+          CONFIG_C="text"
+          CONFIG_D is not set
+        '';
+        relaxed = true;
+      }
+      => {
+        CONFIG_A = "y";
+        CONFIG_B = "m";
+        CONFIG_C = "text";
+      }
+  */
+  parseLinuxConfig = {
+    configText,
+    # skip ill-formed lines
+    relaxed ? false,
+  }:
+
+  let
+    inherit (lib) assertMsg nameValuePair listToAttrs;
+    rawLines = splitString "\n" configText;
+    nonEmptyLines = filter (line: line != "") rawLines;
+    configLines = filter (line: !(hasPrefix "#" line)) nonEmptyLines;
+    parseConfigLine =
+      line:
+      let
+        parsed = parseConfigLineUnquoted line;
+      in
+      parsed // { value = removeQuote parsed.value; };
+    parseConfigLineUnquoted =
+      line:
+      let
+        parsed = match "(CONFIG_[^=]+)=(.*)$" line;
+      in
+      assert assertMsg (parsed != null) "failed to parse kernel config line '${line}'";
+      nameValuePair (elemAt parsed 0) (elemAt parsed 1);
+    removeQuote =
+      value:
+      let
+        quoteMatch = match ''"(.*)"'' value;
+      in
+      if quoteMatch == null then value else elemAt quoteMatch 0;
+    tryParseConfigLine = line: tryEval (parseConfigLine line);
+  in
+  if relaxed then
+    listToAttrs (
+      map (result: result.value) (filter (result: result.success) (map tryParseConfigLine configLines))
+    )
+  else
+    listToAttrs (map parseConfigLine configLines);
+
   /* Read the contents of a file removing the trailing \n
 
      Type: fileContents :: path -> string
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6f1d9039db80..aa6845d79271 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -595,6 +595,32 @@ runTests {
     ( builtins.tryEval (toIntBase10 " foo00123 ") == { success = false; value = false; } )
   ];
 
+  testParseLinuxConfig = {
+    expr = strings.parseLinuxConfig {
+      configText = ''
+        # Kernel config
+        #
+
+        CONFIG_A=y
+        CONFIG_B=m
+        CONFIG_C="some text"
+        CONFIG_LONG_NAME=n
+        CONFIG_D is not set
+        KONFIG_E=y
+        # CONFIG_F=y
+        CONFIG_G=""
+      '';
+      relaxed = true;
+    };
+    expected = {
+      CONFIG_A = "y";
+      CONFIG_B = "m";
+      CONFIG_C = "some text";
+      CONFIG_LONG_NAME = "n";
+      CONFIG_G = "";
+    };
+  };
+
 # LISTS
 
   testFilter = {
