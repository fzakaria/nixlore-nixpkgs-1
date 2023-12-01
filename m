From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.extendDerivation': init
Date: Fri, 01 Dec 2023 09:32:55 +0000
Message-ID: <271391.patch.87c9a091537a@nixpkgs.nixlore.dev>
In-Reply-To: <271391@nixpkgs.nixlore.dev>
References: <271391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271391/commits/87c9a091537a4473d2dd115066ac8c304aece202
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add lib.extendDerivaton' as an overriding-aware alternative to
`lib.extendDerivation`.

Co-authored-by: Harsh Shandilya <me@msfjarvis.dev>
---
 lib/customisation.nix                         | 225 +++++++++++++++++-
 lib/default.nix                               |   2 +-
 .../manual/release-notes/rl-2405.section.md   |  17 ++
 pkgs/test/overriding.nix                      | 105 +++++++-
 4 files changed, 338 insertions(+), 11 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 5e290230ca4e..b7ae97db851d 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -7,8 +7,8 @@ let
     functionArgs isFunction mirrorFunctionArgs isAttrs setFunctionArgs levenshteinAtMost
     optionalAttrs attrNames levenshtein filter elemAt concatStringsSep sort take length
     filterAttrs optionalString flip pathIsDirectory head pipe isDerivation listToAttrs
-    mapAttrs seq flatten deepSeq warnIf isInOldestRelease extends
-    ;
+    mapAttrs seq flatten deepSeq warnIf isInOldestRelease extends intersectLists genAttrs
+    id;
 
 in
 rec {
@@ -227,11 +227,42 @@ rec {
       else mapAttrs mkAttrOverridable pkgs;
 
 
-  /* Add attributes to each output of a derivation without changing
-     the derivation itself and check a given condition when evaluating.
+  /*
+    Add attributes to each output of a derivation without changing
+    the derivation itself and check a given condition when evaluating.
 
-     Type:
-       extendDerivation :: Bool -> Any -> Derivation -> Derivation
+    :::{.note}
+    This function isn't aware of any existing overrider (e.g.
+    <pkg>.overrideAttrs or <pkg>.override), and is only suitable for
+    low-level usage, such as the definiton of `stdenv.mkDerivation`
+    and `lib.makeOverridable`.
+
+    Use `extendDerivation'` instead in most other cases.
+    :::
+
+    Type:
+      extendDerivation :: Bool -> AttrSet -> Derivation -> Derivation
+
+    Example:
+      pkgs.hello
+      => «derivation /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-hello-2.12.1.drv»
+
+      helloWithAns = lib.extendDerivation true { ans = 42; } pkgs.hello
+
+      helloWithAns
+      => «derivation /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-hello-2.12.1.drv»
+
+      helloWithAns.ans
+      => 42
+
+      helloWithAns.out.ans
+      => 42
+
+      helloFive = lib.extendDerivation ((2 + 2 == 5) || builtins.trace "2 + 2 != 5" false) { } pkgs.hello
+
+      helloFive
+      => trace: 2 + 2 != 5
+      => error: assertion 'condition' failed
   */
   extendDerivation = condition: passthru: drv:
     let
@@ -248,9 +279,6 @@ rec {
             drvPath = assert condition; drv.${outputName}.drvPath;
             outPath = assert condition; drv.${outputName}.outPath;
           } //
-            # TODO: give the derivation control over the outputs.
-            #       `overrideAttrs` may not be the only attribute that needs
-            #       updating when switching outputs.
             optionalAttrs (passthru?overrideAttrs) {
               # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
               overrideAttrs = f: (passthru.overrideAttrs f).${outputName};
@@ -263,6 +291,185 @@ rec {
       outPath = assert condition; drv.outPath;
     };
 
+  /*
+    Alternative to lib.extendDerivation that takes care of existing
+    overriders.
+
+    Derivations often comes with attributes that performs overriding
+    (referred to as "overriders" here). The argument *overriderNames*
+    specifies all possible names of all such attribuets of the
+    input derivation or its derivation outputs, or in the *passthru*
+    input argument.
+
+    The boolean argument *keepOverriders* specifies if `extendDerivation'`
+    should update existing overriders from the input derivation and its outputs
+    to automatically re-apply the changes to the future overriding results.
+    When set to `false`, one need to update all overriders themself.
+
+    Set *keepOverriders* to `false` allows one to pass overriders through the
+    *passthru* input argument. For custom overrider definition, it also help to
+    specify *overriderNames* to include the names of all overriders, including
+    the custom ones.
+
+    The boolean argument *spreadOverriders* specifies if `extendDerivation'`
+    should attach overriders from the derivation to each output, but decorate them
+    to return the specfic output of the override result.
+    Setting it to `true` requires *keepOverriders* be `true`.
+
+    Type:
+      extendDerivation' ::
+        { condition :: Bool
+        , passthru :: AttrSet
+        , overriderNames :: [ String ]
+        , keepOverriders :: Bool
+        , spreadOverriders :: Bool
+        }
+        -> Derivation -> Derivation
+
+    Example:
+      helloWithAns0 = lib.extendDerivation true { ans = 42; } pkgs.hello
+
+      (helloWithAns0.overrideAttrs { }).ans
+      => error: attribute 'ans' missing
+
+      helloWithAns1 = lib.extendDerivation' {
+        keepOverridable = false;
+        passthru = { ans = 42; };
+      } pkgs.hello
+
+      (helloWithAns1.overrideAttrs { }).ans
+      => error: attribute 'ans' missing
+
+      helloWithAns2 = lib.extendDerivation' {
+        passthru = { ans = 42; };
+      } pkgs.hello
+
+      (helloWithAns2.overrideAttrs { }).ans
+      => 42
+
+      (helloWithAns2.override { }).ans
+      => 42
+
+      pkgs.cpio.dev.outputName
+      => "dev"
+
+      pkgs.cpio.dev.overrideAttrs
+      => «lambda»
+
+      (pkgs.cpio.dev.overrideAttrs { }).outputName
+      => "dev"
+
+      ((lib.extendDerivation true { } cpio).dev.overrideAttrs { }).outputName
+      => "out"
+
+      (lib.extendDerivation' { keepOverriders = false; } cpio).dev.overrideAttrs
+      => error: attribute 'overrideAttrs' missing
+
+      (lib.extendDerivation' { } cpio).dev.overrideAttrs
+      => «lambda»
+
+      ((lib.extendDerivation' { } cpio).dev.overrideAttrs { }).outputName
+      => "dev"
+
+      pkgs.cpio.override
+      => «lambda»
+
+      pkgs.cpio.dev.override
+      => error: attribute 'override' missing
+
+      (lib.extendDerivation' {
+        spreadOverriders = true;
+      } pkgs.cpio).dev.override
+      => «lambda»
+
+      ((lib.extendDerivation' {
+        spreadOverriders = true;
+      } pkgs.cpio).dev.override { }).outputName
+      => "dev"
+  */
+  extendDerivation' =
+    let
+      getExistingAttrs = names: attrs:
+        genAttrs (intersectLists (attrNames attrs) names) (name: attrs.${name});
+      mirrorFunctionArgs' =
+        f:
+        let
+          fArgs = functionArgs f;
+        in
+        if (fArgs != { }) then
+        (g: setFunctionArgs g fArgs)
+        else id;
+    in
+    { condition ? true
+    , passthru ? { }
+    , overriderNames ? [ "overrideAttrs" "overrideDerivation" "override" ]
+    , keepOverriders ? true
+    , spreadOverriders ? false
+    }:
+    assert (spreadOverriders -> keepOverriders) || throw "spreadOverriders == true requires keepOverriders == true";
+    let
+      shiftOverriders = outputName: mapAttrs
+        (overriderName: overrider: mirrorFunctionArgs'
+          overrider
+          (fdrv: (overrider fdrv).${outputName})
+        );
+
+      # Get a subset of overriders to update the `<pkg>.passthru`, as
+      # build helpers may use `<pkg>.passthru` to hold custom overriders,
+      # or to monkey-patch existing overriders.
+      fixMkDerivationPassthru = passthru: overriders:
+        passthru // intersectAttrs passthru overriders;
+
+      fMain = drv:
+      let
+        outputs = drv.outputs or [ "out" ];
+        overriders = genAttrs
+          (intersectLists (attrNames drv) overriderNames)
+          (overriderName: mirrorFunctionArgs' drv.${overriderName}
+            (fdrv: fMain (drv.${overriderName} fdrv))
+          );
+      in
+      drv // passthru // {
+        drvPath = assert condition; drv.drvPath;
+        outPath = assert condition; drv.outPath;
+      } // genAttrs outputs (outputName: fOutput {
+        outputDrv = drv.${outputName};
+        inherit outputName;
+        overridersFromMain = optionalAttrs spreadOverriders overriders;
+      }) // optionalAttrs keepOverriders overriders
+      // optionalAttrs (drv?passthru) {
+        passthru = fixMkDerivationPassthru drv.passthru overriders;
+      };
+
+      fOutput =
+        { outputDrv
+        , outputName ? outputDrv.outputName
+        , overridersFromMain ? { }
+        , outputs ? outputDrv.outputs or [ "out" ]
+        }:
+        let
+          overriders = if keepOverriders
+            then mapAttrs (overriderName: overrider:
+              mirrorFunctionArgs' overrider (fdrv: fOutput {
+                outputDrv = overrider fdrv;
+                inherit outputName overridersFromMain outputs;
+              })
+            ) (shiftOverriders outputName overridersFromMain // getExistingAttrs overriderNames outputDrv)
+            else shiftOverriders outputName (getExistingAttrs overriderNames passthru);
+        in
+        outputDrv // passthru // {
+          inherit (outputDrv) type outputName;
+          outputSpecified = true;
+          inherit outputs;
+          drvPath = assert condition; outputDrv.drvPath;
+          outPath = assert condition; outputDrv.outPath;
+        } // overriders
+        // optionalAttrs (outputDrv?passthru) {
+          passthru = fixMkDerivationPassthru outputDrv.passthru overriders;
+        };
+    in
+    fMain;
+
   /* Strip a derivation of all non-essential attributes, returning
      only those needed by hydra-eval-jobs. Also strictly evaluate the
      result to ensure that there are no thunks kept alive to prevent
diff --git a/lib/default.nix b/lib/default.nix
index a2958e561cf3..59dd52269bfc 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -114,7 +114,7 @@ let
     inherit (self.stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
-      callPackageWith callPackagesWith extendDerivation hydraJob
+      callPackageWith callPackagesWith extendDerivation extendDerivation' hydraJob
       makeScope makeScopeWithSplicing makeScopeWithSplicing';
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 749ebc5cb13b..96791dac1353 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -39,3 +39,20 @@ In addition to numerous new and upgraded packages, this release has the followin
   child). Or you can set `boot.kernel.sysctl."kernel.yama.ptrace_scope"` to 0.
 
 - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
+
+- [`lib.extendDerivation'`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.customisation.extendDerivation-prime) is added to provide an alternative to [`lib.extendDerivation`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.customisation.extendDerivation) aware of existing attributes that provides overriding.
+
+  Specifically, it defaults to re-apply the attribute updates to the overriding results:
+  ```nix
+  helloWithAns = lib.extendDerivation' {
+    passthru = { ans = 42; };
+  } pkgs.hello
+
+  helloWithAns.ans
+  => 42
+
+  (helloWithAns.overrideAttrs { }).ans
+  => 42
+  ```
+
+  Argument `overriderNames` specifies the names of the attributes that performs overriding. This is useful for language-specific build helpers (e.g. `buildPythonPackage`) and the resulting derivations.
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index debeaec5ce7e..b89f2c9aafeb 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -31,7 +31,78 @@ let
         expr = ((stdenvNoCC.mkDerivation { pname = "hello-no-final-attrs"; }).overrideAttrs { pname = "hello-no-final-attrs-overridden"; }).pname == "hello-no-final-attrs-overridden";
         expected = true;
       })
-    ];
+      ({
+        name = "extendDerivation-passthru";
+        expr = helloWithAns0.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation-multi-passthru";
+        expr = helloMultiWithAns0.man.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-noKeepOverridable-passthru";
+        expr = helloWithAns1.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-noKeepOverridable-multi-passthru";
+        expr = helloMultiWithAns1.man.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-passthru";
+        expr = helloWithAns2.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-multi-overrideAttrs";
+        expr = (helloMultiWithAns2.man.overrideAttrs { }).outputName == "man";
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-overrideAttrs-passthru";
+        expr = (helloWithAns2.overrideAttrs { }).ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-overrideDerivation-passthru";
+        expr = (helloWithAns2.overrideDerivation (_: { })).ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-override-passthru";
+        expr = (helloWithAns2.override { }).ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-multi-overrideAttrs-passthru";
+        expr = (helloMultiWithAns2.overrideAttrs { }).man.ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-multi-on-output-overrideAttrs-outputName";
+        expr = (helloMultiWithAns2.man.overrideAttrs { }).outputName == "man";
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-multi-on-output-overrideAttrs-passthru";
+        expr = (helloMultiWithAns2.man.overrideAttrs { }).ans == 42;
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-spreadOverriders-multi-on-output-override-outputName";
+        expr = (helloMultiWithAns3.man.override { }).outputName == "man";
+        expected = true;
+      })
+      ({
+        name = "extendDerivation'-spreadOverriders-multi-on-output-override-passthru";
+        expr = (helloMultiWithAns3.man.override { }).ans == 42;
+        expected = true;
+      })
+    ]
+    ;
 
   addEntangled = origOverrideAttrs: f:
     origOverrideAttrs (
@@ -55,6 +126,38 @@ let
   overrides1 = example.overrideAttrs (_: super: { pname = "a-better-${super.pname}"; });
 
   repeatedOverrides = overrides1.overrideAttrs (_: super: { pname = "${super.pname}-with-blackjack"; });
+
+  helloWithAns0 = lib.extendDerivation true { ans = 42; } pkgs.hello;
+
+  helloWithAns1 = lib.extendDerivation' {
+    keepOverriders = false;
+    passthru = { ans = 42; };
+  } pkgs.hello;
+
+  helloWithAns2 = lib.extendDerivation' {
+    passthru = { ans = 42; };
+  } pkgs.hello;
+
+  helloMulti = pkgs.hello.overrideAttrs {
+    outputs = [ "out" "info" "man" ];
+  };
+
+  helloMultiWithAns0 = lib.extendDerivation true { ans = 42; } helloMulti;
+
+  helloMultiWithAns1 = lib.extendDerivation' {
+    keepOverriders = false;
+    passthru = { ans = 42; };
+  } helloMulti;
+
+  helloMultiWithAns2 = lib.extendDerivation' {
+    passthru = { ans = 42; };
+  } helloMulti;
+
+  helloMultiWithAns3 = lib.extendDerivation' {
+    spreadOverriders = true;
+    passthru = { ans = 42; };
+  } helloMulti;
+
 in
 
 stdenvNoCC.mkDerivation {
