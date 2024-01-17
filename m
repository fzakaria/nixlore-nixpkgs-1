From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.derivationOf: init
Date: Wed, 17 Jan 2024 12:15:18 +0000
Message-ID: <281536.patch.f9eea5e76a4a@nixpkgs.nixlore.dev>
In-Reply-To: <281536@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536/commits/f9eea5e76a4abcd42510e9e85907993789fb7c17
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  2 +-
 lib/strings.nix    | 75 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 57 +++++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index f6c94ae91634..4a9f677430bd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -95,7 +95,7 @@ let
       drop sublist last init crossLists unique allUnique intersectLists
       subtractLists mutuallyExclusive groupBy groupBy';
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
-      intersperse concatStringsSep concatMapStringsSep
+      derivationOf intersperse concatStringsSep concatMapStringsSep
       concatImapStringsSep concatLines makeSearchPath makeSearchPathOutput
       makeLibraryPath makeBinPath optionalString
       hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
diff --git a/lib/strings.nix b/lib/strings.nix
index 49654d8abaa7..9d6728e237c9 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -6,8 +6,43 @@ let
 
   inherit (lib.trivial) warnIf;
 
+  inherit (lib)
+    attrNames
+    attrsToList
+    concatMap
+    isDerivation
+    mapAttrsToList
+    optional
+    throwIf
+    ;
+  inherit (lib.strings)
+    concatStringsSep
+    hasPrefix
+    hasSuffix
+    ;
+
 asciiTable = import ./ascii-table.nix;
 
+  showContextItemList = context:
+    concatStringsSep
+      "\n"
+      (concatMap
+        ({ path, items }:
+          optional (items?allOutputs) "  - ${path} as derivation and closure including closure outputs"
+          ++ map (outName: "  - ${path}^${outName}") items.outputs or []
+          ++ optional (items?path)
+              (if hasSuffix ".drv" path
+                then "  - ${path} as derivation file and closure"
+                else "  - ${path} as store path closure")
+        )
+        (mapAttrsToList (k: v: { path = k; items = v; }) context)
+      );
+  countPathsInContextGroup = v:
+    (if v?outputs
+    then length v.outputs
+    else 0)
+    + (if v?path then 1 else 0)
+    + (if v?allOutputs then 1 else 0);
 in
 
 rec {
@@ -1320,4 +1355,44 @@ rec {
         else if k == 2 then infixDifferAtMost2 ainfix binfix
         else levenshtein ainfix binfix <= k;
       in f;
+
+  /*
+    Return the derivation path that has the given path as an output.
+
+    Not all paths are constructed by derivations, so this function may throw.
+
+    Design note:
+    While this function is close to being the inverse of the RFC 92 `outputOf`
+    function, it does not return the output name. This is intentional, because
+    the output name *of a derivation* is not meant to carry meaning, unlike
+    the output *attribute* of a package. Hence, bundling the output name into
+    this return value would almost always be inconvenient.
+  */
+  derivationOf =
+    v:
+    let
+      outputString =
+        if isDerivation v
+        then "${v.outPath}"
+        else if isString v
+        then v
+        else if isPath v
+        then throw "derivationOf: The passed argument is a path value, and path values are not outputs, so we can't find the derivation that produced it."
+        else throw "derivationOf: Expected a string containing a derivation output, but got a ${typeOf v} instead.";
+      ctx = builtins.getContext outputString;
+      items = attrsToList ctx;
+      drv = (head items).name;
+      group = (head items).value;
+      drvAsSource = builtins.appendContext drv { ${drv} = { path = true; }; };
+    in
+      throwIf (! hasPrefix builtins.storeDir outputString)
+        "lib.derivationOf: To retrieve the derivation of an output, the passed string must reference a store path. The passed string does not reference a store path."
+      throwIf (length items != 1)
+        (if length items == 0
+         then "lib.derivationOf: To retrieve the derivation of an output, the passed string must reference a store path. The passed string does not reference any store path."
+         else "lib.derivationOf: To retrieve the derivation of an output, the passed string must only reference a single store path. The passed string appears to be constructed from multiple outputs. It refers to the following:\n" + showContextItemList ctx)
+      throwIf (countPathsInContextGroup group != 1)
+        "lib.derivationOf: To retrieve the derivation of an output, the passed string must only reference a single output, rather than multiple paths referring to the same derivation. The passed string references:\n${showContextItemList ctx}"
+      drvAsSource;
+
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 3059878ba069..bc588dc937ca 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -490,6 +490,63 @@ runTests {
     ( builtins.tryEval (toIntBase10 " foo00123 ") == { success = false; value = false; } )
   ];
 
+  # Manual tests for error messages:
+  # derivationOf "hi"
+  # derivationOf (hello.outPath + hello.drvPath + bind)
+  # derivationOf (bind + dig)     # These are outputs of the same drv. While not impossible to return something, this is almost certainly a mistake.
+  # derivationOf (hello.drvPath)  # Unless hello.outPath is an `outputOf` an output, it does not have a deriver.
+  testDerivationOf =
+    let
+      drv = derivation { name = "dummy"; builder = "x"; system = "x"; };
+      drvPathNoContext = builtins.unsafeDiscardStringContext drv.drvPath;
+      result = derivationOf drv;
+    in
+    {
+      expr = {
+        rawStr = builtins.unsafeDiscardStringContext result;
+        context = builtins.getContext result;
+      };
+      expected = {
+        rawStr = drvPathNoContext;
+        context.${drvPathNoContext} = { path = true; };
+      };
+    };
+
+  testDerivationOfSelectedOutput =
+    let
+      drv = derivation { name = "dummy"; builder = "x"; system = "x"; outputs = [ "foo" "bar" "baz" ]; };
+      drvPathNoContext = builtins.unsafeDiscardStringContext drv.drvPath;
+      result = derivationOf drv.bar;
+    in
+    {
+      expr = {
+        rawStr = builtins.unsafeDiscardStringContext result;
+        context = builtins.getContext result;
+      };
+      expected = {
+        rawStr = drvPathNoContext;
+        context.${drvPathNoContext} = { path = true; };
+      };
+    };
+
+  testDerivationOfOutputPathString =
+    let
+      drv = derivation { name = "dummy"; builder = "x"; system = "x"; };
+      drvPathNoContext = builtins.unsafeDiscardStringContext drv.drvPath;
+      outString = "${drv}";
+      result = derivationOf outString;
+    in
+    {
+      expr = {
+        rawStr = builtins.unsafeDiscardStringContext result;
+        context = builtins.getContext result;
+      };
+      expected = {
+        rawStr = drvPathNoContext;
+        context.${drvPathNoContext} = { path = true; };
+      };
+    };
+
 # LISTS
 
   testFilter = {
