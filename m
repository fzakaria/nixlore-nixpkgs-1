From: "Thomas Miedema" <thomasmiedema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-generic-builder: configure buildTarget
Date: Sat, 22 Mar 2025 23:36:40 +0000
Message-ID: <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
In-Reply-To: <392228@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228/commits/9abc2f3fe6cabe4940e4ef408bfe2c1c1080ace4
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a package specifies a buildTarget, we now configure only that
buildTarget instead of all targets.

== Justification ==

Currently, the generic builder essentially runs:

  ./Setup configure
  ./Setup build ${buildTarget}
  ./Setup copy
  ./Setup register

Now consider the scenario of haskell package containing a library and an
executable (foo), but the executable does not depend on the library.

In case the nix package defines `buildTarget=foo`, we do configure the
library (since we always configure all targets), but we don't build it
(we only build the foo executable).

This causes a problem in the register step, because Setup will try to
register a library that hasn't been built.

To fix, we change the generic builder to run:

  ./Setup configure ${buildTarget}
  ./Setup build ${buildTarget}
  ./Setup copy
  ./Setup register

Should save some cpu cycles as well.

Relevant: #120249.

Fixes `pkgs.tests.haskell.setBuildTarget.pass-setBuildTarget`
---
 .../development/haskell-modules/generic-builder.nix | 13 +++++++++----
 pkgs/test/haskell/setBuildTarget/default.nix        |  6 +++---
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index b29af39a8b09..cdff45ffafa6 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -345,8 +345,10 @@ let
       (enableFeature doCoverage "coverage")
       (enableFeature enableStaticLibraries "static")
       (enableFeature enableSharedExecutables "executable-dynamic")
-      (enableFeature doCheck "tests")
-      (enableFeature doBenchmark "benchmarks")
+      # "--enable-tests/--enable-benchmarks are incompatible with explicitly
+      # specifying a component to configure."
+      (enableFeature (doCheck && buildTarget == "") "tests")
+      (enableFeature (doBenchmark && buildTarget == "") "benchmarks")
       "--enable-library-vanilla" # TODO: Should this be configurable?
       (enableFeature enableLibraryForGhci "library-for-ghci")
       (enableFeature enableDeadCodeElimination "split-sections")
@@ -724,7 +726,7 @@ lib.fix (
         runHook preConfigure
 
         echo configureFlags: $configureFlags
-        ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
+        ${setupCommand} configure ${buildTarget} $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
         ${lib.optionalString (!allowInconsistentDependencies) ''
           if grep -E -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
             echo >&2 "*** abort because of serious configure-time warning from Cabal"
@@ -807,7 +809,10 @@ lib.fix (
               mkdir -p "$packageConfDir"
               ${setupCommand} register --gen-pkg-config=$packageConfFile
               if [ -d "$packageConfFile" ]; then
-                mv "$packageConfFile/"* "$packageConfDir"
+                # Avoid 'mv "$dir"/*' failing due to unexpanded glob in empty directory.
+                if [ -n "$(find "$packageConfFile" -mindepth 1 -print -quit)" ]; then
+                  mv "$packageConfFile/"* "$packageConfDir"
+                fi
                 rmdir "$packageConfFile"
               fi
               for packageConfFile in "$packageConfDir/"*; do
diff --git a/pkgs/test/haskell/setBuildTarget/default.nix b/pkgs/test/haskell/setBuildTarget/default.nix
index 26a7b264a221..ef5bded23d8b 100644
--- a/pkgs/test/haskell/setBuildTarget/default.nix
+++ b/pkgs/test/haskell/setBuildTarget/default.nix
@@ -63,9 +63,9 @@ in
     pkgs.runCommand "fail-doCheck-setBuildTarget"
       { result = testers.testBuildFailure (doCheck (setBuildTarget "exe:foo" drv)); }
       ''
-        echo Checking testBuildFailure.log:
-        grep -F 'Test suite sometest: FAIL' $result/testBuildFailure.log
-        grep -F '/build/src/dist/build/sometest/sometest: cannot execute: required file not found' $result/testBuildFailure.log
+        echo -n 'Checking testBuildFailure.log: '
+        grep --quiet --fixed-strings 'Error: Setup: No test suites enabled.' $result/testBuildFailure.log
+        echo OK
         touch "$out"
       '';
 }
