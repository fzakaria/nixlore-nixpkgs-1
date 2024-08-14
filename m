From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Add `optionalFields`
Date: Wed, 14 Aug 2024 17:55:23 +0000
Message-ID: <334680.patch.8dad01e8bd07@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/8dad01e8bd07335f6337ecbd3bf643e0ac3f1a4c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  8 ++++
 .../modules/declare-record-optional-field.nix | 20 +++++++++
 lib/tests/modules/define-record-mike.nix      |  7 ++++
 lib/types/record.nix                          | 41 +++++++++++++++----
 4 files changed, 68 insertions(+), 8 deletions(-)
 create mode 100644 lib/tests/modules/declare-record-optional-field.nix
 create mode 100644 lib/tests/modules/define-record-mike.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index d768c0f4e1c5..b87363c866c6 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -178,6 +178,14 @@ checkConfigOutput '^2016$' config.people.alice.nixerSince ./declare-record-wildc
 # record wildcard field
 checkConfigOutput '^true$' config.people.alice.mechKeyboard ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
 
+# record definition without corresponding field
+checkConfigError 'A definition for option .people.mike. has an unknown field' config.people.mike.age ./declare-record.nix ./define-record-mike.nix
+# record optional field without definition
+checkConfigError "attribute 'age' in selection path 'config.people.alice.age' not found" config.people.alice.age ./declare-record-optional-field.nix ./define-record-alice.nix
+# record optional field with definition
+checkConfigOutput '^27$' config.people.mike.age ./declare-record-optional-field.nix ./define-record-mike.nix
+
+
 
 if false; then
 
diff --git a/lib/tests/modules/declare-record-optional-field.nix b/lib/tests/modules/declare-record-optional-field.nix
new file mode 100644
index 000000000000..669578610eeb
--- /dev/null
+++ b/lib/tests/modules/declare-record-optional-field.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOption types;
+
+  person = types.record {
+    fields = {
+      nixerSince = mkOption { type = types.int; };
+      name = mkOption { type = types.str; };
+    };
+    optionalFields = {
+      age = mkOption { type = types.ints.unsigned; };
+    };
+    wildcard = mkOption { type = types.bool; };
+  };
+
+in
+{
+  options.people = mkOption { type = types.attrsOf person; };
+}
diff --git a/lib/tests/modules/define-record-mike.nix b/lib/tests/modules/define-record-mike.nix
new file mode 100644
index 000000000000..4ed4cd49237e
--- /dev/null
+++ b/lib/tests/modules/define-record-mike.nix
@@ -0,0 +1,7 @@
+{
+  people.mike = {
+    nixerSince = 2020;
+    name = "Mike";
+    age = 27;
+  };
+}
diff --git a/lib/types/record.nix b/lib/types/record.nix
index d6b710b73023..849272e3899a 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -14,12 +14,14 @@ let
     ;
 
   record =
-    args@{
-      fields,
+    {
+      fields ? { },
+      optionalFields ? { },
       wildcard ? null,
-    }:
+    }@args:
+    # TODO: assert that at least one arg is provided, i.e. args != { }
     let
-      fields = mapAttrs (
+      checkFields = mapAttrs (
         name: value:
         if value._type or null != "option" then
           throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkOption`."
@@ -29,7 +31,10 @@ let
           throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
         else
           value
-      ) args.fields;
+      );
+      fields' = checkFields fields;
+      # TODO: should we also check optionalFields have no default?
+      optionalFields' = checkFields optionalFields;
       wildcard =
         if args.wildcard or null == null then
           null
@@ -69,8 +74,27 @@ let
                 }
               )).mergedValue
             )
-          ) fields;
-          extraData = removeAttrs data (attrNames fields);
+          ) fields';
+          optionalFieldValues = lib.concatMapAttrs (
+            fieldName: fieldOption:
+            builtins.addErrorContext
+              "while evaluating the optional field `${fieldName}' of option `${showOption loc}'"
+              (
+                let
+                  opt = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
+                    data.${fieldName} or [ ]
+                    # TODO: surely defaults make no sense for optional fields?
+                    # And doesn't mergeDefinitions do this internally, anyway?
+                    ++ optional (fieldOption ? default) {
+                      value = fieldOption.default;
+                      file = "the default value of option ${showOption loc}";
+                    }
+                  );
+                in
+                lib.optionalAttrs opt.isDefined { ${fieldName} = opt.mergedValue; }
+              )
+          ) optionalFields';
+          extraData = removeAttrs data (attrNames fields' ++ attrNames optionalFields');
         in
         if wildcard == null then
           if extraData == { } then
@@ -79,13 +103,14 @@ let
             throw "A definition for option `${showOption loc}' has an unknown field."
         else
           requiredFieldValues
+          // optionalFieldValues
           // mapAttrs (
             fieldName: fieldDefs:
             builtins.addErrorContext
               "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
               ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
           ) extraData;
-      nestedTypes = fields // {
+      nestedTypes = fields' // {
         # potential collision with `_wildcard` field
         # TODO: should we prevent fields from having a wildcard?
         _wildcard = wildcard;
