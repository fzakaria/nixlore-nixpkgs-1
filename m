From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Mon, 22 Apr 2024 09:01:28 +0000
Message-ID: <305958.patch.074ab499fa30@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958/commits/074ab499fa309c92b3e6b4e674bf450c149b2268
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add an `enableSeperateTestOutput` option to the Haskell builder.
When enabled, we install the test suites into a `tests` output and
create a passthru tests.checks deriviation that will run the test suites.

We take the list of test suites from `testTargets` if it is defined, and
probe Cabal for all the test suites otherwise.
---
 .../haskell-modules/configuration-nix.nix     |  2 +
 .../haskell-modules/generic-builder.nix       | 64 ++++++++++++++++++-
 .../haskell-modules/lib/compose.nix           |  4 ++
 .../haskell-modules/lib/default.nix           |  1 +
 4 files changed, 69 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f88ad83dd957..a871fc2bf0b2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2294,6 +2294,8 @@ builtins.intersectAttrs super {
 
   # Workaround for flaky test: https://github.com/basvandijk/threads/issues/10
   threads = appendPatch ./patches/threads-flaky-test.patch super.threads;
+
+  PSQueue = enableSeparateTestOutput (overrideCabal (drv: {doCheck = true;}) super.PSQueue);
 }
 
 // lib.optionalAttrs pkgs.config.allowAliases (
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..e13745a62b0f 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -210,6 +210,10 @@ in
   enableSeparateDataOutput ? false,
   enableSeparateDocOutput ? doHaddock,
   enableSeparateIntermediatesOutput ? false,
+  # When enabled test suites are not run in the main deriviation.
+  # Instead they are built, installed in the 'tests' output, and
+  # a passthru.test derivation is created for test suites.
+  enableSeparateTestOutput ? false,
   # Don't fail at configure time if there are multiple versions of the
   # same package in the (recursive) dependencies of the package being
   # built. Will delay failures, if any, to compile time.
@@ -647,7 +651,8 @@ lib.fix (
       ++ (optional enableSeparateDataOutput "data")
       ++ (optional enableSeparateDocOutput "doc")
       ++ (optional enableSeparateBinOutput "bin")
-      ++ (optional enableSeparateIntermediatesOutput "intermediates");
+      ++ (optional enableSeparateIntermediatesOutput "intermediates")
+      ++ (optional enableSeparateTestOutput "test");
 
       setOutputFlags = false;
 
@@ -857,7 +862,7 @@ lib.fix (
       # - If it is empty, it'll be unset during test suite execution.
       # - Otherwise GHC_PACKAGE_PATH will have the package db used for configuring
       #   plus GHC's core packages.
-      checkPhase = ''
+      ${if enableSeparateTestOutput then null else "checkPhase"} = ''
         runHook preCheck
         checkFlagsArray+=(
           "--show-details=streaming"
@@ -934,6 +939,26 @@ lib.fix (
           mkdir -p $doc
         ''}
         ${optionalString enableSeparateDataOutput "mkdir -p $data"}
+        ${optionalString enableSeparateTestOutput (
+          # if no testTargets are specified but this flag is enabled, then we should query Cabal for the list of all test suites and install them
+          if testTargets == [ ] || testTargets == [ "" ] then
+            ''
+              mkdir -p $test/bin
+              # TODO: fix this. This only works with some random versions of Cabal
+              tests="$(${setupCommand} test $buildFlags -v0 --test-wrapper=echo)"
+              for t in $tests; do
+                install $t "$test"/bin/
+              done
+            ''
+          # otherwise just install the test suites specified by testTargets
+          else
+            ''
+              mkdir -p $test/bin
+              for t in ${testTargetsString}; do
+                install dist/build/$t/$t $test/bin/
+              done
+            ''
+        )}
 
         runHook postInstall
       '';
@@ -1002,6 +1027,41 @@ lib.fix (
             benchmarkToolDepends
             ;
         };
+        tests =
+          passthru.tests or { }
+          // lib.optionalAttrs enableSeparateTestOutput {
+            checks = (
+              stdenv.mkDerivation {
+                name = "${pname}-check";
+                inherit
+                  src
+                  preCheck
+                  postCheck
+                  patches
+                  ;
+                inherit (drv) meta LANG buildInputs;
+                phases = [
+                  "unpackPhase"
+                  "patchPhase"
+                  "checkPhase"
+                  "installPhase"
+                ];
+                checkPhase = ''
+                  runHook preCheck
+                  for t in ${drv.test}/bin/*; do
+                   $t $checkFlags ${lib.concatStringsSep " " testFlags} 2> >(tee $(basename $t)-stderr) | tee $(basename $t)-stdout
+                  done
+                  runHook postCheck
+                '';
+                installPhase = ''
+                  mkdir $out
+                  cp *-stderr $out/
+                  cp *-stdout $out/
+                '';
+              }
+              // lib.optionalAttrs (drv ? LOCALE_ARCHIVE) { inherit (drv) LOCALE_ARCHIVE; }
+            );
+          };
 
         # Attributes for the old definition of `shellFor`. Should be removed but
         # this predates the warning at the top of `getCabalDeps`.
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 372a9417906a..75a85d493529 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -337,6 +337,10 @@ rec {
     enableSeparateBinOutput = true;
   });
 
+  enableSeparateTestOutput = overrideCabal (drv: {
+    enableSeparateTestOutput = true;
+  });
+
   appendPatch = x: appendPatches [ x ];
   appendPatches =
     xs:
diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
index 665d8429631d..8948cb1cb7ce 100644
--- a/pkgs/development/haskell-modules/lib/default.nix
+++ b/pkgs/development/haskell-modules/lib/default.nix
@@ -214,6 +214,7 @@ rec {
   disableStaticLibraries = compose.disableStaticLibraries;
 
   enableSeparateBinOutput = compose.enableSeparateBinOutput;
+  enableSeparateTestOutput = compose.enableSeparateTestOutput;
 
   appendPatch = drv: x: compose.appendPatch x drv;
   appendPatches = drv: xs: compose.appendPatches xs drv;
