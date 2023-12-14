From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: refactor callPackage complexity into common let clause
Date: Thu, 14 Dec 2023 08:36:08 +0000
Message-ID: <274179.patch.86e75976bd73@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179/commits/86e75976bd7362ddf1e1386ee7b0d5fc9e5cbe08
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 116 ++++++++++++++++++++++--------------------
 1 file changed, 62 insertions(+), 54 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c233744e07ca..4a73f4c9a784 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -11,6 +11,67 @@ let
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
+  # Get a list of suggested argument names for a given missing one
+  getSuggestionsForArgs = args: arg: pipe args [
+    attrNames
+    # Only use ones that are at most 2 edits away. While mork would work,
+    # levenshteinAtMost is only fast for 2 or less.
+    (filter (levenshteinAtMost 2 arg))
+    # Put strings with shorter distance first
+    (sortOn (levenshtein arg))
+    # Only take the first couple results
+    (take 3)
+    # Quote all entries
+    (map (x: "\"" + x + "\""))
+  ];
+
+  # Render possible suggestions as a helpful message
+  prettySuggestions = suggestions:
+    if suggestions == [] then ""
+    else if length suggestions == 1 then ", did you mean ${elemAt suggestions 0}?"
+    else ", did you mean ${concatStringsSep ", " (lib.init suggestions)} or ${lib.last suggestions}?";
+
+  # Render error for mis-called function
+  errorForFnArgs = fn: possibilities: fargs: arg: let
+    loc = builtins.unsafeGetAttrPos arg fargs;
+    # loc' can be removed once lib/minver.nix is >2.3.4, since that includes
+    # https://github.com/NixOS/nix/pull/3468 which makes loc be non-null
+    loc' = if loc != null then loc.file + ":" + toString loc.line
+      else if ! isFunction fn then
+      toString fn + optionalString (pathIsDirectory fn) "/default.nix"
+      else "<unknown location>";
+  in "Function called without required argument \"${arg}\" at "
+    + "${loc'}${prettySuggestions (getSuggestionsForArgs possibilities arg)}";
+
+  # Call a function and auto-supply the arguments from an AttrSet of
+  # values. Allow for the expression to be a continuation (e.g. mkOverridable)
+  callFunctionWithContinuation = name: cont: autoArgs: fn: args:
+    let
+      f = if isFunction fn then fn else import fn;
+      fargs = functionArgs f;
+
+      # All arguments that will be passed to the function
+      # This includes automatic ones and ones passed explicitly
+      allArgs = intersectAttrs fargs autoArgs // args;
+
+      # a list of argument names that the function requires, but
+      # wouldn't be passed to it
+      missingArgs =
+        # Filter out arguments that have a default value
+        (filterAttrs (name: value: ! value)
+        # Filter out arguments that would be passed
+        (removeAttrs fargs (attrNames allArgs)));
+
+      # Partially apply potential arguments
+      errorForArg = errorForFnArgs fn (autoArgs // args) fargs;
+
+      # Only show the error for the first missing argument
+      error = errorForArg (head (attrNames missingArgs));
+
+    in if missingArgs == {}
+       then cont f allArgs
+       else throw "lib.customisation.${name}: ${error}";
+
 in
 rec {
 
@@ -150,60 +211,7 @@ rec {
     Type:
       callPackageWith :: AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a
   */
-  callPackageWith = autoArgs: fn: args:
-    let
-      f = if isFunction fn then fn else import fn;
-      fargs = functionArgs f;
-
-      # All arguments that will be passed to the function
-      # This includes automatic ones and ones passed explicitly
-      allArgs = intersectAttrs fargs autoArgs // args;
-
-      # a list of argument names that the function requires, but
-      # wouldn't be passed to it
-      missingArgs =
-        # Filter out arguments that have a default value
-        (filterAttrs (name: value: ! value)
-        # Filter out arguments that would be passed
-        (removeAttrs fargs (attrNames allArgs)));
-
-      # Get a list of suggested argument names for a given missing one
-      getSuggestions = arg: pipe (autoArgs // args) [
-        attrNames
-        # Only use ones that are at most 2 edits away. While mork would work,
-        # levenshteinAtMost is only fast for 2 or less.
-        (filter (levenshteinAtMost 2 arg))
-        # Put strings with shorter distance first
-        (sortOn (levenshtein arg))
-        # Only take the first couple results
-        (take 3)
-        # Quote all entries
-        (map (x: "\"" + x + "\""))
-      ];
-
-      prettySuggestions = suggestions:
-        if suggestions == [] then ""
-        else if length suggestions == 1 then ", did you mean ${elemAt suggestions 0}?"
-        else ", did you mean ${concatStringsSep ", " (lib.init suggestions)} or ${lib.last suggestions}?";
-
-      errorForArg = arg:
-        let
-          loc = builtins.unsafeGetAttrPos arg fargs;
-          # loc' can be removed once lib/minver.nix is >2.3.4, since that includes
-          # https://github.com/NixOS/nix/pull/3468 which makes loc be non-null
-          loc' = if loc != null then loc.file + ":" + toString loc.line
-            else if ! isFunction fn then
-              toString fn + optionalString (pathIsDirectory fn) "/default.nix"
-            else "<unknown location>";
-        in "Function called without required argument \"${arg}\" at "
-        + "${loc'}${prettySuggestions (getSuggestions arg)}";
-
-      # Only show the error for the first missing argument
-      error = errorForArg (head (attrNames missingArgs));
-
-    in if missingArgs == {}
-       then makeOverridable f allArgs
-       else throw "lib.customisation.callPackageWith: ${error}";
+  callPackageWith = callFunctionWithContinuation "callPackageWith" makeOverridable;
 
 
   /* Like callPackage, but for a function that returns an attribute
