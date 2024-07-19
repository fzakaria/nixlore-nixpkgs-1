From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] add function to generate a config file with out of band values
Date: Fri, 19 Jul 2024 16:06:41 +0000
Message-ID: <328472.patch.7932332816be@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/7932332816be8ba7d32bacc3a9a14ad2e6918e03
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to provide one official function, that is tested, that supports the majority of use
cases. Those use cases are `replace-secret`, `genJqSecretsReplacementSnippet` and any module
using a `_secret` field.

Currently, these use cases have all different implementations. They all work of course, but having a
central function that works for all cases would be better for maintainability and re-usability.
Indeed, other modules that currently do not support secrets will be easily able to.

This function has one additional feature compared to existing ones, it is generic in the config
generator function, allowing one to generate a JSON, YAML, INI or whatever configuration file.
---
 lib/attrsets.nix                              |  95 +++++++++-
 lib/default.nix                               |   7 +-
 lib/tests/misc.nix                            | 169 +++++++++++++++++
 lib/types.nix                                 |  39 ++++
 nixos/lib/utils.nix                           | 176 ++++++++++++++----
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/genconfigoutofband-test.nix       | 117 ++++++++++++
 .../replace-secret/replace-secret.py          |  12 +-
 8 files changed, 572 insertions(+), 44 deletions(-)
 create mode 100644 nixos/tests/genconfigoutofband-test.nix

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..cfad693c7664 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -6,12 +6,15 @@
 let
   inherit (builtins) head length;
   inherit (lib.trivial) isInOldestRelease mergeAttrs warn warnIf;
-  inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
-  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl;
+  inherit (lib.strings) concatMapStrings concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName toUpper;
+  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl imap0;
+
+  placeholderName = path:
+      "%SECRET${toUpper (concatMapStrings (s: "_" + s) path)}%";
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs intersectAttrs;
+  inherit (builtins) attrNames listToAttrs hasAttr isAttrs isList getAttr removeAttrs intersectAttrs;
 
 
   /**
@@ -869,6 +872,19 @@ rec {
       [ attrs ]
     else if isAttrs attrs then
       concatMap (collect pred) (attrValues attrs)
+   else
+      [];
+
+  # Like collect but also recurses on lists.
+  collect' =
+  pred:
+  attrs:
+    if pred attrs then
+      [ attrs ]
+    else if isAttrs attrs then
+      concatMap (collect' pred) (attrValues attrs)
+    else if isList attrs then
+      concatMap (collect' pred) attrs
     else
       [];
 
@@ -1209,6 +1225,21 @@ rec {
     in
     recurse [ ] set;
 
+  # Like `mapAttrsRecursiveCond` but also recurse over lists.
+  mapAttrsRecursiveCond' =
+    cond:
+    f:
+    set:
+    let
+      recurse = path: val:
+        if isAttrs val && cond val
+        then mapAttrs (n: v: recurse (path ++ [n]) v) val
+        else if isList val && cond val
+        then imap0 (i: v: recurse (path ++ [(toString i)]) v) val
+        else f path val;
+    in
+      recurse [] set;
+
 
   /**
     Generate an attribute set by mapping a function over a list of
@@ -2128,6 +2159,64 @@ rec {
     in
       (x // y) // mask;
 
+  /**
+    `replaceWithPlaceholder` is used to replace secrets with a unique placeholder value in a possibly nested configuration represented as a nix object.
+
+    It should probably not be used as-is. Prefer to use the `utils.genConfigOutOfBand` function when writing a NixOS module.
+
+    This function descends recursively in the given attrset (`attrs`) until it finds an attrset that has a field named `sourceField`.
+    When such an attrset is found, it is replaced by a unique placeholder value computed by `placeholderName`.
+
+    It recurses on all fields of an attrset and also in all items of a list.
+  */
+  replaceWithPlaceholder = sourceField: attrs:
+    let
+      hasPlaceholderField = v: isAttrs v && hasAttr sourceField v;
+
+      valueOrPlaceholder = path: value:
+        if ! (hasPlaceholderField value)
+        then value
+        else placeholderName path;
+    in
+      mapAttrsRecursiveCond' (v: ! (hasPlaceholderField v)) valueOrPlaceholder attrs;
+
+  /**
+    `getPlaceholderReplacements` extracts secrets from a possibly nested configuration represented as a nix object.
+
+    It should probably not be used as-is. Prefer to use the `utils.genConfigOutOfBand` function when writing a NixOS module.
+
+    This function descends recursively in the given attrset (`attrs`) until it finds an attrset that has a field named `sourceField`.
+    It then returns an attrset of all those matching ones as value and with the key computed from calling `placeholderName`.
+
+    It recurses on all fields of an attrset and also in all items of a list.
+  */
+  getPlaceholderReplacements = sourceField: attrs:
+    let
+      hasPlaceholderField = v: isAttrs v && hasAttr sourceField v;
+
+      addPathField = path: value:
+        if ! (hasPlaceholderField value)
+        then value
+        else value // { inherit path; };
+
+      secretsWithPath = mapAttrsRecursiveCond' (v: ! (hasPlaceholderField v)) addPathField attrs;
+
+      allSecrets = collect' (v: hasPlaceholderField v) secretsWithPath;
+
+      genReplacement = secret:
+        let
+          secretConfig = {
+            ${sourceField} = getAttr sourceField secret;
+            prefix = secret.prefix or "";
+            suffix = secret.suffix or "";
+            prefixIfNotPresent = secret.prefixIfNotPresent or "";
+            suffixIfNotPresent = secret.suffixIfNotPresent or "";
+          };
+        in
+          nameValuePair (placeholderName secret.path) secretConfig;
+    in
+      listToAttrs (map genReplacement allSecrets);
+
   # DEPRECATED
   zipWithNames = warn
     "lib.zipWithNames is a deprecated alias of lib.zipAttrsWithNames." zipAttrsWithNames;
diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..c95f2a88a3e8 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -82,14 +82,15 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive foldlAttrs foldAttrs collect collect' nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
-      mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
+      mapAttrsRecursiveCond mapAttrsRecursiveCond' genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput getFirstOutput
       getBin getLib getStatic getDev getInclude getMan chooseDevOutputs zipWithNames zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProduct cartesianProductOfSets
-      mapCartesianProduct updateManyAttrsByPath listToAttrs hasAttr getAttr isAttrs intersectAttrs removeAttrs;
+      mapCartesianProduct updateManyAttrsByPath listToAttrs hasAttr getAttr isAttrs intersectAttrs removeAttrs
+      replaceWithPlaceholder getPlaceholderReplacements;
     inherit (self.lists) singleton forEach map foldr fold foldl foldl' imap0 imap1
       filter ifilter0 concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range replicate partition zipListsWith zipLists
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d59f5586b82d..e9383dd0f262 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -59,6 +59,7 @@ let
     getExe
     getExe'
     getLicenseFromSpdxIdOr
+    getPlaceholderReplacements
     groupBy
     groupBy'
     hasAttrByPath
@@ -74,6 +75,7 @@ let
     makeIncludePath
     makeOverridable
     mapAttrs
+    mapAttrsRecursiveCond'
     mapCartesianProduct
     matchAttrs
     mergeAttrs
@@ -88,6 +90,7 @@ let
     range
     recursiveUpdateUntil
     removePrefix
+    replaceWithPlaceholder
     replicate
     runTests
     setFunctionArgs
@@ -2461,4 +2464,170 @@ runTests {
     };
     expected = "c";
   };
+
+  testMapAttrRecursiveCond'TraverseAll = {
+    expr =
+      let
+        attr = {
+          a = 0;
+          b = 1;
+          c = [ 0 1 ];
+          d = [ { a = 0; } ];
+          e = { a = 0; };
+        };
+      in
+        mapAttrsRecursiveCond' (x: true) (path: x: path) (
+          attr
+          // { nestedAttr = attr; }
+          // { nestedList = [ attr attr ]; }
+        );
+    expected = {
+      a = [ "a" ];
+      b = [ "b" ];
+      c = [ [ "c" "0" ] [ "c" "1" ] ];
+      d = [ { a = [ "d" "0" "a" ]; } ];
+      e = { a = [ "e" "a" ]; };
+      nestedAttr = {
+        a = [ "nestedAttr" "a" ];
+        b = [ "nestedAttr" "b" ];
+        c = [ [ "nestedAttr" "c" "0" ] [ "nestedAttr" "c" "1" ] ];
+        d = [ { a = [ "nestedAttr" "d" "0" "a" ]; } ];
+        e = { a = [ "nestedAttr" "e" "a" ]; };
+      };
+      nestedList = [
+        {
+          a = [ "nestedList" "0" "a" ];
+          b = [ "nestedList" "0" "b" ];
+          c = [ [ "nestedList" "0" "c" "0" ] [ "nestedList" "0" "c" "1" ] ];
+          d = [ { a = [ "nestedList" "0" "d" "0" "a" ]; } ];
+          e = { a = [ "nestedList" "0" "e" "a" ]; };
+        }
+        {
+          a = [ "nestedList" "1" "a" ];
+          b = [ "nestedList" "1" "b" ];
+          c = [ [ "nestedList" "1" "c" "0" ] [ "nestedList" "1" "c" "1" ] ];
+          d = [ { a = [ "nestedList" "1" "d" "0" "a" ]; } ];
+          e = { a = [ "nestedList" "1" "e" "a" ]; };
+        }
+      ];
+    };
+  };
+
+  # Tests that withReplacements can:
+  # - recurse in attrs and lists
+  # - ._secret attribute is understood
+  # - .prefix and .suffix attributes are understood
+  # - if ._secret attribute is found, ignores other fields
+  testReplaceWithPlaceholder = {
+    expected =
+      let
+        item = root: {
+          a = "A";
+          b = "%SECRET_${root}B%";
+          c = "%SECRET_${root}C%";
+        };
+      in
+        (item "") // {
+          nestedAttr = item "NESTEDATTR_";
+          nestedList = [ (item "NESTEDLIST_0_") ];
+          doubleNestedList = [ { n = (item "DOUBLENESTEDLIST_0_N_"); } ];
+        };
+    expr =
+      let
+        item = {
+          a = "A";
+          b._secret = "/path/B";
+          b.transform = null;
+          c._secret = "/path/C";
+          c.transform = v: "prefix-${v}-suffix";
+          c.other = "other";
+        };
+      in
+        replaceWithPlaceholder "_secret" (
+          item // {
+            nestedAttr = item;
+            nestedList = [ item ];
+            doubleNestedList = [ { n = item; } ];
+          }
+        );
+  };
+
+  testReplaceWithPlaceholderRootList = {
+    expected =
+      let
+        item = root: {
+          a = "A";
+          b = "%SECRET_${root}B%";
+          c = "%SECRET_${root}C%";
+        };
+      in
+        [
+          (item "0_")
+          (item "1_")
+          [ (item "2_0_") ]
+          [ { n = (item "3_0_N_"); } ]
+        ];
+    expr =
+      let
+        item = {
+          a = "A";
+          b._secret = "/path/B";
+          b.transform = null;
+          c._secret = "/path/C";
+          c.transform = v: "prefix-${v}-suffix";
+          c.other = "other";
+        };
+      in
+        replaceWithPlaceholder "_secret" [
+          item
+          item
+          [ item ]
+          [ { n = item; } ]
+        ];
+  };
+
+  testGetPlaceholderReplacements = {
+    expected =
+      let
+        secrets = root: {
+          "%SECRET_${root}B%" = {
+            _secret = "/path/B";
+            prefix = null;
+            suffix = "";
+            prefixIfNotPresent = "";
+            suffixIfNotPresent = "";
+          };
+          "%SECRET_${root}C%" = {
+            _secret = "/path/C";
+            prefix = "prefix-";
+            suffix = "-suffix";
+            prefixIfNotPresent = "";
+            suffixIfNotPresent = "";
+          };
+        };
+      in
+        (secrets "") //
+        (secrets "NESTEDATTR_") //
+        (secrets "NESTEDLIST_0_") //
+        (secrets "DOUBLENESTEDLIST_0_N_");
+    expr =
+      let
+        item = {
+          a = "A";
+          b._secret = "/path/B";
+          b.prefix = null;
+          c._secret = "/path/C";
+          c.prefix = "prefix-";
+          c.suffix = "-suffix";
+          c.other = "other";
+        };
+      in
+        getPlaceholderReplacements "_secret" (
+          item // {
+            nestedAttr = item;
+            nestedList = [ item ];
+            doubleNestedList = [ { n = item; } ];
+          }
+        );
+  };
 }
diff --git a/lib/types.nix b/lib/types.nix
index ae482eeef751..53826631c460 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -770,6 +770,45 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
+    outOfBand = outOfBand' "_secret";
+
+    outOfBand' = field: lib.types.submodule {
+      options = {
+        ${field} = lib.mkOption {
+          type = path;
+          description = "File that contains the value to be injected in the configuration file.";
+        };
+
+        prefix = lib.mkOption {
+          type = str;
+          description = "Prefix to add to the value that will be injected in the configuration file.";
+          default = "";
+          example = "base64:";
+        };
+
+        prefixIfNotPresent = lib.mkOption {
+          type = str;
+          description = "Like prefix option but only added if the value does not contain the prefix already.";
+          default = "";
+          example = "base64:";
+        };
+
+        suffix = lib.mkOption {
+          type = str;
+          description = "An optional suffix to add to the value that will be injected in the configuration file.";
+          default = "";
+          example = ":sha256";
+        };
+
+        suffixIfNotPresent = lib.mkOption {
+          type = str;
+          description = "Like suffix option but only added if the value does not contain the suffix already.";
+          default = "";
+          example = "base64:";
+        };
+      };
+    };
+
     # A submodule (like typed attribute set). See NixOS manual.
     submodule = modules: submoduleWith {
       shorthandOnlyDefinesConfig = true;
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 82bbfae0178b..cff3786684ca 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -4,13 +4,18 @@ let
   inherit (lib)
     any
     attrNames
+    collect'
     concatMapStringsSep
     concatStringsSep
     elem
     escapeShellArg
     filter
     flatten
+    forEach
+    getExe
     getName
+    getPlaceholderReplacements
+    hasAttr
     hasPrefix
     hasSuffix
     imap0
@@ -24,10 +29,13 @@ let
     isString
     listToAttrs
     mapAttrs
+    mapAttrsRecursiveCond'
+    mapAttrsToList
     nameValuePair
     optionalString
     removePrefix
     removeSuffix
+    replaceWithPlaceholder
     replaceStrings
     stringToCharacters
     types
@@ -289,43 +297,12 @@ utils = rec {
   # Like genJqSecretsReplacementSnippet, but allows the name of the
   # attr which identifies the secret to be changed.
   genJqSecretsReplacementSnippet' = attr: set: output:
-    let
-      secretsRaw = recursiveGetAttrsetWithJqPrefix set attr;
-      # Set default option values
-      secrets = mapAttrs (_name: set: {
-        quote = true;
-      } // set) secretsRaw;
-      stringOrDefault = str: def: if str == "" then def else str;
-    in ''
-      if [[ -h '${output}' ]]; then
-        rm '${output}'
-      fi
-
-      inherit_errexit_enabled=0
-      shopt -pq inherit_errexit && inherit_errexit_enabled=1
-      shopt -s inherit_errexit
-    ''
-    + concatStringsSep
-        "\n"
-        (imap1 (index: name: ''
-                  secret${toString index}=$(<'${secrets.${name}.${attr}}')
-                  export secret${toString index}
-                '')
-               (attrNames secrets))
-    + "\n"
-    + "${pkgs.jq}/bin/jq >'${output}' "
-    + escapeShellArg (stringOrDefault
-          (concatStringsSep
-            " | "
-            (imap1 (index: name: ''${name} = ($ENV.secret${toString index}${optionalString (!secrets.${name}.quote) " | fromjson"})'')
-                   (attrNames secrets)))
-          ".")
-    + ''
-       <<'EOF'
-      ${toJSON set}
-      EOF
-      (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
-    '';
+    genConfigOutOfBand {
+      config = set;
+      configLocation = output;
+      sourceField = attr;
+      generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+    };
 
   /* Remove packages of packagesToRemove from packages, based on their names.
      Relies on package names and has quadratic complexity so use with caution!
@@ -351,5 +328,130 @@ utils = rec {
       units = import ./systemd-network-units.nix { inherit lib systemdUtils; };
     };
   };
+
+  /**
+    Generate a configuration file from an attrset which can have some values coming out of band, replaced in the configuration file on the target system, usually in the `preStart` phase of a Systemd service or in the system activation script. This function returns the replacement script.
+
+
+    # Inputs
+
+    `config`
+
+    : Any combination of AttrSet and List. By default, all values will be stored verbatim in the nix store.
+    : For a value to be given out of band instead, the value must be replaced by an AttrSet with a `_secret` attribute. In this case, the `_secret` field must be a path to a file on the target filesystem that will contain the value to be inserted in the configuration file.
+    : If given, the `prefix` field will be prefixed to the out of band value before being replaced in the configuration file.
+    : If given, the `suffix` field will be suffixed to the out of band value before being replaced in the configuration file.
+
+    `configLocation`
+
+    : Location of the configuration file on the target filesystem, with all the values replaced.
+
+    `generator`
+
+    : Function to generate the configuration file from the first argument `config`.
+    : The format can be anything like JSON, YAML, INI or others.
+    : This function must create a file in the nix store and return the path to the file.
+    : This generated file will not have secrets embedded yet.
+    :
+    : For convenience and maintainability, adapter functions are provided to accommodate two use cases.
+    : When combining with a generator from `pkgs.formats`:
+
+    ```nix
+    genConfigOutOfBandFormatAdapter (pkgs.formats.yaml {});
+    ```
+
+    : When combining with a generator from `lib.generators`:
+
+    ```nix
+    genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+    ```
+
+    `sourceField`
+
+    : The name of field used to determine if a value is given out of band or not can be changed. By default, the field is `_secret`. Only change this default for backwards compatibility.
+
+    # Type
+
+    ```
+    genConfigOutOfBand :: Any -> String -> (Any -> Path) -> Path
+    ```
+
+    # Examples
+    :::{.example}
+    ## `utils.genConfigOutOfBand` generating JSON file.
+
+    ```nix
+    aSecret = pkgs.writeText "a-secret.txt" "Secret of A";
+    bSecret = pkgs.writeText "b-secret.txt" "Secret of B";
+
+    config = {
+      a.a._secret = aSecret;
+      b = [{
+        _secret = bSecret;
+        prefix = "prefix-";
+        suffix = "-suffix";
+      }];
+      c = "not secret C";
+      d.d = "not secret D";
+    };
+
+    configLocation = "/var/lib/config.json";
+
+    generator = replaceSecretsFormatAdapter (pkgs.formats.json {});
+
+    systemd.service."myservice".preStart = genConfigOutOfBand {
+      inherit config configLocation generator;
+    };
+    ```
+
+    The resulting file will be:
+
+    ```json
+    {
+      "a": { "a": "Secret of A" },
+      "b": [ "prefix-Secret of B-suffix" ],
+      "c": "not a secret",
+      "d": { "d": "not a secret" }
+    }
+    ```
+  */
+  genConfigOutOfBand = { config, configLocation, generator, sourceField ? "_secret" }:
+    let
+      configWithPlaceholders = replaceWithPlaceholder sourceField config;
+
+      fileWithPlaceholders = generator "template" configWithPlaceholders;
+
+      replacements = getPlaceholderReplacements sourceField config;
+    in
+      replacePlaceholdersScript {
+        inherit sourceField fileWithPlaceholders configLocation replacements;
+      };
+
+  genConfigOutOfBandFormatAdapter = format:
+    format.generate;
+
+  genConfigOutOfBandGeneratorAdapter = generator: name: value:
+    pkgs.writeText "generator " (generator value);
+
+  replacePlaceholdersScript = { sourceField, fileWithPlaceholders, configLocation, replacements }:
+    let
+      replaceSecret = pattern: args:
+        ''
+          ${getExe pkgs.replace-secret} \
+            ${pattern} ${args.${sourceField}} ${configLocation} \
+            --prefix="${args.prefix}" \
+            --suffix="${args.suffix}" \
+            --prefix-if-not-present="${args.prefixIfNotPresent}" \
+            --suffix-if-not-present="${args.suffixIfNotPresent}"
+        '';
+    in
+      ''
+      set -euo pipefail
+
+      mkdir -p $(dirname ${configLocation})
+      rm -f ${configLocation}
+      install -Dm600 ${fileWithPlaceholders} ${configLocation}
+      ''
+      + concatStringsSep "\n" (mapAttrsToList replaceSecret replacements);
 };
 in utils
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b69b22c15b85..430f96e471f9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -361,6 +361,7 @@ in {
   mimir = handleTest ./mimir.nix {};
   garage = handleTest ./garage {};
   gemstash = handleTest ./gemstash.nix {};
+  genConfigOutOfBand-test = handleTest ./genconfigoutofband-test.nix {};
   geoserver = runTest ./geoserver.nix;
   gerrit = handleTest ./gerrit.nix {};
   geth = handleTest ./geth.nix {};
diff --git a/nixos/tests/genconfigoutofband-test.nix b/nixos/tests/genconfigoutofband-test.nix
new file mode 100644
index 000000000000..a194411a8502
--- /dev/null
+++ b/nixos/tests/genconfigoutofband-test.nix
@@ -0,0 +1,117 @@
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
+, lib ? pkgs.lib
+, testing ? import ../lib/testing-python.nix { inherit system pkgs; }
+}:
+
+let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+  utils = import ../lib/utils.nix { inherit lib config pkgs; };
+
+  aSecret = pkgs.writeText "a-secret.txt" "Secret of A";
+  bSecret = pkgs.writeText "b-secret.txt" "Secret of B";
+  eSecret = pkgs.writeText "e-secret.txt" "prefix-abc";
+
+  userConfig = {
+    a.a._secret = aSecret;
+    b._secret = bSecret;
+    b.prefix = "prefix-";
+    b.suffix = "-suffix";
+    c = "not secret C";
+    d.d = "not secret D";
+    e._secret = eSecret;
+    e.prefixIfNotPresent = "prefix-";
+    e.suffixIfNotPresent = "-suffix";
+  };
+
+  wantedConfig = {
+    a.a = "Secret of A";
+    b = "prefix-Secret of B-suffix";
+    c = "not secret C";
+    d.d = "not secret D";
+    e = "prefix-abc-suffix";
+  };
+
+  tests = {
+    replacePlaceholdersScriptJSONTest = rec {
+      configLocation = "/var/lib/config.json";
+
+      inherit wantedConfig;
+
+      script = utils.replacePlaceholdersScript {
+        sourceField = "_secret";
+        fileWithPlaceholders = pkgs.writeText "config.yaml.template"
+          (lib.generators.toJSON {} (lib.replaceWithPlaceholder "_secret" userConfig));
+        inherit configLocation;
+        replacements = lib.getPlaceholderReplacements "_secret" userConfig;
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+
+    genConfigOutOfBandJSONFormat = rec {
+      configLocation = "/var/lib/config.json";
+
+      inherit wantedConfig;
+
+      script = utils.genConfigOutOfBand {
+        config = userConfig;
+        inherit configLocation;
+        generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+
+    genConfigOutOfBandJSONGen = rec {
+      configLocation = "/var/lib/config.json";
+
+      inherit wantedConfig;
+
+      script = utils.genConfigOutOfBand {
+        config = userConfig;
+        inherit configLocation;
+        generator = utils.genConfigOutOfBandGeneratorAdapter (lib.generators.toJSON {});
+      };
+
+      pythonParseFile = ''
+        gotConfig = json.loads(gotConfig)
+      '';
+    };
+  };
+
+  mkTest = name: { configLocation, wantedConfig, script, pythonParseFile }:
+    import ./make-test-python.nix ({ pkgs, ... }: {
+      inherit name;
+      meta.maintainers = with pkgs.lib.maintainers; [ ibizaman ];
+      nodes.machine = {
+        system.activationScripts.genOutOfBand = script;
+      };
+
+      testScript = ''
+        import json
+
+        start_all()
+
+        wantedConfig = json.loads('${lib.generators.toJSON {} wantedConfig}')
+
+        machine.wait_for_file("${configLocation}")
+        print(machine.succeed("cat ${pkgs.writeText "replaceInTemplate" script}"))
+
+        gotConfig = machine.succeed("cat ${configLocation}")
+        print(gotConfig)
+        ${pythonParseFile}
+
+        if wantedConfig != gotConfig:
+          raise Exception("\nwantedConfig: {}\n!= gotConfig: {}".format(wantedConfig, gotConfig))
+
+      '';
+    });
+in
+
+builtins.mapAttrs (k: v: mkTest k v) tests
diff --git a/pkgs/build-support/replace-secret/replace-secret.py b/pkgs/build-support/replace-secret/replace-secret.py
index 30ff41d491ba..9dde4ad703e7 100755
--- a/pkgs/build-support/replace-secret/replace-secret.py
+++ b/pkgs/build-support/replace-secret/replace-secret.py
@@ -17,12 +17,22 @@ parser = argparse.ArgumentParser(
 parser.add_argument("string_to_replace", help="the string to replace")
 parser.add_argument("secret_file", help="the file containing the secret")
 parser.add_argument("file", help="the file to perform the replacement on")
+parser.add_argument("--prefix", help="add a fixed prefix to the secret", default="")
+parser.add_argument("--suffix", help="add a fixed suffix to the secret", default="")
+parser.add_argument("--prefix-if-not-present", help="add a prefix to the secret if the secret does not include it already", default="")
+parser.add_argument("--suffix-if-not-present", help="add a suffix to the secret if the secret does not include it already", default="")
 args = parser.parse_args()
 
 with open(args.secret_file) as sf, open(args.file, 'r+') as f:
     old = f.read()
+
     secret = sf.read().strip("\n")
-    new_content = old.replace(args.string_to_replace, secret)
+    if not secret.startswith(args.prefix_if_not_present):
+        secret = args.prefix_if_not_present + secret
+    if not secret.endswith(args.suffix_if_not_present):
+        secret = secret + args.suffix_if_not_present
+
+    new_content = old.replace(args.string_to_replace, args.prefix + secret + args.suffix)
     f.seek(0)
     f.write(new_content)
     f.truncate()
