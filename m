From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: remove deprecated functions and attributes
Date: Wed, 26 Jun 2024 22:07:04 +0000
Message-ID: <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
In-Reply-To: <322755@nixpkgs.nixlore.dev>
References: <322755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322755/commits/a426ee8396fa711506df6719d72f26812aaf804c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix                              |  4 --
 lib/default.nix                               | 12 ++---
 lib/deprecated/misc.nix                       | 22 ----------
 lib/lists.nix                                 | 37 ----------------
 lib/modules.nix                               | 44 ++-----------------
 lib/options.nix                               |  2 -
 lib/strings.nix                               | 34 --------------
 lib/types.nix                                 |  9 ----
 nixos/modules/services/web-apps/dokuwiki.nix  |  2 +-
 .../services/web-apps/invoiceplane.nix        |  2 +-
 nixos/modules/services/web-apps/wordpress.nix |  2 +-
 11 files changed, 12 insertions(+), 158 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index c0ac6eeb41bc..9e6c66d658aa 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2026,10 +2026,6 @@ rec {
     in
       (x // y) // mask;
 
-  # DEPRECATED
-  zipWithNames = warn
-    "lib.zipWithNames is a deprecated alias of lib.zipAttrsWithNames." zipAttrsWithNames;
-
   # DEPRECATED
   zip = warn
     "lib.zip is a deprecated alias of lib.zipAttrsWith." zipAttrsWith;
diff --git a/lib/default.nix b/lib/default.nix
index 9c6f886c9ee4..01575dee49ee 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -84,14 +84,14 @@ let
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput
-      getBin getLib getDev getMan chooseDevOutputs zipWithNames zip
+      getBin getLib getDev getMan chooseDevOutputs zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProduct cartesianProductOfSets
       mapCartesianProduct updateManyAttrsByPath listToAttrs hasAttr getAttr isAttrs intersectAttrs removeAttrs;
     inherit (self.lists) singleton forEach map foldr fold foldl foldl' imap0 imap1
       filter ifilter0 concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range replicate partition zipListsWith zipLists
       reverseList listDfs toposort sort sortOn naturalSort compareLists take
-      drop sublist last init crossLists unique allUnique intersectLists
+      drop sublist last init unique allUnique intersectLists
       subtractLists mutuallyExclusive groupBy groupBy' concatLists genList
       length head tail elem elemAt isList;
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
@@ -103,7 +103,7 @@ let
       escapeShellArg escapeShellArgs
       isStorePath isStringLike
       isValidPosixName toShellVar toShellVars
-      escapeRegex escapeURL escapeXML replaceChars lowerChars
+      escapeRegex escapeURL escapeXML lowerChars
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast
       getName getVersion match split
@@ -111,7 +111,7 @@ let
       mesonOption mesonBool mesonEnable
       nameFromURL enableFeature enableFeatureAs withFeature
       withFeatureAs fixedWidthString fixedWidthNumber
-      toInt toIntBase10 readPathsFromFile fileContents;
+      toInt toIntBase10 fileContents;
     inherit (self.stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
@@ -144,7 +144,7 @@ let
       mergeDefaultOption mergeOneOption mergeEqualOption mergeUniqueOption
       getValues getFiles
       optionAttrSetToDocList optionAttrSetToDocList'
-      scrubOptionValue literalExpression literalExample
+      scrubOptionValue literalExpression
       showOption showOptionWithDefLocs showFiles
       unknownModule mkOption mkPackageOption mkPackageOptionMD
       mdDoc literalMD;
@@ -162,7 +162,7 @@ let
       innerModifySumArgs modifySumArgs innerClosePropagation
       closePropagation mapAttrsFlatten nvs setAttr setAttrMerge
       mergeAttrsWithFunc mergeAttrsConcatenateValues
-      mergeAttrsNoOverride mergeAttrByFunc mergeAttrsByFuncDefaults
+      mergeAttrByFunc mergeAttrsByFuncDefaults
       mergeAttrsByFuncDefaultsClean mergeAttrBy
       fakeHash fakeSha256 fakeSha512
       nixType imap;
diff --git a/lib/deprecated/misc.nix b/lib/deprecated/misc.nix
index d556bccbec0b..8c6f97db6212 100644
--- a/lib/deprecated/misc.nix
+++ b/lib/deprecated/misc.nix
@@ -238,27 +238,6 @@ let
   # eg { a = 7; } {  a = [ 2 3 ]; } becomes { a = [ 7 2 3 ]; }
   mergeAttrsConcatenateValues = mergeAttrsWithFunc ( a: b: (toList a) ++ (toList b) );
 
-  # merges attributes using //, if a name exists in both attributes
-  # an error will be triggered unless its listed in mergeLists
-  # so you can mergeAttrsNoOverride { buildInputs = [a]; } { buildInputs = [a]; } {} to get
-  # { buildInputs = [a b]; }
-  # merging buildPhase doesn't really make sense. The cases will be rare where appending /prefixing will fit your needs?
-  # in these cases the first buildPhase will override the second one
-  # ! deprecated, use mergeAttrByFunc instead
-  mergeAttrsNoOverride = { mergeLists ? ["buildInputs" "propagatedBuildInputs"],
-                           overrideSnd ? [ "buildPhase" ]
-                         }: attrs1: attrs2:
-    foldr (n: set:
-        setAttr set n ( if set ? ${n}
-            then # merge
-              if elem n mergeLists # attribute contains list, merge them by concatenating
-                then attrs2.${n} ++ attrs1.${n}
-              else if elem n overrideSnd
-                then attrs1.${n}
-              else throw "error mergeAttrsNoOverride, attribute ${n} given in both attributes - no merge func defined"
-            else attrs2.${n} # add attribute not existing in attr1
-           )) attrs1 (attrNames attrs2);
-
 
   # example usage:
   # mergeAttrByFunc  {
@@ -361,7 +340,6 @@ in
     mergeAttrsByFuncDefaults
     mergeAttrsByFuncDefaultsClean
     mergeAttrsConcatenateValues
-    mergeAttrsNoOverride
     mergeAttrsWithFunc
     modifySumArgs
     nixType
diff --git a/lib/lists.nix b/lib/lists.nix
index ca436d7a9c94..551d5cf091be 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1726,43 +1726,6 @@ rec {
     assert lib.assertMsg (list != []) "lists.init: list must not be empty!";
     take (length list - 1) list;
 
-
-  /**
-    Return the image of the cross product of some lists by a function.
-
-
-    # Examples
-    :::{.example}
-    ## `lib.lists.crossLists` usage example
-
-    ```nix
-    crossLists (x: y: "${toString x}${toString y}") [[1 2] [3 4]]
-    => [ "13" "14" "23" "24" ]
-    ```
-
-    The following function call is equivalent to the one deprecated above:
-
-    ```nix
-    mapCartesianProduct (x: "${toString x.a}${toString x.b}") { a = [1 2]; b = [3 4]; }
-    => [ "13" "14" "23" "24" ]
-    ```
-    :::
-  */
-  crossLists = warn
-    ''lib.crossLists is deprecated, use lib.mapCartesianProduct instead.
-
-    For example, the following function call:
-
-    nix-repl> lib.crossLists (x: y: x+y) [[1 2] [3 4]]
-    [ 4 5 5 6 ]
-
-    Can now be replaced by the following one:
-
-    nix-repl> lib.mapCartesianProduct ({x,y}: x+y) { x = [1 2]; y = [3 4]; }
-    [ 4 5 5 6 ]
-    ''
-    (f: foldl (fs: args: concatMap (f: map f args) fs) [f]);
-
   /**
     Remove duplicate elements from the `list`. O(n^2) complexity.
 
diff --git a/lib/modules.nix b/lib/modules.nix
index 79892f50c4fe..7ae10689d040 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -82,29 +82,9 @@ let
                   # A nominal type for modules. When set and non-null, this adds a check to
                   # make sure that only compatible modules are imported.
                   class ? null
-                , # This would be remove in the future, Prefer _module.args option instead.
-                  args ? {}
-                , # This would be remove in the future, Prefer _module.check option instead.
-                  check ? true
                 }:
     let
-      withWarnings = x:
-        lib.warnIf (evalModulesArgs?args) "The args argument to evalModules is deprecated. Please set config._module.args instead."
-        lib.warnIf (evalModulesArgs?check) "The check argument to evalModules is deprecated. Please set config._module.check instead."
-        x;
-
-      legacyModules =
-        optional (evalModulesArgs?args) {
-          config = {
-            _module.args = args;
-          };
-        }
-        ++ optional (evalModulesArgs?check) {
-          config = {
-            _module.check = mkDefault check;
-          };
-        };
-      regularModules = modules ++ legacyModules;
+      regularModules = modules;
 
       # This internal module declare internal options under the `_module'
       # attribute.  These options are fragile, as they are used by the
@@ -316,7 +296,8 @@ let
         inherit modules specialArgs class;
       };
 
-      result = withWarnings {
+    in
+      {
         _type = "configuration";
         options = checked options;
         config = checked (removeAttrs config [ "_module" ]);
@@ -324,7 +305,6 @@ let
         inherit extendModules type;
         class = class;
       };
-    in result;
 
   # collectModules :: (class: String) -> (modulesPath: String) -> (modules: [ Module ]) -> (args: Attrs) -> [ Module ]
   #
@@ -1023,8 +1003,6 @@ let
   mkForce = mkOverride 50;
   mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
 
-  defaultPriority = lib.warnIf (lib.isInOldestRelease 2305) "lib.modules.defaultPriority is deprecated, please use lib.modules.defaultOverridePriority instead." defaultOverridePriority;
-
   mkFixStrictness = lib.warn "lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls." id;
 
   mkOrder = priority: content:
@@ -1372,22 +1350,7 @@ let
     config = lib.importTOML file;
   };
 
-  private = lib.mapAttrs
-    (k: lib.warn "External use of `lib.modules.${k}` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.")
-    {
-      inherit
-        applyModuleArgsIfFunction
-        dischargeProperties
-        mergeModules
-        mergeModules'
-        pushDownProperties
-        unifyModuleSyntax
-        ;
-      collectModules = collectModules null;
-    };
-
 in
-private //
 {
   # NOTE: not all of these functions are necessarily public interfaces; some
   #       are just needed by types.nix, but are not meant to be consumed
@@ -1395,7 +1358,6 @@ private //
   inherit
     defaultOrderPriority
     defaultOverridePriority
-    defaultPriority
     doRename
     evalModules
     evalOptionValue  # for use by lib.types
diff --git a/lib/options.nix b/lib/options.nix
index 7e64e6e510fb..f6b7c781d23b 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -397,8 +397,6 @@ rec {
     if ! isString text then throw "literalExpression expects a string."
     else { _type = "literalExpression"; inherit text; };
 
-  literalExample = lib.warn "lib.literalExample is deprecated, use lib.literalExpression instead, or use lib.literalMD for a non-Nix description." literalExpression;
-
   /* Transition marker for documentation that's already migrated to markdown
      syntax. Has been a no-op for some while and been removed from nixpkgs.
      Kept here to alert downstream users who may not be aware of the migration's
diff --git a/lib/strings.nix b/lib/strings.nix
index 67bb669d04e0..77bae605b7a5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -571,9 +571,6 @@ rec {
     ["\"" "'" "<" ">" "&"]
     ["&quot;" "&apos;" "&lt;" "&gt;" "&amp;"];
 
-  # warning added 12-12-2022
-  replaceChars = lib.warn "lib.replaceChars is a deprecated alias of lib.replaceStrings." builtins.replaceStrings;
-
   # Case conversion utilities.
   lowerChars = stringToCharacters "abcdefghijklmnopqrstuvwxyz";
   upperChars = stringToCharacters "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
@@ -978,12 +975,6 @@ rec {
   in lib.warnIf (!precise) "Imprecise conversion from float to string ${result}"
     result;
 
-  /* Soft-deprecated function. While the original implementation is available as
-     isConvertibleWithToString, consider using isStringLike instead, if suitable. */
-  isCoercibleToString = lib.warnIf (lib.isInOldestRelease 2305)
-    "lib.strings.isCoercibleToString is deprecated in favor of either isStringLike or isConvertibleWithToString. Only use the latter if it needs to return true for null, numbers, booleans and list of similarly coercibles."
-    isConvertibleWithToString;
-
   /* Check whether a list or other value can be passed to toString.
 
      Many types of value are coercible to string this way, including int, float,
@@ -1136,31 +1127,6 @@ rec {
       # Return result.
       else parsedInput;
 
-  /* Read a list of paths from `file`, relative to the `rootPath`.
-     Lines beginning with `#` are treated as comments and ignored.
-     Whitespace is significant.
-
-     NOTE: This function is not performant and should be avoided.
-
-     Example:
-       readPathsFromFile /prefix
-         ./pkgs/development/libraries/qt-5/5.4/qtbase/series
-       => [ "/prefix/dlopen-resolv.patch" "/prefix/tzdir.patch"
-            "/prefix/dlopen-libXcursor.patch" "/prefix/dlopen-openssl.patch"
-            "/prefix/dlopen-dbus.patch" "/prefix/xdg-config-dirs.patch"
-            "/prefix/nix-profiles-library-paths.patch"
-            "/prefix/compose-search-path.patch" ]
-  */
-  readPathsFromFile = lib.warn "lib.readPathsFromFile is deprecated, use a list instead."
-    (rootPath: file:
-      let
-        lines = lib.splitString "\n" (readFile file);
-        removeComments = lib.filter (line: line != "" && !(lib.hasPrefix "#" line));
-        relativePaths = removeComments lines;
-        absolutePaths = map (path: rootPath + "/${path}") relativePaths;
-      in
-        absolutePaths);
-
   /* Read the contents of a file removing the trailing \n
 
      Type: fileContents :: path -> string
diff --git a/lib/types.nix b/lib/types.nix
index 518b987dcd92..3156594b37ba 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -475,15 +475,6 @@ rec {
     commas = separatedString ",";
     envVar = separatedString ":";
 
-    # Deprecated; should not be used because it quietly concatenates
-    # strings, which is usually not what you want.
-    # We use a lib.warn because `deprecationMessage` doesn't trigger in nested types such as `attrsOf string`
-    string = lib.warn
-      "The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."
-      (separatedString "" // {
-        name = "string";
-      });
-
     passwdEntry = entryType: addCheck entryType (str: !(hasInfix ":" str || hasInfix "\n" str)) // {
       name = "passwdEntry ${entryType.name}";
       description = "${optionDescriptionPhrase (class: class == "noun") entryType}, not containing newlines or colons";
diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index c5ea809c8d59..71577eabac8d 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -45,7 +45,7 @@ let
   in
     if isString v then escapeShellArg v
     # NOTE: If any value contains a , (comma) this will not get escaped
-    else if isList v && any lib.strings.isCoercibleToString v then escapeShellArg (concatMapStringsSep "," toString v)
+    else if isList v && any lib.strings.isConvertibleWithToString v then escapeShellArg (concatMapStringsSep "," toString v)
     else if isInt v then toString v
     else if isBool v then toString (if v then 1 else 0)
     else if isHasAttr "_file" then "trim(file_get_contents(${lib.escapeShellArg v._file}))"
diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index 9a9f180b2102..b43a97c2bfb9 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -31,7 +31,7 @@ let
   mkPhpValue = v:
     if isString v then escapeShellArg v
     # NOTE: If any value contains a , (comma) this will not get escaped
-    else if isList v && any lib.strings.isCoercibleToString v then escapeShellArg (concatMapStringsSep "," toString v)
+    else if isList v && any lib.strings.isConvertibleWithToString v then escapeShellArg (concatMapStringsSep "," toString v)
     else if isInt v then toString v
     else if isBool v then boolToString v
     else abort "The Invoiceplane config value ${lib.generators.toPretty {} v} can not be encoded."
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 0d49f2d92998..7256917d5c3b 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -78,7 +78,7 @@ let
   in
     if isString v then escapeShellArg v
     # NOTE: If any value contains a , (comma) this will not get escaped
-    else if isList v && any lib.strings.isCoercibleToString v then escapeShellArg (concatMapStringsSep "," toString v)
+    else if isList v && any lib.strings.isConvertibleWithToString v then escapeShellArg (concatMapStringsSep "," toString v)
     else if isInt v then toString v
     else if isBool v then boolToString v
     else if isHasAttr "_file" then "trim(file_get_contents(${lib.escapeShellArg v._file}))"
