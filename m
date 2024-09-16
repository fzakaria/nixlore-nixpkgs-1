From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Mon, 16 Sep 2024 18:52:18 +0000
Message-ID: <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/2f1bfe7b6e9efbc8c39b67dbd7823fcd8bdd7c65
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change restructures NixOS' `assertions` and `warnings` options to
be a freeform tree-shaped attribute set with `enable`-toggles for all
assertions.

The existing assertions and warnings are converted to their new format
by generating random attribute names and adding them to the set.
---
 nixos/doc/manual/redirects.json               |   6 +
 nixos/lib/testing/run.nix                     |   4 +-
 nixos/modules/image/repart.nix                |   2 +-
 nixos/modules/misc/assertions.nix             | 297 +++++++++++++++++-
 .../monitoring/prometheus/exporters.nix       |   1 -
 nixos/modules/system/activation/top-level.nix |   5 +-
 nixos/modules/tasks/network-interfaces.nix    |   1 -
 pkgs/build-support/testers/test/default.nix   |   7 +-
 8 files changed, 304 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 06582cf0d305..771960fcd1bb 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -271,6 +271,12 @@
   "ssec-testing-user-units": [
     "index.html#ssec-testing-user-units"
   ],
+  "test-opt-assertions.__flattened._.assertion": [
+    "index.html#test-opt-assertions.__flattened._.assertion"
+  ],
+  "test-opt-assertions.__flattened._.message": [
+    "index.html#test-opt-assertions.__flattened._.message"
+  ],
   "test-opt-containerDefaults": [
     "index.html#test-opt-containerDefaults"
   ],
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 0b35007f0c0b..822f72828219 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -190,7 +190,9 @@ in
       };
     test = lib.lazyDerivation {
       # lazyDerivation improves performance when only passthru items and/or meta are used.
-      derivation = lib.asserts.checkAssertWarn config.assertions config.warnings config.rawTestDerivation;
+      derivation =
+        lib.asserts.checkAssertWarn config.assertions.__flattened config.warnings.__flattened
+          config.rawTestDerivation;
       inherit (config) passthru meta;
     };
 
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index cfa90fd5f512..134dc8c8fc2c 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -394,7 +394,7 @@ in
               inherit fileSystems definitionsDirectory mkfsEnv;
             };
           in
-          lib.asserts.checkAssertWarn cfg.assertions cfg.warnings val;
+          lib.asserts.checkAssertWarn cfg.assertions.__flattened cfg.warnings.__flattened val;
 
         assertions = lib.mapAttrsToList (
           fileName: partitionConfig:
diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index e3adc2dcac46..e9267ccffabd 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -1,18 +1,176 @@
 { lib, ... }:
+let
+  collect' =
+    let
+      collect'' =
+        path: pred: value:
+        if pred value then
+          [ { inherit path value; } ]
+        else if lib.isAttrs value then
+          lib.concatMap ({ name, value }: collect'' (path ++ [ name ]) pred value) (lib.attrsToList value)
+        else
+          [ ];
+    in
+    collect'' [ ];
+in
 {
-
   options = {
-
     assertions = lib.mkOption {
-      type = lib.types.listOf lib.types.unspecified;
+      type =
+        let
+          assertionItemType = lib.types.submodule (
+            { config, ... }:
+            {
+              options = {
+                enable = lib.mkOption {
+                  description = ''
+                    Whether to enable this assertion.
+
+                    This option is mostly useful for users, in order to forcefully disable assertions they believe to be
+                    erroneous while waiting for someone to fix the assertion upstream.
+                  '';
+                  type = lib.types.bool;
+                  default = true;
+                  example = false;
+                };
+
+                assertion = lib.mkOption {
+                  description = "Condition to be asserted. If this is `false`, the evaluation will throw the error";
+                  type = lib.types.bool;
+                  example = false;
+                };
+
+                message = lib.mkOption {
+                  description = "The contents of the error message that should be shown upon triggering a false assertion";
+                  type = if config.lazy then lib.types.unspecified else lib.types.nonEmptyStr;
+                  example = "This is an example error message";
+                };
+
+                lazy = lib.mkOption {
+                  description = ''
+                    Whether to avoid evaluating the message contents until the assertion condition occurs.
+
+                    This will also disable typechecking.
+
+                    ::: {.note}
+                    We do not recommend you enable this. It is mostly intended for backwards compatibility.
+                    If you do need to enable it, make sure to double check that your `message` always will
+                    evaluate successfully whenever the assertion would trigger.
+                    :::
+                  '';
+                  type = lib.types.bool;
+                  default = false;
+                  example = true;
+                };
+              };
+            }
+          );
+
+          flattenedAssertionItemType = lib.types.submodule {
+            options = {
+              assertion = lib.mkOption {
+                type = lib.types.bool;
+                description = "Condition to be asserted. If this is `false`, the evaluation will throw the error";
+              };
+              message = lib.mkOption {
+                type = lib.types.nonEmptyStr;
+                description = "The contents of the error message that should be shown upon triggering a false assertion";
+              };
+            };
+          };
+
+          # This may be replaced when `types.record` or similar is available,
+          # see https://github.com/NixOS/nixpkgs/pull/334680
+          checkedAssertionItemType =
+            let
+              check = x: x ? assertion && x ? message;
+            in
+            lib.types.addCheck assertionItemType check;
+
+          nestedAssertionAttrsType =
+            with lib.types;
+            let
+              isBranchNode = x: x == { } || lib.any lib.isAttrs (lib.attrValues x);
+
+              nestedAssertionItemType =
+                (oneOf [
+                  checkedAssertionItemType
+                  (addCheck (attrsOf nestedAssertionItemType) isBranchNode)
+                ])
+                // {
+                  description = "nested attrs of (${assertionItemType.description})";
+                };
+            in
+            nestedAssertionItemType;
+
+          # Backwards compatibility for assertions that are still written as attrs inside a list.
+          #
+          # Unlike warnings where all messages are hidden behind `mkIf` statements, giving a relatively good guarantee
+          # that a message will evaluate correctly when it appears, assertions are present even when the condition holds.
+          # Some assertions might not expect their message to be evaluated unless the assertion fails, so we can't use
+          # the hash of the message for naming. Instead, we use a number derived from the order in which the assertions
+          # was discovered. This is not very stable, so it's not really recommended to use this name to set `enable = false`
+          coercedAssertionAttrs =
+            let
+              coerce = xs: {
+                legacy = lib.listToAttrs (
+                  lib.imap0 (i: assertion: lib.nameValuePair "anon-${toString i}" (assertion // { lazy = true; })) xs
+                );
+              };
+            in
+            with lib.types;
+            coercedTo (listOf (attrsOf unspecified)) coerce (
+              submodule (
+                { config, ... }: {
+                  freeformType = nestedAssertionAttrsType;
+                  options = {
+                    __flattened = lib.mkOption {
+                      type = listOf flattenedAssertionItemType;
+                      internal = true;
+                      description = ''
+                        All failed assertions collected down to a flat list, provided in the
+                        `{ assertion, message }` shape expected by `lib.asserts.checkAssertWarn`.
+                      '';
+                    };
+                  };
+
+                  config.__flattened = lib.mkForce (
+                    let
+                      assertionItems = collect' (x: lib.isAttrs x && x ? assertion && x ? enable && x ? message) (
+                        removeAttrs config [
+                          "__flattened"
+                          "_module"
+                        ]
+                      );
+
+                      failedAssertions = lib.filter (
+                        x: x.value.enable == true && x.value.assertion == false
+                      ) assertionItems;
+                    in
+                    map (x: {
+                      inherit (x.value) assertion;
+                      message = "assertions." + (lib.showAttrPath x.path) + ":\n" + x.value.message;
+                    }) failedAssertions
+                  );
+                }
+              )
+            );
+        in
+        coercedAssertionAttrs;
       internal = true;
-      default = [ ];
-      example = [
+      default = { };
+      example = lib.literalExpression ''
         {
-          assertion = false;
-          message = "you can't enable this for that reason";
+          programs.foo.dontUseSomeOption = {
+            assertion = !config.programs.foo.settings.someOption;
+            message = "You can't enable foo's someOption for some reason";
+          };
+          services.bar.mutuallyExclusiveWithFoo = {
+            assertion = config.services.bar.enable -> !config.programs.foo.enable;
+            message = "You can't use the 'foo' program if you're using the 'bar' service";
+          };
         }
-      ];
+      '';
       description = ''
         This option allows modules to express conditions that must
         hold for the evaluation of the system configuration to
@@ -21,16 +179,131 @@
     };
 
     warnings = lib.mkOption {
+      type =
+        let
+          warningItemType = lib.types.submodule {
+            options = {
+              enable = lib.mkOption {
+                description = ''
+                  Whether to enable this warning.
+
+                  This option is mostly useful for users, in order to forcefully disable warnings they believe to be
+                  erroneous while waiting for someone to fix the condition upstream.
+                '';
+                type = lib.types.bool;
+                default = true;
+                example = false;
+              };
+
+              condition = lib.mkOption {
+                description = "Condition that triggers the warning message. If this is `true`, the warning will be shown";
+                type = lib.types.bool;
+                example = true;
+              };
+
+              message = lib.mkOption {
+                description = "The contents of the warning message that should be shown upon triggering the condition";
+                type = lib.types.nonEmptyStr;
+                example = "This is an example warning message";
+              };
+            };
+          };
+
+          # This might be replaced when tagged submodules or similar are available,
+          # see https://github.com/NixOS/nixpkgs/pull/254790
+          checkedWarningItemType =
+            let
+              check = x: x ? condition && x ? message;
+            in
+            lib.types.addCheck warningItemType check;
+
+          nestedWarningAttrsType =
+            with lib.types;
+            let
+              isBranchNode = x: x == { } || lib.any lib.isAttrs (lib.attrValues x);
+
+              nestedWarningItemType =
+                (oneOf [
+                  checkedWarningItemType
+                  (addCheck (attrsOf nestedWarningItemType) isBranchNode)
+                ])
+                // {
+                  description = "nested attrs of (${warningItemType.description})";
+                };
+            in
+            nestedWarningItemType;
+
+          # Backwards compatibility for warnings that are still written as strings inside a list.
+          # The attribute name will be set to the sha256 sum of the warning message, e.g. `warnings."<sha256>" = { ... }`
+          coercedWarningAttrs =
+            let
+              coerce = xs: {
+                legacy = lib.listToAttrs (
+                  map (
+                    message:
+                    lib.nameValuePair (builtins.hashString "sha256" message) {
+                      inherit message;
+                      condition = true;
+                    }
+                  ) xs
+                );
+              };
+            in
+            with lib.types;
+            coercedTo (listOf str) coerce (
+              submodule (
+                { config, ... }: {
+                  freeformType = nestedWarningAttrsType;
+                  options = {
+                    __flattened = lib.mkOption {
+                      type = listOf str;
+                      internal = true;
+                      description = ''
+                        All triggered warnings collected down to a flat list of strings as
+                        expected by `lib.asserts.checkAssertWarn`.
+                      '';
+                    };
+                  };
+
+                  config.__flattened = lib.mkForce (
+                    let
+                      warningItems = collect' (x: lib.isAttrs x && x ? condition && x ? enable && x ? message) (
+                        removeAttrs config [
+                          "__flattened"
+                          "_module"
+                        ]
+                      );
+
+                      triggeredWarnings = lib.filter (
+                        x: x.value.enable == true && x.value.condition == true && lib.isString x.value.message
+                      ) warningItems;
+                    in
+                    map (x: "warnings." + (lib.showAttrPath x.path) + ":\n" + x.value.message) triggeredWarnings
+                  );
+                }
+              )
+            );
+        in
+        coercedWarningAttrs;
       internal = true;
-      default = [ ];
-      type = lib.types.listOf lib.types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
+      default = { };
+      example = lib.literalExpression ''
+        {
+          services.foo.deprecationNotice = {
+            condition = config.services.foo.enable;
+            message = "The `foo' service is deprecated and will go away soon!";
+          };
+          services.bar.otherWarning = {
+            condition = !config.services.bar.settings.importantOption;
+            message = "You might want to enable services.bar.settings.importantOption, or everything is going to break";
+          };
+        }
+      '';
       description = ''
         This option allows modules to show warnings to users during
         the evaluation of the system configuration.
       '';
     };
-
   };
   # impl of assertions is in
   # - <nixpkgs/nixos/modules/system/activation/top-level.nix>
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..3db00f77ce36 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -555,7 +555,6 @@ in
             `openFirewall' is set to `true'!
           '';
         }))
-        ++ config.services.prometheus.exporters.assertions;
         warnings = [
           (mkIf
             (
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 7ada1c4ae29f..91d9c71d69f9 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -74,8 +74,9 @@ let
     }
   );
 
-  # Handle assertions and warnings
-  baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
+  baseSystemAssertWarn =
+    lib.asserts.checkAssertWarn config.assertions.__flattened config.warnings.__flattened
+      baseSystem;
 
   # Replace runtime dependencies
   system =
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 06b38deff6b6..1cb9df1f500b 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1722,7 +1722,6 @@ in
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
 
   config = {
-
     warnings =
       (concatMap (i: i.warnings) interfaces)
       ++ (lib.optional (config.systemd.network.enable && cfg.useDHCP && !cfg.useNetworkd) ''
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 739f415d7670..8df65ed2a6c6 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -93,7 +93,12 @@ lib.recurseIntoAttrs {
           { hi, lib, ... }:
           {
             config = {
-              assertions = [ { assertion = hi; } ];
+              assertions = [
+                {
+                  assertion = hi;
+                  message = "hi must be true";
+                }
+              ];
             };
             options = {
               itsProofYay = lib.mkOption { };
