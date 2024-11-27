From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] [wip] modulePathSpec parser
Date: Wed, 27 Nov 2024 20:55:30 +0000
Message-ID: <359668.patch.ae6cf4ed3d20@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/ae6cf4ed3d20f4544442ebc9aebd8d1331a2b2af
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix            | 57 +++++++++++++++++++++++-
 lib/tests/rename-spect.nix | 91 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 147 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/rename-spect.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 855ffaf25ed8..8e2de01fac9f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1263,13 +1263,66 @@ let
       (opt.highestPrio or defaultOverridePriority)
       (f opt.value);
 
+  # Transforms an expression like
+  # {
+  #   foo = {
+  #     bar = "from";
+  #     baz = "to";
+  #   };
+  # }
+  #
+  # into
+  #
+  # [
+  #   {
+  #     name = "from";
+  #     value = [ "foo" "bar" ];
+  #   }
+  #   {
+  #     name = "to";
+  #     value = [ "foo" "baz" ];
+  #   }
+  # ]
+  #
+  # TODO modulePathSpec
+  processAttr = prefix: name: value: # prefix -> previousPath, value -> next?
+    let
+      # Null means root
+      newPrefix = prefix ++ lib.optional (name != null) name; # currentPath
+    in
+    if lib.isString value # Any string value is a terminator
+    then [ (lib.nameValuePair value newPrefix) ] # TODO alternatively do regular map and check the type later?
+    else
+      let
+        names = lib.attrNames value;
+      in
+        if lib.length names == 1
+        then
+          let
+            name = lib.head names;
+          in processAttr newPrefix name value.${name}
+        else
+          # In theory, you could have more than one "to" or "from" but that
+          # would just be an invalid spec. Checking this is more complexity than
+          # it's woth.
+        lib.concatMap (name: processAttr newPrefix name value.${name}) names;
+
+
+  # {
+  #   foo.bar = "from";
+  #   baz.quux = "to";
+  # }
+  transformRenameSpec = spec: lib.listToAttrs (processAttr [ ] null spec);
+
   /*
     Return a module that help declares an option that has been renamed.
     When a value is defined for the old option, it is forwarded to the `to` option.
    */
   doRename = {
+    # A specification for from and to
+    spec,
     # List of strings representing the attribute path of the old option.
-    from,
+    from, # TODO extract from spec
     # List of strings representing the attribute path of the new option.
     to,
     # Boolean, whether the old option is to be included in documentation.
@@ -1559,6 +1612,8 @@ private //
     defaultOrderPriority
     defaultOverridePriority
     defaultPriority
+    transformRenameSpec
+    processAttr
     doRename
     evalModules
     evalOptionValue  # for use by lib.types
diff --git a/lib/tests/rename-spect.nix b/lib/tests/rename-spect.nix
new file mode 100644
index 000000000000..063968286360
--- /dev/null
+++ b/lib/tests/rename-spect.nix
@@ -0,0 +1,91 @@
+let
+  lib = import ../default.nix;
+in
+
+lib.runTests {
+  testProcessAttrImmediate = {
+    expr = lib.modules.processAttr [ ] "foo" "from";
+    expected = [
+      {
+        name = "from";
+        value = [ "foo" ];
+      }
+    ];
+  };
+  testProcessAttrNested1 = {
+    expr = lib.modules.processAttr [ ] "foo" { bar = "from"; };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+        ];
+      }
+    ];
+  };
+  testProcessAttrNestedInSame = {
+    expr = lib.modules.processAttr [ ] "foo" {
+      bar = "from";
+      baz = "to";
+    };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+        ];
+      }
+      {
+        name = "to";
+        value = [
+          "foo"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testProcessAttrNestedInSameDeeper = {
+    expr = lib.modules.processAttr [ ] "foo" {
+      common.prefix.bar = "from";
+      common.prefix.baz = "to";
+    };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "common"
+          "prefix"
+          "bar"
+        ];
+      }
+      {
+        name = "to";
+        value = [
+          "foo"
+          "common"
+          "prefix"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testRenameSpec = {
+    expr = lib.modules.transformRenameSpec {
+      foo.bar = "from";
+      baz.quux = "to";
+    };
+    expected = {
+      from = [
+        "foo"
+        "bar"
+      ];
+      to = [
+        "baz"
+        "quux"
+      ];
+    };
+  };
+}
