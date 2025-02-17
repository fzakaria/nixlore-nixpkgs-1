From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: mergeDefinitions; accept type error messages
Date: Mon, 17 Feb 2025 03:52:29 +0000
Message-ID: <382736.patch.41f3d012c17d@nixpkgs.nixlore.dev>
In-Reply-To: <382736@nixpkgs.nixlore.dev>
References: <382736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382736/commits/41f3d012c17dce740e1855f6fc250193fa46df9f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 ++++++++---
 lib/options.nix |  7 +++++--
 lib/types.nix   | 33 ++++++++++++++++++++++++++++++++-
 3 files changed, 45 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 4d2d8e0b08b6..0e23abe05484 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -53,6 +53,7 @@ let
     isOption
     mkOption
     showDefs
+    showDefsWith
     showFiles
     showOption
     unknownModule
@@ -887,9 +888,13 @@ let
     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
     mergedValue =
       if isDefined then
-        if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
-        else let allInvalid = filter (def: ! type.check def.value) defsFinal;
-        in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
+        # check returns either true or isTypeError def.value = false
+        if all (def: let checkRes = type.check def.value; in types.isTypeError checkRes == false && checkRes) defsFinal then type.merge loc defsFinal
+        else let allInvalid = filter (def: let checkRes = type.check def.value; in types.isTypeError checkRes || ! checkRes ) defsFinal;
+        in throw ''A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefsWith {
+          defs = allInvalid;
+          getMsg = def: let check = (type.check def.value); in if types.isTypeError check then check.msg else "";
+        }}''
       else
         # (nixos-option detects this specific error message and gives it special
         # handling.  If changed here, please change it there too.)
diff --git a/lib/options.nix b/lib/options.nix
index fe665040ad03..a1b3082ac773 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -606,7 +606,7 @@ rec {
     in (concatStringsSep ".") (map escapeOptionPart parts);
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
 
-  showDefs = defs: concatMapStrings (def:
+  showDefsWith = {defs, getMsg ? _: "" }: concatMapStrings (def:
     let
       # Pretty print the value for display, if successful
       prettyEval = builtins.tryEval
@@ -616,15 +616,18 @@ rec {
       lines = filter (v: ! isList v) (builtins.split "\n" prettyEval.value);
       # Only display the first 5 lines, and indent them for better visibility
       value = concatStringsSep "\n    " (take 5 lines ++ optional (length lines > 5) "...");
+      msg = getMsg def;
       result =
         # Don't print any value if evaluating the value strictly fails
         if ! prettyEval.success then ""
         # Put it on a new line if it consists of multiple
         else if length lines > 1 then ":\n    " + value
         else ": " + value;
-    in "\n- In `${def.file}'${result}"
+    in "\n- In `${def.file}'${result} - ${msg}"
   ) defs;
 
+  showDefs = defs: showDefsWith { inherit defs; };
+
   /**
     Pretty prints all option definition locations
 
diff --git a/lib/types.nix b/lib/types.nix
index 07d8a28d1394..73c60862b6dc 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -260,6 +260,13 @@ rec {
   # nixos/doc/manual/development/option-types.section.md!
   types = rec {
 
+    mkTypeError = {
+      msg,
+    }@error: setType "option-type-error" error;
+
+    isTypeError = isType "option-type-error";
+
+
     raw = mkOptionType {
       name = "raw";
       description = "raw value";
@@ -604,8 +611,32 @@ rec {
               else
                 isString x # Do not allow a true path, which could be copied to the store later on.
             );
+            checks = [
+              {
+                msg = "inStore";
+                value = inStore;
+                expected = isInStore;
+              }
+              {
+                msg = "absolute";
+                value = absolute;
+                expected = isAbsolute;
+              }
+              {
+                msg = "expected type: " + (if inStore == null || inStore then "stringLike" else "string") + " but got: " + builtins.typeOf x;
+                value = isExpectedType;
+                expected = true;
+              }
+            ];
+
+            result = isExpectedType && (inStore == null || inStore == isInStore) && (absolute == null || absolute == isAbsolute);
           in
-            isExpectedType && (inStore == null || inStore == isInStore) && (absolute == null || absolute == isAbsolute);
+            if result then result else
+            mkTypeError {
+              msg = builtins.foldl' (
+                res: check: if check.value != check.expected then res + "\n" + check.msg else res
+              ) " " checks;
+            };
           };
 
     listOf = elemType: mkOptionType rec {
