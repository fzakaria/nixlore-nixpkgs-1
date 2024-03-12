From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.options.filterOptions
Date: Tue, 12 Mar 2024 14:53:31 +0000
Message-ID: <295337.patch.adc61bd37010@nixpkgs.nixlore.dev>
In-Reply-To: <295337@nixpkgs.nixlore.dev>
References: <295337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295337/commits/adc61bd37010ae564a592f39f77a8edc76c171a1
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samyak S Sarnayak <samyak201@gmail.com>
---
 lib/default.nix    |  2 +-
 lib/options.nix    | 61 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 49 +++++++++++++++++++++++++++++++++++++
 3 files changed, 111 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 668c29640f9f..d8864b447a4c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -145,7 +145,7 @@ let
       scrubOptionValue literalExpression literalExample
       showOption showOptionWithDefLocs showFiles
       unknownModule mkOption mkPackageOption mkPackageOptionMD
-      mdDoc literalMD;
+      mdDoc literalMD filterOptions;
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
       isOptionType mkOptionType;
     inherit (self.asserts)
diff --git a/lib/options.nix b/lib/options.nix
index 0d1d90efe217..31d84302ff6f 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -27,6 +27,7 @@ let
     ;
   inherit (lib.attrsets)
     attrByPath
+    concatMapAttrs
     optionalAttrs
     ;
   inherit (lib.strings)
@@ -466,6 +467,66 @@ rec {
       ${concatMapStringsSep "\n" (defFile: "  - ${defFile}") opt.files}
     '';
 
+  /* Filters an option tree, such that the returned tree only contains the options for which the callback returns `true`.
+
+  Arguments passed to the callback are:
+
+  * The option path, as a list of strings representing the attribute names.
+  * The option declaration at that path.
+
+  Non-attrset values pass through unchanged.
+  It is not possible to prune entire branches of the option tree in one go, as the callback is only invoked for each option (leaf).
+
+
+    Type
+
+    ```
+    filterOptions :: (List String -> Option -> Bool) -> Options -> Options
+    ```
+
+
+    Example
+
+    :::{.example}
+    ## `filterOptions` usage example
+
+
+    ```nix
+    filterOptions
+      (path: option: option.description == "a" || elem "c" path)
+      {
+        a = mkOption { description = "a"; };
+        b = mkOption { description = "b"; };
+        c = mkOption { description = "foo"; };
+      }
+    => {
+        a = mkOption { description = "a"; };
+        c = mkOption { description = "foo"; };
+      }
+    ```
+
+    :::  */
+  filterOptions = predicate: options: let
+    recurse = path: options:
+      concatMapAttrs
+      (
+        name: value: let
+          newPath = path ++ [name];
+        in
+          if isAttrs value then
+            if isOption value then
+              if predicate newPath value then {${name} = value;}
+              else {}
+            else # attrs, not option
+              let branch = recurse newPath value;
+              in if branch == {} then {} else {${name} = branch;}
+          else # not attrs
+            {${name} = value;}
+      )
+      options;
+  in
+    recurse [] options;
+
   unknownModule = "<unknown-file>";
 
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 98d1f4e71c48..860133d7e47b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2154,4 +2154,53 @@ runTests {
     };
     expected = "c";
   };
+
+  testFilterOptionsEmpty = {
+    expr = filterOptions (p: o: true) {};
+    expected = {};
+  };
+
+  testFilterOptionsNoFilter = {
+    expr = filterOptions (p: o: true) {foo-1 = mkOption {};};
+    expected = {foo-1 = mkOption {};};
+  };
+
+  testFilterOptionsFilter = {
+    expr = filterOptions (p: o: hasPrefix "foo-" o.description) {
+      foo-1 = mkOption {description = "foo-1";};
+      bar-1 = mkOption {description = "bar-1";};
+    };
+    expected = {
+      foo-1 = mkOption {description = "foo-1";};
+    };
+  };
+
+  testFilterOptionsFilterDeep = {
+    expr = filterOptions (p: o: o.description == "foo") {
+      nested.foo = mkOption {description = "foo";};
+      nested.bar = mkOption {description = "bar";};
+    };
+    expected.nested.foo = mkOption {description = "foo";};
+  };
+
+  testFilterOptionsFilterPath = {
+    expr = filterOptions (p: o: elem "foo" p) {
+      nested.foo = mkOption {};
+      nested.bar = mkOption {};
+    };
+    expected.nested.foo = mkOption {};
+  };
+
+  testFilterOptionsNoEmptyBranches = {
+    expr = filterOptions (p: o: elem "foo" p) {
+      foo.a = mkOption {};
+      bar.a = mkOption {};
+    };
+    expected.foo.a = mkOption {};
+  };
+
+  testFilterOptionsNonAttrsetValuesPassthrough = {
+    expr = filterOptions (p: o: false) { a = []; };
+    expected.a = [];
+  };
 }
