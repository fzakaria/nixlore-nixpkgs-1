From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] More tests and fixes
Date: Thu, 29 Aug 2024 20:54:55 +0000
Message-ID: <338267.patch.fecb526ad34b@nixpkgs.nixlore.dev>
In-Reply-To: <338267@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267/commits/fecb526ad34b12ee812bccea1a742e4bc6aa19ed
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/meta-types.nix            |  55 ++++---
 pkgs/stdenv/generic/problems.nix              | 117 +++++++++-----
 .../problems/cases/no-message/default.nix     |  22 +++
 .../problems/cases/no-message/expected-stderr |   5 +
 .../cases/no-problems-description/default.nix |  19 +++
 .../no-problems-description/expected-stderr   |   1 +
 .../cases/no-problems-fod/default.nix         |  21 +++
 .../cases/no-problems-fod/expected-stderr     |   1 +
 .../no-problems-team-maintainer/default.nix   |  21 +++
 .../expected-stderr                           |   1 +
 .../problems/cases/no-problems/default.nix    |   8 +-
 .../cases/non-attrs-problem/default.nix       |  23 +++
 .../cases/non-attrs-problem/expected-stderr   |   6 +
 .../problems/cases/problem-urls/default.nix   |  28 ++++
 .../cases/problem-urls/expected-stderr        |  31 ++++
 pkgs/test/problems/default.nix                |   3 +
 pkgs/test/problems/unit.nix                   | 153 ++++++++++++++++++
 17 files changed, 448 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/test/problems/cases/no-message/default.nix
 create mode 100644 pkgs/test/problems/cases/no-message/expected-stderr
 create mode 100644 pkgs/test/problems/cases/no-problems-description/default.nix
 create mode 100644 pkgs/test/problems/cases/no-problems-description/expected-stderr
 create mode 100644 pkgs/test/problems/cases/no-problems-fod/default.nix
 create mode 100644 pkgs/test/problems/cases/no-problems-fod/expected-stderr
 create mode 100644 pkgs/test/problems/cases/no-problems-team-maintainer/default.nix
 create mode 100644 pkgs/test/problems/cases/no-problems-team-maintainer/expected-stderr
 create mode 100644 pkgs/test/problems/cases/non-attrs-problem/default.nix
 create mode 100644 pkgs/test/problems/cases/non-attrs-problem/expected-stderr
 create mode 100644 pkgs/test/problems/cases/problem-urls/default.nix
 create mode 100644 pkgs/test/problems/cases/problem-urls/expected-stderr
 create mode 100644 pkgs/test/problems/unit.nix

diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
index e605996774b1..35243c546f29 100644
--- a/pkgs/stdenv/generic/meta-types.nix
+++ b/pkgs/stdenv/generic/meta-types.nix
@@ -24,7 +24,9 @@ let
     mapAttrs
     ;
   isTypeDef = t: isAttrs t && t ? name && isString t.name && t ? verify && isFunction t.verify;
+  pretty = lib.generators.toPretty { indent = "    "; };
 
+  # TODO: Add errors to all types
 in
 lib.fix (self: {
   string = {
@@ -67,13 +69,21 @@ lib.fix (self: {
     t:
     assert isTypeDef t;
     let
-      inherit (t) verify;
+      inherit (t) verify errors;
     in
     {
       name = "attrsOf<${t.name}>";
       verify =
         # attrsOf<any> can be optimised to just isAttrs
         if t == self.any then isAttrs else attrs: isAttrs attrs && all verify (attrValues attrs);
+      errors =
+        ctx: attrs:
+        if !isAttrs attrs then
+          [ "${ctx}: Invalid value; expected an attribute set, got\n    ${pretty attrs}" ]
+        else
+          concatMap (name: lib.optionals (!verify attrs.${name}) (errors "${ctx}.${name}" attrs.${name})) (
+            attrNames attrs
+          );
     };
 
   listOf =
@@ -118,29 +128,30 @@ lib.fix (self: {
     in
     {
       name = "record";
-      verify = v: all (k: fieldVerifiers ? ${k} && fieldVerifiers.${k} v.${k}) (attrNames v);
+      verify = v: isAttrs v && all (k: fieldVerifiers ? ${k} && fieldVerifiers.${k} v.${k}) (attrNames v);
       errors =
         ctx: v:
-        concatMap (
-          k:
-          if fieldVerifiers ? ${k} then
-            if fieldVerifiers.${k} v.${k} then
-              [ ]
+        if !isAttrs v then
+          [ "${ctx}: Invalid value; expected attribute set, got\n    ${pretty v}" ]
+        else
+          concatMap (
+            k:
+            if fieldVerifiers ? ${k} then
+              if fieldVerifiers.${k} v.${k} then
+                [ ]
+              else
+                (fields.${k}.errors or (ctx': v': [
+                  "${ctx'}: Invalid value; expected ${fields.${k}.name}, got\n    ${pretty v'}"
+                ])
+                )
+                  (ctx + ".${k}")
+                  v.${k}
             else
-              (fields.${k}.errors or (ctx': v': [
-                "${ctx'}: Invalid value; expected ${fields.${k}.name}, got\n    ${
-                  lib.generators.toPretty { indent = "    "; } v'
-                }"
-              ])
-              )
-                (ctx + ".${k}")
-                v.${k}
-          else
-            [
-              "${ctx}: key '${k}' is unrecognized; expected one of: \n  [${
-                concatMapStringsSep ", " (x: "'${x}'") (attrNames fields)
-              }]"
-            ]
-        ) (attrNames v);
+              [
+                "${ctx}: key '${k}' is unrecognized; expected one of: \n  [${
+                  concatMapStringsSep ", " (x: "'${x}'") (attrNames fields)
+                }]"
+              ]
+          ) (attrNames v);
     };
 })
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index a31d9902a0b2..13930a60e6b7 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -1,4 +1,15 @@
-# Implementation of RFC 127
+/*
+  This file implements everything around meta.problems, including:
+  - automaticProblems: Which problems get added automatically based on some condition
+  - configOptions: Module system options for config.problems
+  - problemsType: The check for meta.problems
+  - genHandlerSwitch: The logic to determine the handler for a specific problem based on config.problems
+  - genCheckProblems: The logic to determine which problems need to be handled and how the messages should look like
+
+  There are tests to cover pretty much this entire file, so please run them when making changes ;)
+
+      nix-build -A tests.problems
+*/
 
 { lib }:
 
@@ -40,6 +51,7 @@ rec {
     ;
 
   handlers = rec {
+    # Ordered from less to more
     levels = [
       "ignore"
       "warn"
@@ -173,6 +185,7 @@ rec {
               };
               config = {
                 assertions = [
+                  # TODO: Does it really matter if we let people specify this? Maybe not, so consider removing this assertion
                   {
                     assertion = !(config.package != null && config.name != null);
                     message = ''A matcher cannot match on both a package and problem name as this would not be a wildcard, for that use `problems.handlers = { ${toString config.package}.${toString config.name} = "${toString config.handler}"; };` instead'';
@@ -212,6 +225,7 @@ rec {
       inherit (types)
         str
         listOf
+        attrsOf
         record
         enum
         ;
@@ -221,55 +235,57 @@ rec {
         message = str;
         urls = listOf str;
       };
+      simpleType = attrsOf subRecord;
     in
     {
       name = "problems";
       verify =
         v:
-        if v == { } then
-          true
-        else
-          let
-            kinds'' = groupBy (p: p) (mapAttrsToList (name: p: p.kind or name) v);
-          in
-          subRecord.verify v
-          && all (k: kinds.manual' ? ${k} && (kinds.unique' ? ${k} -> length kinds''.${k} == 1)) (
-            attrNames kinds''
+        v == { }
+        ||
+          simpleType.verify v
+          && all (problem: problem ? message) (attrValues v)
+          && (
+            let
+              kindGroups = groupBy (kind: kind) (mapAttrsToList (name: problem: problem.kind or name) v);
+            in
+            all (kind: kinds.manual' ? ${kind} && (kinds.unique' ? ${kind} -> length kindGroups.${kind} == 1)) (
+              attrNames kindGroups
+            )
           );
       errors =
         ctx: v:
         let
-          kinds'' = groupBy (p: p.kind) (
-            mapAttrsToList (name: p: {
+          kindGroups = groupBy (attrs: attrs.kind) (
+            mapAttrsToList (name: problem: {
               inherit name;
-              explicit = p ? kind;
-              kind = p.kind or name;
+              explicit = problem ? kind;
+              kind = problem.kind or name;
             }) v
           );
         in
-        concatLists (
-          mapAttrsToList (
-            name: p:
-            optional (!p ? message) "${ctx}.${name}: `.message` not specified"
-            ++ subRecord.errors "${ctx}.${name}" p
-          ) v
-        )
-        ++ concatLists (
-          mapAttrsToList (
-            k: ks:
-            optionals (!kinds.manual' ? ${k}) (
-              map (
-                k':
-                "${ctx}.${k'.name}: Problem kind ${k}, inferred from the problem name, is invalid; expected ${kindType.name}. You can specify an explicit problem kind with `${ctx}.${k'.name}.kind`"
-              ) (filter (k': !k'.explicit) ks)
-            )
-            ++
-              optional (kinds.unique' ? ${k} && length ks > 1)
-                "${ctx}: Problem kind ${k} should be unique, but is used for these problems: ${
-                  concatMapStringsSep ", " (k': k'.name) ks
-                }"
-          ) kinds''
-        );
+        if !simpleType.verify v then
+          simpleType.errors ctx v
+        else
+          concatLists (
+            mapAttrsToList (name: p: optional (!p ? message) "${ctx}.${name}: `.message` not specified") v
+          )
+          ++ concatLists (
+            mapAttrsToList (
+              k: ks:
+              optionals (!kinds.manual' ? ${k}) (
+                map (
+                  k':
+                  "${ctx}.${k'.name}: Problem kind ${k}, inferred from the problem name, is invalid; expected ${kindType.name}. You can specify an explicit problem kind with `${ctx}.${k'.name}.kind`"
+                ) (filter (k': !k'.explicit) ks)
+              )
+              ++
+                optional (kinds.unique' ? ${k} && length ks > 1)
+                  "${ctx}: Problem kind ${k} should be unique, but is used for these problems: ${
+                    concatMapStringsSep ", " (k': k'.name) ks
+                  }"
+            ) kindGroups
+          );
     };
 
   /*
@@ -382,6 +398,8 @@ rec {
             (filterAttrs (name: res: res != fallback))
           ];
         in
+        # Optimisation in case it's always the same handler,
+        # can propagate up for the entire switch to just be a string
         if specific == { } && isString fallback then
           fallback
         else
@@ -393,14 +411,25 @@ rec {
     in
     {
       inherit switch;
-      # Mainly for manual problems
       handlerForProblem =
-        pname: name: kind:
-        let
-          switch' = switch.kindSpecific.${kind} or switch.kindFallback or switch;
-          switch'' = switch'.nameSpecific.${name} or switch'.nameFallback or switch';
-        in
-        switch''.packageSpecific.${pname} or switch''.packageFallback or switch'';
+        if isString switch then
+          pname: name: kind:
+          switch
+        else
+          pname: name: kind:
+          let
+            switch' = switch.kindSpecific.${kind} or switch.kindFallback;
+          in
+          if isString switch' then
+            switch'
+          else
+            let
+              switch'' = switch'.nameSpecific.${name} or switch'.nameFallback;
+            in
+            if isString switch'' then
+              switch''
+            else
+              switch''.packageSpecific.${pname} or switch''.packageFallback;
     };
 
   genCheckProblems =
diff --git a/pkgs/test/problems/cases/no-message/default.nix b/pkgs/test/problems/cases/no-message/default.nix
new file mode 100644
index 000000000000..bc89ad823f5d
--- /dev/null
+++ b/pkgs/test/problems/cases/no-message/default.nix
@@ -0,0 +1,22 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      checkMeta = true;
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  meta.problems.removal = { };
+}
diff --git a/pkgs/test/problems/cases/no-message/expected-stderr b/pkgs/test/problems/cases/no-message/expected-stderr
new file mode 100644
index 000000000000..1fb1bdf450a6
--- /dev/null
+++ b/pkgs/test/problems/cases/no-message/expected-stderr
@@ -0,0 +1,5 @@
+(stack trace truncated; use '--show-trace' to show the full, detailed trace)
+
+error: Package ‘a-0’ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:20 has an invalid meta attrset:
+  - a.meta.problems.removal: `.message` not specified
+, refusing to evaluate.
diff --git a/pkgs/test/problems/cases/no-problems-description/default.nix b/pkgs/test/problems/cases/no-problems-description/default.nix
new file mode 100644
index 000000000000..66a201eab403
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-description/default.nix
@@ -0,0 +1,19 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+}
diff --git a/pkgs/test/problems/cases/no-problems-description/expected-stderr b/pkgs/test/problems/cases/no-problems-description/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-description/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/no-problems-fod/default.nix b/pkgs/test/problems/cases/no-problems-fod/default.nix
new file mode 100644
index 000000000000..5b7cb9fdb202
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-fod/default.nix
@@ -0,0 +1,21 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  outputHash = pkgs.lib.fakeHash;
+}
diff --git a/pkgs/test/problems/cases/no-problems-fod/expected-stderr b/pkgs/test/problems/cases/no-problems-fod/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-fod/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/no-problems-team-maintainer/default.nix b/pkgs/test/problems/cases/no-problems-team-maintainer/default.nix
new file mode 100644
index 000000000000..605bf0c2f696
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-team-maintainer/default.nix
@@ -0,0 +1,21 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.teams = [ "hello" ];
+  meta.description = "Some package";
+}
diff --git a/pkgs/test/problems/cases/no-problems-team-maintainer/expected-stderr b/pkgs/test/problems/cases/no-problems-team-maintainer/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/no-problems-team-maintainer/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/no-problems/default.nix b/pkgs/test/problems/cases/no-problems/default.nix
index f7b14483233d..2780c964ae4b 100644
--- a/pkgs/test/problems/cases/no-problems/default.nix
+++ b/pkgs/test/problems/cases/no-problems/default.nix
@@ -4,7 +4,12 @@ let
     system = "x86_64-linux";
     overlays = [ ];
     config = {
-      problems.handlers = { };
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
     };
   };
 in
@@ -12,4 +17,5 @@ pkgs.stdenvNoCC.mkDerivation {
   pname = "a";
   version = "0";
   meta.maintainers = [ "hello" ];
+  meta.description = "Some package";
 }
diff --git a/pkgs/test/problems/cases/non-attrs-problem/default.nix b/pkgs/test/problems/cases/non-attrs-problem/default.nix
new file mode 100644
index 000000000000..4be3e96d97dc
--- /dev/null
+++ b/pkgs/test/problems/cases/non-attrs-problem/default.nix
@@ -0,0 +1,23 @@
+{
+  nixpkgs,
+}:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      checkMeta = true;
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.problems.florp = true;
+}
diff --git a/pkgs/test/problems/cases/non-attrs-problem/expected-stderr b/pkgs/test/problems/cases/non-attrs-problem/expected-stderr
new file mode 100644
index 000000000000..00b079705d96
--- /dev/null
+++ b/pkgs/test/problems/cases/non-attrs-problem/expected-stderr
@@ -0,0 +1,6 @@
+(stack trace truncated; use '--show-trace' to show the full, detailed trace)
+
+error: Package ‘a-0’ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:19 has an invalid meta attrset:
+  - a.meta.problems.florp: Invalid value; expected attribute set, got
+    true
+, refusing to evaluate.
diff --git a/pkgs/test/problems/cases/problem-urls/default.nix b/pkgs/test/problems/cases/problem-urls/default.nix
new file mode 100644
index 000000000000..1674e046caf9
--- /dev/null
+++ b/pkgs/test/problems/cases/problem-urls/default.nix
@@ -0,0 +1,28 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.matchers = [
+        {
+          package = "a";
+          handler = "error";
+        }
+      ];
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.maintainers = [ "hello" ];
+  meta.description = "Some package";
+  meta.problems.removal = {
+    message = "Removed because of XYZ.";
+    urls = [
+      "https://example.com"
+      "https://anotherexample.com"
+    ];
+  };
+}
diff --git a/pkgs/test/problems/cases/problem-urls/expected-stderr b/pkgs/test/problems/cases/problem-urls/expected-stderr
new file mode 100644
index 000000000000..3b659f40d73e
--- /dev/null
+++ b/pkgs/test/problems/cases/problem-urls/expected-stderr
@@ -0,0 +1,31 @@
+(stack trace truncated; use '--show-trace' to show the full, detailed trace)
+
+error: Package ‘a-0’ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:20 has the following problems that must be acknowledged: [ "removal" ], refusing to evaluate.
+
+
+Package problems:
+
+- removal: Removed because of XYZ. (https://example.com, https://anotherexample.com)
+
+You can use it anyway by ignoring its problems, using one of the
+following methods:
+
+a) For `nixos-rebuild` you can add "warn" or "ignore" entries to
+  `nixpkgs.config.problems.handlers` inside configuration.nix,
+  like this:
+
+    {
+      nixpkgs.config.problems.handlers = {
+        a.removal = "warn";
+      };
+    }
+
+b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+  "warn" or "ignore" to `problems.handlers` in
+  ~/.config/nixpkgs/config.nix, like this:
+
+    {
+      problems.handlers = {
+        a.removal = "warn";
+      };
+    }
diff --git a/pkgs/test/problems/default.nix b/pkgs/test/problems/default.nix
index ceca483f0c2e..cd750df67ba9 100644
--- a/pkgs/test/problems/default.nix
+++ b/pkgs/test/problems/default.nix
@@ -7,7 +7,10 @@
 }:
 let
   nixpkgs = lib.cleanSource path;
+  unitResult = import ./unit.nix { inherit lib; };
 in
+assert lib.assertMsg (unitResult == [ ])
+  "problems/unit.nix failing: ${lib.generators.toPretty { } unitResult}";
 lib.mapAttrs (
   name: _:
   let
diff --git a/pkgs/test/problems/unit.nix b/pkgs/test/problems/unit.nix
new file mode 100644
index 000000000000..073ddaa12cfa
--- /dev/null
+++ b/pkgs/test/problems/unit.nix
@@ -0,0 +1,153 @@
+{ lib }:
+let
+  p = import ../../stdenv/generic/problems.nix { inherit lib; };
+
+  genHandlerTest =
+    let
+      slowReference =
+        config: package: name: kind:
+        # Try to find an explicit handler
+        (config.problems.handlers.${package} or { }).${name}
+          # Fall back, iterating through the matchers
+          or (lib.pipe config.problems.matchers [
+            # Find matches
+            (lib.filter (
+              matcher:
+              (matcher.name != null -> name == matcher.name)
+              && (matcher.kind != null -> kind == matcher.kind)
+              && (matcher.package != null -> package == matcher.package)
+            ))
+            # Extract handler level
+            (map (matcher: matcher.handler))
+            # Take the strongest matched handler level
+            (lib.foldl' p.handlers.max "ignore")
+          ]);
+
+      genValue =
+        f:
+        map
+          (
+            package:
+            map
+              (
+                name:
+                map (kind: f package name kind) [
+                  "k1"
+                  "k2"
+                  "k3"
+                ]
+              )
+              [
+                "n1"
+                "n2"
+                "n3"
+              ]
+          )
+          [
+            "p1"
+            "p2"
+            "p3"
+          ];
+
+    in
+    v: {
+      expr = genValue (p.genHandlerSwitch { problems = v; }).handlerForProblem;
+      expected = genValue (slowReference {
+        problems = v;
+      });
+    };
+in
+lib.runTests {
+  testHandlersLessThan =
+    let
+      levels = p.handlers.levels;
+      slowReference =
+        a: b:
+        lib.lists.findFirstIndex (v: v == a) (abort "Shouldn't happen") levels
+        < lib.lists.findFirstIndex (v: v == b) (abort "Shouldn't happen") levels;
+
+      genValue =
+        f:
+        lib.genList (
+          i: lib.genList (j: f (lib.elemAt levels i) (lib.elemAt levels j)) (lib.length levels)
+        ) (lib.length levels);
+    in
+    {
+      expr = genValue p.handlers.lessThan;
+      expected = genValue slowReference;
+    };
+
+  testHandlerEmpty = genHandlerTest {
+    matchers = [ ];
+    handlers = { };
+  };
+
+  testHandlerNameSpecificHandlers = genHandlerTest {
+    matchers = [ ];
+    handlers.p1.n1 = "error";
+    handlers.p1.n2 = "warn";
+    handlers.p1.n3 = "ignore";
+  };
+
+  testHandlerPackageSpecificHandlers = genHandlerTest {
+    matchers = [ ];
+    handlers.p1.n1 = "error";
+    handlers.p2.n1 = "warn";
+    handlers.p3.n1 = "ignore";
+  };
+
+  testHandlersOverrideMatchers = genHandlerTest {
+    matchers = [
+      {
+        package = "p1";
+        name = "n1";
+        kind = null;
+        handler = "error";
+      }
+    ];
+    handlers.p1.n1 = "warn";
+  };
+
+  testMatchersDefault = genHandlerTest {
+    matchers = [
+      # Everything should warn by default
+      {
+        package = null;
+        name = null;
+        kind = null;
+        handler = "warn";
+      }
+    ];
+    handlers = { };
+  };
+
+  testMatchersComplicated = genHandlerTest {
+    matchers = [
+      {
+        package = "p1";
+        name = null;
+        kind = null;
+        handler = "warn";
+      }
+      {
+        package = "p1";
+        name = "n1";
+        kind = null;
+        handler = "error";
+      }
+      {
+        package = "p1";
+        name = null;
+        kind = "k1";
+        handler = "error";
+      }
+      {
+        package = "p1";
+        name = "n2";
+        kind = "k2";
+        handler = "error";
+      }
+    ];
+    handlers = { };
+  };
+}
