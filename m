From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] types.record: `mkOption` -> `mkField`
Date: Wed, 14 Aug 2024 17:55:27 +0000
Message-ID: <334680.patch.27ed4acdc8e9@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/27ed4acdc8e9755b26362b14e5437f8cf7dd8df3
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                               |  2 +
 lib/fields.nix                                | 34 +++++++
 lib/types/record.nix                          | 99 ++++++++-----------
 .../development/option-types.section.md       | 33 +++----
 4 files changed, 90 insertions(+), 78 deletions(-)
 create mode 100644 lib/fields.nix

diff --git a/lib/default.nix b/lib/default.nix
index 009140f23047..3be78dc5ca3d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -71,6 +71,7 @@ let
       modules = callLibs ./modules.nix;
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
+      fields = callLibs ./fields.nix;
 
       # constants
       licenses = callLibs ./licenses.nix;
@@ -438,6 +439,7 @@ let
         revOrTag
         repoRevToName
         ;
+      inherit (self.fields) mkField;
       inherit (self.modules)
         evalModules
         setDefaultModuleLocation
diff --git a/lib/fields.nix b/lib/fields.nix
new file mode 100644
index 000000000000..6021370859c5
--- /dev/null
+++ b/lib/fields.nix
@@ -0,0 +1,34 @@
+{ lib }:
+{
+  /**
+    Creates a Field attribute set. mkField accepts an attribute set with the following keys:
+
+     Example:
+       mkField { }  // => { _type = "field"; }
+       mkField { default = "foo"; } // => { _type = "field"; default = "foo"; }
+       mkField { optional = true; } // => { _type = "field"; optional = true; }
+  */
+  mkField =
+    {
+      # Default value used when no definition is given in the configuration.
+      default ? null,
+      # Textual representation of the default, for the manual.
+      defaultText ? null,
+      # Example value used in the manual.
+      example ? null,
+      # String describing the field.
+      description ? null,
+      # Related packages used in the manual (see `genRelatedPackages` in ../nixos/lib/make-fields-doc/default.nix).
+      relatedPackages ? null,
+      # Option type, providing type-checking and value merging.
+      type ? null,
+      # Whether the field is for NixOS developers only.
+      internal ? null,
+      # Whether the field shows up in the manual. Default: true. Use false to hide the field and any sub-options from submodules. Use "shallow" to hide only sub-options.
+      visible ? null,
+    }@attrs:
+    assert lib.assertMsg (
+      (attrs.optional or false) -> (!attrs ? default)
+    ) "mkField: `optional` is true, but a `default` is provided";
+    attrs // { _type = "field"; };
+}
diff --git a/lib/types/record.nix b/lib/types/record.nix
index b07c612c1c7d..849c1213e36e 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -3,11 +3,13 @@
 let
   inherit (lib)
     mapAttrs
-    zipAttrsWith
+    concatMapAttrs
+    zipAttrs
     removeAttrs
     attrNames
     showOption
     optional
+    optionalAttrs
     mergeDefinitions
     mkOptionType
     isAttrs
@@ -16,94 +18,77 @@ let
   record =
     {
       fields ? { },
-      optionalFields ? { },
       wildcard ? null,
     }@args:
-    # TODO: assert that at least one arg is provided, i.e. args != { }
     let
-      checkFields = mapAttrs (
-        name: value:
-        if value._type or null != "option" then
-          throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkOption`."
-        else if value ? apply then
-          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
-        else if value ? readOnly then
-          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
+      checkField =
+        name: field:
+        if field._type or null != "field" then
+          throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkField`."
         else
-          value
-      );
-      fields' = checkFields fields;
-      # TODO: should we also check optionalFields have no default?
-      optionalFields' = checkFields optionalFields;
-      wildcard =
-        if args.wildcard or null == null then
-          null
-        else if args.wildcard._type or null != "option" then
-          throw "Record wildcard must be declared with `mkOption`."
-        else if args.wildcard ? apply then
-          throw "Records do not support options with `apply`, but wildcard has `apply`."
-        else
-          args.wildcard;
+          field;
+      checkedFields = mapAttrs checkField fields;
+      # TODO: maybe specify a freeformType instead of a wildcard-field
+      wildcard = if args ? wildcard then checkField "wildcard" args.wildcard else null;
     in
     mkOptionType {
       name = "record";
-      description = if wildcard == null then "record" else "open record of ${wildcard.description}";
+      description = if wildcard == null then "record" else "open record of ${wildcard.type.description}";
       descriptionClass = if wildcard == null then "noun" else "composite";
       check = isAttrs;
       merge =
         loc: defs:
         let
-          data = zipAttrsWith (name: values: values) (
+          data = zipAttrs (
             map (
               def:
-              mapAttrs (_fieldName: fieldValue: {
+              mapAttrs (_: value: {
                 inherit (def) file;
-                value = fieldValue;
+                inherit value;
               }) def.value
             ) defs
           );
-          requiredFieldValues = mapAttrs (
-            fieldName: fieldOption:
-            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
-              (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
+          fieldValues = concatMapAttrs (
+            fieldName: field:
+            let
+              fieldOption = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
                 data.${fieldName} or [ ]
-                ++ optional (fieldOption ? default) {
+                ++ optional (field ? default) {
                   value = lib.mkOptionDefault fieldOption.default;
-                  file = "the default value of option ${showOption loc}";
+                  file = "the default value of field ${showOption loc}";
                 }
-              )).mergedValue
-            )
-          ) fields';
-          optionalFieldValues = lib.concatMapAttrs (
-            fieldName: fieldOption:
-            let
-              opt = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (data.${fieldName} or [ ]);
+              );
             in
+            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
+              optionalAttrs (!field.optional || fieldOption.isDefined) {
+                ${fieldName} = fieldOption.mergedValue;
+              }
+            )
+          ) checkedFields;
+          extraData = removeAttrs data (attrNames checkedFields);
+          extraValues = mapAttrs (
+            fieldName: fieldDefs:
             builtins.addErrorContext
-              "while evaluating the optional field `${fieldName}' of option `${showOption loc}'"
-              (lib.optionalAttrs opt.isDefined { ${fieldName} = opt.mergedValue; })
-          ) optionalFields';
-          extraData = removeAttrs data (attrNames fields' ++ attrNames optionalFields');
+              "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
+              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
+          ) extraData;
         in
         if wildcard == null then
           if extraData == { } then
-            requiredFieldValues
+            fieldValues
           else
-            throw "A definition for option `${showOption loc}' has an unknown field."
+            # As per _module.check
+            throw ''
+              A definition for option `${showOption loc}' has an unknown fields:
+              ${lib.concatMapAttrsStringSep "\n" (name: defs: "`${name}'${lib.showDefs defs}") extraData}''
         else
-          requiredFieldValues
-          // optionalFieldValues
-          // mapAttrs (
-            fieldName: fieldDefs:
-            builtins.addErrorContext
-              "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
-              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
-          ) extraData;
-      nestedTypes = fields' // {
+          fieldValues // extraValues;
+      nestedTypes = checkedFields // {
         # potential collision with `_wildcard` field
         # TODO: should we prevent fields from having a wildcard?
         _wildcard = wildcard;
       };
+      # TODO: getSubOptions for documentation purposes, etc
     };
 
 in
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 332e95686040..ad3a45efcafb 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -244,18 +244,15 @@ merging is handled.
 Records and submodules are detailed in [Record](#section-option-types-record) and [Submodule](#section-option-types-submodule) respectively.
 While submodules provide the full power of the module system, records are usually faster to evaluate and may be preferred in many scenarios.
 
-`types.record` { `fields` ? {}, `optionalFields` ? {}, `wildcard` ? null }.
+`types.record` { `fields` ? {}, `wildcard` ? null }.
 
 :   A set of sub options, represented as fields. A field can be almost
     any option, including record or submodule type options.
     It has parameters:
 
-    -   *`fields`* An attribute set of options that will be merged into
+    -   *`fields`* An attribute set of fields that will be merged into
         the final value.
 
-    -   *`optionalFields`* An attribute set of options that will only be
-        merged into the final value _if_ they are defined.
-
     -   *`wildcard`* An option-type used to merge unknown field
         definitions into the final value.
 
@@ -501,30 +498,24 @@ Rather than merging fully-fledged modules, a record consists only of "field" sub
 
 ### Record fields
 
-A record's sub-options are declared as `fields`. A field can be almost any option (restrictions listed below).
-You can also use other record or submodule options in a record's fields to implement "nested" options.
-
-#### Restrictions
-
-- Fields must be options (e.g. created using `lib.mkOption`)
-- Fields cannot have an `apply` function
-- Fields cannot be `readOnly`
+A record's sub-options are declared as `fields`, using `lib.mkField`. A field is very similar to an option.
+You can also use record or submodule type fields to implement _nested_ options.
 
 ### Record optional fields
 
-In addition to _required_ fields, a record can contain "optional" fields. Optional fields are similar to wildcard or freeform types, in that they are only merged into the final value when defined.
-This contrasts "required" fields and submodule sub-options, which will still be merged into the final value when undefined as a stub value that throws a "used but not defined" error when read.
+Normally, options and fields will always be present in the final value. When undefined they are present as a value that **throws**.
 
-Optional fields are a unique feature, not currently supported by submodules.
+Unlike normal options, record fields can be marked as `optional`. Optional fields are only present in the final value when they are defined.
+This means you can do things like `config.recordOption ? optionalField`.
 
-### Restrictions
-- All the same restrictions for required fields apply
-- Additionally, optional fields cannot have a `default`
+    ::: {.note}
+    Optional fields should not define a `default`.
+    :::
 
 ### Record wildcard type
 
-Records can optionally be declared with a "wildcard" type, which can be used to allow definitions that do not match the explicitly declared "field" options.
-Any definition that does not match a field option will be checked against the "wildcard" type, for example you could set `wildcard = types.anything`.
+Records can optionally be declared with a "wildcard" type, which can be used to allow definitions that do not match the explicitly declared fields.
+Any definition that does not match a field will be checked against the "wildcard" type, for example you could set `wildcard = types.anything`.
 
     ::: {.info}
     A wildcard record with no fields can be thought of as equivialent to `types.attrsOf`!
