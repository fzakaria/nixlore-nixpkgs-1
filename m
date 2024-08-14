From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] WIP lib.types.record: deconstructing submodule
Date: Wed, 14 Aug 2024 17:55:20 +0000
Message-ID: <334680.patch.fef8b1194433@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/fef8b1194433dfea44af0c547276bbe56e8fc93a
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  26 +++++
 .../modules/declare-record-bad-default.nix    |  20 ++++
 lib/tests/modules/declare-record-wildcard.nix |  17 +++
 lib/tests/modules/declare-record.nix          |  20 ++++
 .../modules/define-record-alice-prefs.nix     |  10 ++
 lib/tests/modules/define-record-alice.nix     |   6 +
 lib/tests/modules/define-record-bob.nix       |   6 +
 lib/tests/modules/define-record-mallory.nix   |   6 +
 lib/types.nix                                 |   2 +-
 lib/types/record.nix                          | 104 ++++++++++++++++++
 10 files changed, 216 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/declare-record-bad-default.nix
 create mode 100644 lib/tests/modules/declare-record-wildcard.nix
 create mode 100644 lib/tests/modules/declare-record.nix
 create mode 100644 lib/tests/modules/define-record-alice-prefs.nix
 create mode 100644 lib/tests/modules/define-record-alice.nix
 create mode 100644 lib/tests/modules/define-record-bob.nix
 create mode 100644 lib/tests/modules/define-record-mallory.nix
 create mode 100644 lib/types/record.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbccd8172f6..d768c0f4e1c5 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -157,6 +157,30 @@ checkConfigError() {
     fi
 }
 
+# record field
+checkConfigOutput '^"Alice"$' config.people.alice.name ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+checkConfigOutput '^2019$' config.people.bob.nixerSince ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+
+# record field type error
+checkConfigError 'A definition for option .people.mallory.nixerSince. is not of type .signed integer.. Definition values' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
+checkConfigError 'define-record-mallory.nix.: "beginning of time"' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
+
+# record field default
+checkConfigOutput '^true$' config.people.bob.isCool ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+
+# record field bad default definition
+checkConfigError 'In .the default value of option people.mallory.: "yeah"' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+checkConfigError 'A definition for option .people.mallory.isCool. is not of type .boolean.. Definition values:' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+
+# record field works in presence of wildcard
+checkConfigOutput '^2016$' config.people.alice.nixerSince ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+# record wildcard field
+checkConfigOutput '^true$' config.people.alice.mechKeyboard ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+
+if false; then
+
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
@@ -782,6 +806,8 @@ checkConfigOutput '^true$' config.v2checkedPass ./add-check.nix
 checkConfigError 'A definition for option .* is not of type .attribute set of signed integer.*' config.v2checkedFail ./add-check.nix
 
 
+fi
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/declare-record-bad-default.nix b/lib/tests/modules/declare-record-bad-default.nix
new file mode 100644
index 000000000000..e8e9ee747a6a
--- /dev/null
+++ b/lib/tests/modules/declare-record-bad-default.nix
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
+      isCool = mkOption {
+        type = types.bool;
+        default = "yeah";
+      };
+    };
+  };
+
+in
+{
+  options.people = mkOption { type = types.attrsOf person; };
+}
diff --git a/lib/tests/modules/declare-record-wildcard.nix b/lib/tests/modules/declare-record-wildcard.nix
new file mode 100644
index 000000000000..e514f3c560fe
--- /dev/null
+++ b/lib/tests/modules/declare-record-wildcard.nix
@@ -0,0 +1,17 @@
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
+    wildcard = mkOption { type = types.bool; };
+  };
+
+in
+{
+  options.people = mkOption { type = types.attrsOf person; };
+}
diff --git a/lib/tests/modules/declare-record.nix b/lib/tests/modules/declare-record.nix
new file mode 100644
index 000000000000..70e88c3231f9
--- /dev/null
+++ b/lib/tests/modules/declare-record.nix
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
+      isCool = mkOption {
+        type = types.bool;
+        default = true;
+      };
+    };
+  };
+
+in
+{
+  options.people = mkOption { type = types.attrsOf person; };
+}
diff --git a/lib/tests/modules/define-record-alice-prefs.nix b/lib/tests/modules/define-record-alice-prefs.nix
new file mode 100644
index 000000000000..f15db2c56c4f
--- /dev/null
+++ b/lib/tests/modules/define-record-alice-prefs.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+{
+  people.alice = {
+    nixerSince = 2016;
+    name = "Alice";
+    hiRes = true;
+    mechKeyboard = true;
+    spiders = false;
+  };
+}
diff --git a/lib/tests/modules/define-record-alice.nix b/lib/tests/modules/define-record-alice.nix
new file mode 100644
index 000000000000..4c72e3933d7d
--- /dev/null
+++ b/lib/tests/modules/define-record-alice.nix
@@ -0,0 +1,6 @@
+{
+  people.alice = {
+    nixerSince = 2016;
+    name = "Alice";
+  };
+}
diff --git a/lib/tests/modules/define-record-bob.nix b/lib/tests/modules/define-record-bob.nix
new file mode 100644
index 000000000000..c9105b3995f7
--- /dev/null
+++ b/lib/tests/modules/define-record-bob.nix
@@ -0,0 +1,6 @@
+{
+  people.bob = {
+    nixerSince = 2019;
+    name = "Bob";
+  };
+}
diff --git a/lib/tests/modules/define-record-mallory.nix b/lib/tests/modules/define-record-mallory.nix
new file mode 100644
index 000000000000..883af8bd6ce1
--- /dev/null
+++ b/lib/tests/modules/define-record-mallory.nix
@@ -0,0 +1,6 @@
+{
+  people.mallory = {
+    nixerSince = "beginning of time";
+    name = "Bobby";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 6b51f9254a00..2b09bb8404ae 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1632,7 +1632,7 @@ let
         merged = a.typeMerge b.functor;
       in
       if merged == null then setType "merge-error" { error = "Cannot merge types"; } else merged;
-  };
+  } // import ./types/record.nix { inherit lib; };
 
 in
 outer_types // outer_types.types
diff --git a/lib/types/record.nix b/lib/types/record.nix
new file mode 100644
index 000000000000..7b90723351af
--- /dev/null
+++ b/lib/types/record.nix
@@ -0,0 +1,104 @@
+{ lib }:
+
+let
+  inherit (lib)
+    mapAttrs
+    zipAttrsWith
+    removeAttrs
+    attrNames
+    showOption
+    mergeDefinitions
+    mkOptionType
+    isAttrs
+    ;
+
+  record =
+    args@{
+      fields,
+      wildcard ? null,
+    }:
+    let
+      fields = mapAttrs (
+        name: value:
+        if value._type or null != "option" then
+          throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkOption`."
+        else if value ? apply then
+          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
+        else if value ? readOnly then
+          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
+        else
+          value
+      ) args.fields;
+      wildcard =
+        if args.wildcard or null == null then
+          null
+        else if args.wildcard._type or null != "option" then
+          throw "Record wildcard must be declared with `mkOption`."
+        else if args.wildcard ? apply then
+          throw "Records do not support options with `apply`, but wildcard has `apply`."
+        else
+          args.wildcard;
+    in
+    mkOptionType {
+      name = "record";
+      description = if wildcard == null then "record" else "open record of ${wildcard.description}";
+      descriptionClass = if wildcard == null then "noun" else "composite";
+      check = isAttrs;
+      merge =
+        loc: defs:
+        let
+          data = zipAttrsWith (name: values: values) (
+            map (
+              def:
+              mapAttrs (_fieldName: fieldValue: {
+                inherit (def) file;
+                value = fieldValue;
+              }) def.value
+            ) defs
+          );
+          requiredFieldValues = mapAttrs (
+            fieldName: fieldOption:
+            builtins.addErrorContext ("while evaluating the field `${fieldName}' of option `${showOption loc}'")
+              (
+                (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
+                  data.${fieldName} or [ ]
+                  ++ (
+                    if fieldOption ? default then
+                      [
+                        {
+                          value = fieldOption.default;
+                          file = "the default value of option ${showOption loc}";
+                        }
+                      ]
+                    else
+                      [ ]
+                  )
+                )).mergedValue
+              )
+          ) fields;
+          extraData = removeAttrs data (attrNames fields);
+        in
+        if wildcard == null then
+          if extraData == { } then
+            requiredFieldValues
+          else
+            throw "A definition for option `${showOption loc}' has an unknown field."
+        else
+          requiredFieldValues
+          // mapAttrs (
+            fieldName: fieldDefs:
+            builtins.addErrorContext (
+              "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
+            ) ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
+          ) extraData;
+      nestedTypes = fields // {
+        # potential collision with `_wildcard` field
+        _wildcard = wildcard;
+      };
+    };
+
+in
+# public
+{
+  inherit record;
+}
