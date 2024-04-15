From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets.matchAttrTag: init
Date: Mon, 15 Apr 2024 17:18:17 +0000
Message-ID: <304328.patch.c130626a32e1@nixpkgs.nixlore.dev>
In-Reply-To: <304328@nixpkgs.nixlore.dev>
References: <304328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304328/commits/c130626a32e189175d27cee48a9bf164d44c9bc9
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 71 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 32 +++++++++++++++++++++
 3 files changed, 104 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 49d311ed37b3..acc4d806cd66 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -5,6 +5,8 @@
 
 let
   inherit (builtins) head length;
+  inherit (lib.asserts) assertMsg;
+  inherit (lib.generators) toPretty;
   inherit (lib.trivial) mergeAttrs warn;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
   inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl;
@@ -1726,6 +1728,75 @@ rec {
     if path == [] then "<root attribute path>"
     else concatMapStringsSep "." escapeNixIdentifier path;
 
+  /**
+    Turns a list of strings into a human-readable description of those
+    strings represented as an attribute path. The result of this function is
+    not intended to be machine-readable.
+    Create a new attribute set with `value` set at the nested attribute location specified in `attrPath`.
+
+    # Inputs
+
+    `context` (String)
+
+    : The error context in case a tag doesn't have a handler or the value is not valid.
+
+    `value` (AttrsOf Any)
+
+    : The value to match.
+
+    `handlers` (AttrsOf (Any -> Any))
+
+    : An attribute set containing a handler function for each case.
+
+    # Type
+
+    ```
+    matchAttrTag :: String -> AttrsOf Any -> AttrsOf (Any -> Any) -> Any
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.matchAttrTag` usage example
+
+    ```nix
+    matchAttrTag "test" { n = 10; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+    => "It's the number 10"
+
+    matchAttrTag "test" { s = "Paul"; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+    => "It's the string Paul"
+
+    matchAttrTag "test" { unknown = null; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+    => error: test: No handler for tag "unknown"
+
+    matchAttrTag "test" { n = 10; s = "Paul"; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+    => error: test: Value has not exactly one tag: [ "n" "s" ]
+    ```
+
+    :::
+  */
+  matchAttrTag =
+    context: value: handlers:
+    let
+      tagList = attrNames value;
+      # `lib.types.attrTag` guarantees that the resulting value only has exactly one key
+      tag = head tagList;
+      handler = handlers.${tag} or (throw "${context}: No handler for tag \"${tag}\"");
+    in
+    assert assertMsg (length tagList == 1)
+      "${context}: Value has not exactly one tag: ${toPretty { multiline = false; } tagList}";
+    handler value.${tag};
 
   /**
     Get a package output.
diff --git a/lib/default.nix b/lib/default.nix
index 21e4bab2b942..6481c5ef5bf3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -84,7 +84,7 @@ let
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
-      recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput
+      recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath matchAttrTag getOutput
       getBin getLib getDev getMan chooseDevOutputs zipWithNames zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProductOfSets
       updateManyAttrsByPath;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index accceb4ddf9c..76024940108d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -72,6 +72,7 @@ let
     makeOverridable
     mapAttrs
     matchAttrs
+    matchAttrTag
     mergeAttrs
     meta
     mkOption
@@ -1108,6 +1109,37 @@ runTests {
     attrsToList { someFunc= a: a + 1;}
   );
 
+  testMatchAttrTagExample1 = {
+    expr = matchAttrTag "test" { n = 10; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    };
+    expected = "It's the number 10";
+  };
+
+  testMatchAttrTagExample2 = {
+    expr = matchAttrTag "test" { s = "Paul"; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    };
+    expected = "It's the string Paul";
+  };
+
+  testMatchAttrTagExample3 = testingThrow (
+    matchAttrTag "test" { unknown = null; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+  );
+
+  testMatchAttrTagExample4 = testingThrow (
+    matchAttrTag "test" { n = 10; s = "Paul"; } {
+      n = number: "It's the number ${toString number}";
+      s = str: "It's the string ${str}";
+    }
+  );
+
+
 # GENERATORS
 # these tests assume attributes are converted to lists
 # in alphabetical order
