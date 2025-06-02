From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/types: init types.setWith
Date: Mon, 02 Jun 2025 07:55:47 +0000
Message-ID: <413162.patch.a556dbd6fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <413162@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162/commits/a556dbd6fbbc8436b66b6009c6567364a0fde281
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |   7 ++
 lib/tests/modules/set-with-str-mergable.nix   |  24 +++++
 .../modules/set-with-str-non-mergable.nix     |  29 +++++
 lib/tests/modules/set-with-str.nix            |  17 +++
 .../set-with-submodule-default-keys.nix       |  48 +++++++++
 .../set-with-submodule-explicit-keys.nix      |  54 ++++++++++
 ...et-with-submodule-key-with-merge-error.nix |  13 +++
 lib/tests/modules/set-with-submodule.nix      |  30 ++++++
 lib/types.nix                                 | 101 ++++++++++++++++++
 9 files changed, 323 insertions(+)
 create mode 100644 lib/tests/modules/set-with-str-mergable.nix
 create mode 100644 lib/tests/modules/set-with-str-non-mergable.nix
 create mode 100644 lib/tests/modules/set-with-str.nix
 create mode 100644 lib/tests/modules/set-with-submodule-default-keys.nix
 create mode 100644 lib/tests/modules/set-with-submodule-explicit-keys.nix
 create mode 100644 lib/tests/modules/set-with-submodule-key-with-merge-error.nix
 create mode 100644 lib/tests/modules/set-with-submodule.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 3b19c8c63f26..68d13131a2e0 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -139,6 +139,13 @@ checkConfigOutput '^true$' config.assertion ./gvariant.nix
 
 checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 
+checkConfigOutput 'true' config.result ./set-with-submodule.nix ./set-with-submodule-explicit-keys.nix
+checkConfigOutput 'true' config.result ./set-with-submodule.nix ./set-with-submodule-default-keys.nix
+checkConfigError 'The option .*\[definition 1-entry 1\].* was accessed but has no value defined.*' config.set ./set-with-submodule.nix ./set-with-submodule-key-with-merge-error.nix
+
+checkConfigOutput 'true' config.result ./set-with-str.nix ./set-with-str-mergable.nix
+checkConfigError 'The option .set\."\[definition key:.A.\]". has conflicting definition values' config.set ./set-with-str-non-mergable.nix
+
 # https://github.com/NixOS/nixpkgs/pull/131205
 # We currently throw this error already in `config`, but throwing in `config.wrong1` would be acceptable.
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.wrong1 ./error-mkOption-in-config.nix
diff --git a/lib/tests/modules/set-with-str-mergable.nix b/lib/tests/modules/set-with-str-mergable.nix
new file mode 100644
index 000000000000..c04d4feb53ab
--- /dev/null
+++ b/lib/tests/modules/set-with-str-mergable.nix
@@ -0,0 +1,24 @@
+{ config, ... }:
+{
+  imports = [
+    {
+      set = [
+        "foo"
+      ];
+    }
+    {
+      set = [
+        "bar"
+      ];
+    }
+    {
+      result =
+        assert
+          config.set == [
+            "bar"
+            "foo"
+          ];
+        true;
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-str-non-mergable.nix b/lib/tests/modules/set-with-str-non-mergable.nix
new file mode 100644
index 000000000000..8fee40611a04
--- /dev/null
+++ b/lib/tests/modules/set-with-str-non-mergable.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  imports = [
+    {
+      options.set = mkOption {
+        apply = v: lib.deepSeq v v;
+        type = types.setWith {
+          elemType = types.str;
+          # Every element has the same key
+          toKey = str: "A";
+        };
+      };
+    }
+    {
+      set = [
+        "foo"
+      ];
+    }
+    {
+      # Cannot merge because "foo" != "bar"
+      set = [
+        "bar"
+      ];
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-str.nix b/lib/tests/modules/set-with-str.nix
new file mode 100644
index 000000000000..cdc269258c47
--- /dev/null
+++ b/lib/tests/modules/set-with-str.nix
@@ -0,0 +1,17 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  imports = [
+    {
+      options.set = mkOption {
+        type = types.setWith {
+          elemType = types.str;
+          toKey = str: str;
+        };
+      };
+      options.result = mkOption { };
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-submodule-default-keys.nix b/lib/tests/modules/set-with-submodule-default-keys.nix
new file mode 100644
index 000000000000..30e5622c3c9f
--- /dev/null
+++ b/lib/tests/modules/set-with-submodule-default-keys.nix
@@ -0,0 +1,48 @@
+# Merge submodules by their individual key
+{ config, lib, ... }:
+{
+  imports = [
+    {
+      set = [
+        {
+          bar = "bar";
+          foo = "foo";
+          # -> key = "foobar";
+        }
+      ];
+    }
+    {
+      set = [
+        {
+          foo = "foo";
+          bar = "bar";
+          # -> key = "foobar";
+        }
+        {
+          key = "xx";
+        }
+      ];
+    }
+    {
+      set = lib.types.setRemove [
+        {
+          foo = "x";
+          bar = "x";
+          # -> remove key = "xx";
+        }
+      ];
+    }
+    {
+      result =
+        assert
+          config.set == [
+            {
+              foo = "foofoo";
+              bar = "barbar";
+              key = "foofoobarbar";
+            }
+          ];
+        true;
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-submodule-explicit-keys.nix b/lib/tests/modules/set-with-submodule-explicit-keys.nix
new file mode 100644
index 000000000000..70cf3e100d0c
--- /dev/null
+++ b/lib/tests/modules/set-with-submodule-explicit-keys.nix
@@ -0,0 +1,54 @@
+# Merge partially defined submodules by key
+{ config, lib, ... }:
+{
+  imports = [
+    {
+      set = [
+        # Partial submodule, can evaluate, because we set key explizitly,
+        # the default of the module would throw
+        {
+          key = "A";
+          foo = "foo";
+        }
+      ];
+    }
+    {
+      set = [
+        {
+          key = "A";
+          bar = "bar";
+        }
+      ];
+    }
+    {
+      set = [
+        {
+          key = "B";
+          foo = "foo";
+          bar = "bar";
+        }
+      ];
+    }
+    # Merge remove evaluates lazy
+    {
+      set = lib.types.setRemove [
+        {
+          key = "B";
+          foo = "foo";
+        }
+      ];
+    }
+    {
+      result =
+        assert
+          config.set == [
+            {
+              foo = "foo";
+              bar = "bar";
+              key = "A";
+            }
+          ];
+        true;
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-submodule-key-with-merge-error.nix b/lib/tests/modules/set-with-submodule-key-with-merge-error.nix
new file mode 100644
index 000000000000..8e984c043d8e
--- /dev/null
+++ b/lib/tests/modules/set-with-submodule-key-with-merge-error.nix
@@ -0,0 +1,13 @@
+{
+  imports = [
+    {
+      set = [
+        # Partial submodule, cannot evaluate
+        # Because the default 'key = config.foo + config.bar;'
+        {
+          foo = "foo";
+        }
+      ];
+    }
+  ];
+}
diff --git a/lib/tests/modules/set-with-submodule.nix b/lib/tests/modules/set-with-submodule.nix
new file mode 100644
index 000000000000..1b61ea7e33f6
--- /dev/null
+++ b/lib/tests/modules/set-with-submodule.nix
@@ -0,0 +1,30 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  imports = [
+    {
+      options.set = mkOption {
+        # Because tests dont pass --strict
+        apply = v: lib.deepSeq v v;
+        type = types.setWith {
+          elemType = types.submodule (
+            { config, ... }:
+            {
+              options.key = mkOption {
+                type = types.str;
+                # Default for the key depends on both 'foo' and ''bar'
+                default = config.foo + config.bar;
+              };
+              options.foo = mkOption { };
+              options.bar = mkOption { };
+            }
+          );
+          toKey = m: m.key;
+        };
+      };
+      options.result = mkOption { };
+    }
+  ];
+}
diff --git a/lib/types.nix b/lib/types.nix
index 591bcaf7dc9d..75835c0598ff 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -737,6 +737,107 @@ let
           nestedTypes.elemType = elemType;
         };
 
+      /**
+        TODO: Docs
+      */
+      setRemove = value: {
+        _type = "remove";
+        inherit value;
+      };
+
+      /**
+        TODO: Docs
+      */
+      setWith =
+        { elemType, toKey }:
+        mkOptionType {
+          name = "setOf";
+          description = "set of ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+          }";
+          descriptionClass = "composite";
+          # disable typeMerging because 'toKey' cannot be merged
+          typeMerge = t: null;
+          check = v: isList v || isType "remove" v;
+          merge =
+            loc: defs:
+            let
+              # Attribute set for efficient key lookup
+              removedKeys = lib.listToAttrs (
+                lib.concatLists (
+                  lib.imap1 (
+                    n: def:
+                    if !isType "remove" def.value then
+                      [ ]
+                    else
+                      imap1 (m: singleDef: rec {
+                        name = toKey value;
+                        value =
+                          (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
+                            {
+                              value = singleDef;
+                              file = def.file;
+                            }
+                          ]).mergedValue;
+                      }) def.value.value
+                  ) defs
+                )
+              );
+
+              definitionsByKey = zipAttrsWith (n: vs: vs) (
+                concatLists (
+                  lib.imap1 (
+                    n: def:
+                    if isType "remove" def.value then
+                      [ ]
+                    else
+                      imap1 (
+                        m: singleDef:
+                        let
+                          key =
+                            toKey
+                              (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
+                                {
+                                  value = singleDef;
+                                  file = def.file;
+                                }
+                              ]).mergedValue;
+                        in
+                        if removedKeys ? ${key} then
+                          { }
+                        else
+                          {
+                            ${key} = {
+                              value = singleDef;
+                              inherit (def) file;
+                            };
+                          }
+                      ) def.value
+                  ) (defs)
+                )
+              );
+              mergedByKey = lib.mapAttrsToList (
+                key: defs: (mergeDefinitions (loc ++ [ "[definition key:'${key}']" ]) elemType defs).optionalValue
+              ) definitionsByKey;
+
+              values = map (x: x.value) (filter (x: x ? value) (mergedByKey));
+            in
+            values;
+
+          emptyValue = {
+            value = [ ];
+          };
+          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "*" ]);
+          getSubModules = elemType.getSubModules;
+          substSubModules =
+            m:
+            setWith {
+              elemType = (elemType.substSubModules m);
+              inherit toKey;
+            };
+          nestedTypes.elemType = elemType;
+        };
+
       nonEmptyListOf =
         elemType:
         let
