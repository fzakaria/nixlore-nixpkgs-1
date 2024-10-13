From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.platform: init platform constraints algebra
Date: Sun, 13 Oct 2024 11:05:15 +0000
Message-ID: <348238.patch.ed66e42db9cc@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/ed66e42db9cc2780a301657287c5060f346b5899
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we were able to express platform constraints in packages using e.g.

    meta.platforms = with lib.platforms; linux ++ darwin;

These platform checks only worked on a coarse level using lists of pre-defined
platform strings. It was not possible to express that only e.g. 64bit platforms
or that only GNU libcs are supported previously.

This introduces an algebra based on platform patterns which allows you to
express arbitrarily complex platform constraints using simple expressions
without needing to rely on `stdenv.*Platform.is*` bools.

Once this is in wide-spread use, it can be used for accurate rendering of
platform support in manuals and search sites.

It also removes the need for dependency on a package's `stdenv` for expressing
which platforms are broken as this can now be expressed using platform
constraints instead. This makes progress of potentially evaluating a package's
meta information independently of the package or its inputs.
---
 doc/doc-support/lib-function-docs.nix      |   4 +
 doc/redirects.json                         |   3 +
 lib/README.md                              |   3 +
 lib/default.nix                            |   2 +
 lib/platform.nix                           | 147 +++++++++++++++++++++
 lib/tests/platform-constraints-algebra.nix |  81 ++++++++++++
 nixos/doc/manual/redirects.json            |   3 +
 7 files changed, 243 insertions(+)
 create mode 100644 lib/platform.nix
 create mode 100644 lib/tests/platform-constraints-algebra.nix

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index bb81b50fddef..f3d9211dfc99 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -88,6 +88,10 @@
       name = "derivations";
       description = "miscellaneous derivation-specific functions";
     }
+    {
+      name = "platform";
+      description = "platform constraint algebra";
+    }
   ],
 }:
 
diff --git a/doc/redirects.json b/doc/redirects.json
index 4175d8ef4c91..414ac06c4229 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1,4 +1,7 @@
 {
+  "sec-functions-library-platform": [
+    "index.html#sec-functions-library-platform"
+  ],
   "chap-build-helpers-finalAttrs": [
     "index.html#chap-build-helpers-finalAttrs"
   ],
diff --git a/lib/README.md b/lib/README.md
index 1cf10670ecb2..14ac7580612a 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -136,6 +136,9 @@ path/tests/prop.sh
 
 # Run the lib.fileset tests
 fileset/tests.sh
+
+# Run the platform constraints algebra tests
+nix-instantiate --eval --strict tests/platform-constraints-algebra.nix
 ```
 
 ## Commit conventions
diff --git a/lib/default.nix b/lib/default.nix
index d45e6de0c33f..1577c2c6793a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -99,6 +99,8 @@ let
       # back-compat aliases
       platforms = self.systems.doubles;
 
+      platform = callLibs ./platform.nix;
+
       # linux kernel configuration
       kernel = callLibs ./kernel.nix;
 
diff --git a/lib/platform.nix b/lib/platform.nix
new file mode 100644
index 000000000000..f999fef30120
--- /dev/null
+++ b/lib/platform.nix
@@ -0,0 +1,147 @@
+{ lib }:
+
+# This defines an algebra to express platform constraints using AND, OR and NOT
+# which behave like boolean operators but for platform properties.
+#
+# Examples:
+#
+# with lib.meta.platform.constraints;
+# OR [
+#   isLinux
+#   isDarwin
+# ]
+#
+# with lib.meta.platform.constraints;
+# AND [
+#   (OR [
+#     isLinux
+#     isDarwin
+#   ])
+#   (OR [
+#     isx86
+#     isAarch
+#   ])
+#   (NOT isMusl)
+# ]
+
+{
+  /**
+    A DSL to declare which platform properties constrain a package's function.
+    Many packages only work on some platforms, CPUs or other properties of a platform.
+    This DSL is how you declare those facts.
+    These constraints can be any property of a platform expressed as a platform pattern.
+    See `lib.meta.platformMatch` for more information about platform properties and platform matching.
+
+    Constraints can be combined with arbitrary complexity using the boolean operators `AND`, `OR` and `NOT`.
+
+    For convenience, `lib.systems.inspect.patterns` and `lib.systems.inspect.platformPatterns` are also available in this set.
+
+    `evalConstraints` evaluates a platform constraints expression into a single boolean value for a given platform.
+
+    # Examples
+    :::{.example}
+    ## `lib.meta.platform.constraints` simple usage example
+
+    This will only match Linux platforms:
+
+    ```
+    lib.meta.platform.constraints.isLinux
+    ```
+
+    :::
+
+    :::{.example}
+    ## `lib.meta.platform.constraints` complex usage example
+
+    This is (made up, nonsensical) example of a more complex expression:
+
+    ```nix
+    with lib.meta.platform.constraints;
+    AND [
+      NONE
+      (OR [
+        isLinux
+        isDarwin
+        (AND [
+          isLittleEndian
+          is64bit
+          (OR [ isMusl ])
+        ])
+        NONE
+        {
+          cpu = { family = "myWeirdArch"; };
+        };
+      ])
+    ];
+    ```
+
+    :::
+  */
+  constraints =
+    rec {
+      OR = value: {
+        __operation = "OR";
+        inherit value;
+      };
+      AND = value: {
+        __operation = "AND";
+        inherit value;
+      };
+      NOT = value: {
+        __operation = "NOT";
+        value = [ value ]; # Also make this a list for simplicity
+      };
+
+      ANY = { };
+      NONE = NOT ANY;
+    }
+    # Put patterns in this set for convenient use
+    // lib.systems.inspect.patterns
+    # Platform patterns too. We can just do this because platforms (i.e. `hostPlatform`) have all of these
+    # mashed together too.
+    // lib.systems.inspect.platformPatterns;
+
+  /**
+    Evaluates a platform constraints expression into a boolean value for a given platform similar to how `lib.meta.platformMatch` performs checks for a single constraint.
+    Because this uses `lib.meta.platformMatch` internally, it supports the same set of platform properties.
+    This is intended to be used with `lib.platform.constraints` and supports its boolean operators.
+
+    # Inputs
+
+    `platform`
+    : 1\. The platform to run the constraint checks against
+
+    `constraints`
+    : 2\. A platform constraints expression to check the platform with
+
+    # Examples
+    :::{.example}
+    ## `lib.platform.evaluateConstraints` usage example
+
+    This evaluates to true because `aarch64-linux` matches the `isLinux` constraint `OR`'d with `isDarwin` (which does not match):
+
+    ```
+    lib.platform.evalConstraints "aarch64-linux" (with lib.platform.constraints; OR [ isLinux isDarwin ])
+    ```
+
+    :::
+
+  */
+  evalConstraints =
+    platform: initialValue:
+    let
+      operations = {
+        OR = lib.any lib.id;
+        AND = lib.all lib.id;
+        NOT = x: !(lib.head x); # We have a list with one value
+      };
+      platformMatch' = lib.meta.platformMatch platform;
+      recurse =
+        expression:
+        if expression ? __operation then
+          operations.${expression.__operation} (map recurse expression.value)
+        else
+          platformMatch' expression;
+    in
+    recurse initialValue;
+}
diff --git a/lib/tests/platform-constraints-algebra.nix b/lib/tests/platform-constraints-algebra.nix
new file mode 100644
index 000000000000..ca5edd1a9b52
--- /dev/null
+++ b/lib/tests/platform-constraints-algebra.nix
@@ -0,0 +1,81 @@
+let
+  lib = import ./..;
+
+  exampleSystem = lib.systems.elaborate "aarch64-darwin";
+in
+lib.runTests (
+  {
+    test_evalPatternMatch_AND = {
+      expr =
+        with lib.platform.constraints;
+        lib.platform.evalConstraints exampleSystem (AND [
+          is64bit
+          is32bit
+        ]);
+      expected = false;
+    };
+    test_evalPatternMatch_AND_is_noop = {
+      expr =
+        with lib.platform.constraints;
+        lib.platform.evalConstraints exampleSystem (AND [ is64bit ]);
+      expected = true;
+    };
+    test_evalPatternMatch_OR = {
+      expr =
+        with lib.platform.constraints;
+        lib.platform.evalConstraints exampleSystem (OR [
+          is64bit
+          is32bit
+        ]);
+      expected = true;
+    };
+    test_evalPatternMatch_OR_is_noop = {
+      expr =
+        with lib.platform.constraints;
+        lib.platform.evalConstraints exampleSystem (OR [ is64bit ]);
+      expected = true;
+    };
+    test_evalPatternMatch_NOT = {
+      expr =
+        with lib.platform.constraints;
+        lib.platform.evalConstraints exampleSystem (NOT is64bit);
+      expected = false;
+    };
+
+    test_evalPatternMatch_ANY = {
+      expr = with lib.platform.constraints; lib.platform.evalConstraints exampleSystem ANY;
+      expected = true;
+    };
+    test_evalPatternMatch_NONE = {
+      expr = with lib.platform.constraints; lib.platform.evalConstraints exampleSystem NONE;
+      expected = false;
+    };
+  }
+  //
+    lib.mapAttrs'
+      (
+        system: expected:
+        lib.nameValuePair "test_evalPatternMatch_nested_combination_${system}" {
+          expr =
+            with lib.platform.constraints;
+            lib.platform.evalConstraints (lib.systems.elaborate system) (AND [
+              (NOT is32bit)
+              (OR [
+                isLinux
+                isFreeBSD
+              ])
+            ]);
+          inherit expected;
+        }
+      )
+      {
+        aarch64-darwin = false;
+        aarch64-linux = true;
+        armv7l-linux = false;
+        armv7l-darwin = false;
+        x86_64-linux = true;
+        x86_64-freebsd = true;
+        aarch64-freebsd = true;
+        i686-freebsd = false;
+      }
+)
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 95470dcdb816..0eb85ec62d40 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -98,6 +98,9 @@
   "sec-contributing-devmode": [
     "index.html#sec-contributing-devmode"
   ],
+  "sec-functions-library-platform": [
+    "index.html#sec-functions-library-platform"
+  ],
   "sec-mattermost": [
     "index.html#sec-mattermost"
   ],
