From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] elmPackages.elm-instrument: build using GHC 9.4
Date: Sun, 01 Jun 2025 21:38:44 +0000
Message-ID: <413046.patch.d3af908be6e7@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/d3af908be6e79ef83e42d1ffb07c91c998179d6d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Emily has pointed out, elm-instrument builds with GHC 9.4 without any
modifications. Later versions of GHC won't work due to the pinned
indents package version which is affected by a breaking change in some
core package.
---
 .../elm/packages/ghc8_10/default.nix          | 42 ---------
 .../ghc8_10/elm-instrument/default.nix        | 92 -------------------
 .../elm/packages/ghc8_10/indents/default.nix  | 23 -----
 .../compilers/elm/packages/ghc9_4/default.nix | 43 +++++++++
 .../ghc9_4/elm-instrument/default.nix         | 92 +++++++++++++++++++
 .../elm/packages/ghc9_4/indents/default.nix   | 23 +++++
 6 files changed, 158 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-instrument/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/indents/default.nix

diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/default.nix
index 223e389dd501..279b9bf07ef9 100644
--- a/pkgs/development/compilers/elm/packages/ghc8_10/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc8_10/default.nix
@@ -29,55 +29,13 @@ pkgs.haskell.packages.ghc810.override {
             maintainers = [ lib.maintainers.turbomack ];
           }) (self.callPackage ./elmi-to-json { })
         );
-
-        elm-instrument = justStaticExecutables (
-          overrideCabal (drv: {
-            version = "unstable-2020-03-16";
-            src = pkgs.fetchgit {
-              url = "https://github.com/zwilias/elm-instrument";
-              sha256 = "167d7l2547zxdj7i60r6vazznd9ichwc0bqckh3vrh46glkz06jv";
-              rev = "63e15bb5ec5f812e248e61b6944189fa4a0aee4e";
-              fetchSubmodules = true;
-            };
-            patches = [
-              # Update code after breaking change in optparse-applicative
-              # https://github.com/zwilias/elm-instrument/pull/5
-              (pkgs.fetchpatch {
-                name = "update-optparse-applicative.patch";
-                url = "https://github.com/mdevlamynck/elm-instrument/commit/c548709d4818aeef315528e842eaf4c5b34b59b4.patch";
-                sha256 = "0ln7ik09n3r3hk7jmwwm46kz660mvxfa71120rkbbaib2falfhsc";
-              })
-            ];
-
-            prePatch = ''
-              sed "s/desc <-.*/let desc = \"${drv.version}\"/g" Setup.hs --in-place
-            '';
-            jailbreak = true;
-            # Tests are failing because of missing instances for Eq and Show type classes
-            doCheck = false;
-
-            description = "Instrument Elm code as a preprocessing step for elm-coverage";
-            homepage = "https://github.com/zwilias/elm-instrument";
-            license = lib.licenses.bsd3;
-            maintainers = [ lib.maintainers.turbomack ];
-          }) (self.callPackage ./elm-instrument { })
-        );
       };
     in
     elmPkgs
     // {
       inherit elmPkgs;
 
-      # We need attoparsec < 0.14 to build elm for now
-      attoparsec = self.attoparsec_0_13_2_5;
-
       # aeson 2.0.3.0 does not build with attoparsec_0_13_2_5
       aeson = doJailbreak self.aeson_1_5_6_0;
-
-      # elm-instrument needs this
-      indents = self.callPackage ./indents { };
-
-      # elm-instrument's tests depend on an old version of elm-format, but we set doCheck to false for other reasons above
-      elm-format = null;
     };
 }
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
deleted file mode 100644
index efcab21123d6..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  mkDerivation,
-  ansi-terminal,
-  ansi-wl-pprint,
-  base,
-  binary,
-  bytestring,
-  Cabal,
-  cmark,
-  containers,
-  directory,
-  elm-format,
-  fetchgit,
-  filepath,
-  free,
-  HUnit,
-  indents,
-  json,
-  lib,
-  mtl,
-  optparse-applicative,
-  parsec,
-  process,
-  QuickCheck,
-  quickcheck-io,
-  split,
-  tasty,
-  tasty-golden,
-  tasty-hunit,
-  tasty-quickcheck,
-  text,
-}:
-mkDerivation {
-  pname = "elm-instrument";
-  version = "0.0.7";
-  src = fetchgit {
-    url = "https://github.com/zwilias/elm-instrument";
-    sha256 = "14yfzwsyvgc6rzn19sdmwk2mc1vma9hcljnmjnmlig8mp0271v56";
-    rev = "31b527e405a6afdb25bb87ad7bd14f979e65cff7";
-    fetchSubmodules = true;
-  };
-  isLibrary = true;
-  isExecutable = true;
-  setupHaskellDepends = [
-    base
-    Cabal
-    directory
-    filepath
-    process
-  ];
-  libraryHaskellDepends = [
-    ansi-terminal
-    ansi-wl-pprint
-    base
-    binary
-    bytestring
-    containers
-    directory
-    filepath
-    free
-    indents
-    json
-    mtl
-    optparse-applicative
-    parsec
-    process
-    split
-    text
-  ];
-  executableHaskellDepends = [ base ];
-  testHaskellDepends = [
-    base
-    cmark
-    containers
-    elm-format
-    HUnit
-    mtl
-    parsec
-    QuickCheck
-    quickcheck-io
-    split
-    tasty
-    tasty-golden
-    tasty-hunit
-    tasty-quickcheck
-    text
-  ];
-  homepage = "http://elm-lang.org";
-  description = "Instrumentation library for Elm";
-  license = lib.licenses.bsd3;
-  mainProgram = "elm-instrument";
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix
deleted file mode 100644
index 239ca059f710..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  mkDerivation,
-  base,
-  concatenative,
-  lib,
-  mtl,
-  parsec,
-}:
-mkDerivation {
-  pname = "indents";
-  version = "0.3.3";
-  sha256 = "b61f51ac894609cb5571cc3ded12db5de97185a8de236c69ec24c87457109f9a";
-  libraryHaskellDepends = [
-    base
-    concatenative
-    mtl
-    parsec
-  ];
-  doCheck = false;
-  homepage = "http://patch-tag.com/r/salazar/indents";
-  description = "indentation sensitive parser-combinators for parsec";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
index 2f44db00458e..20dd4ada7e54 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
@@ -33,6 +33,46 @@ pkgs.haskell.packages.ghc94.override {
             ];
           }) (self.callPackage ./elm-format/elm-format.nix { })
         );
+
+        elm-instrument = justStaticExecutables (
+          overrideCabal
+            (drv: {
+              version = "unstable-2020-03-16";
+              src = pkgs.fetchgit {
+                url = "https://github.com/zwilias/elm-instrument";
+                sha256 = "167d7l2547zxdj7i60r6vazznd9ichwc0bqckh3vrh46glkz06jv";
+                rev = "63e15bb5ec5f812e248e61b6944189fa4a0aee4e";
+                fetchSubmodules = true;
+              };
+              patches = [
+                # Update code after breaking change in optparse-applicative
+                # https://github.com/zwilias/elm-instrument/pull/5
+                (pkgs.fetchpatch {
+                  name = "update-optparse-applicative.patch";
+                  url = "https://github.com/mdevlamynck/elm-instrument/commit/c548709d4818aeef315528e842eaf4c5b34b59b4.patch";
+                  sha256 = "0ln7ik09n3r3hk7jmwwm46kz660mvxfa71120rkbbaib2falfhsc";
+                })
+              ];
+
+              prePatch = ''
+                sed "s/desc <-.*/let desc = \"${drv.version}\"/g" Setup.hs --in-place
+              '';
+              jailbreak = true;
+              # Tests are failing because of missing instances for Eq and Show type classes
+              doCheck = false;
+
+              description = "Instrument Elm code as a preprocessing step for elm-coverage";
+              homepage = "https://github.com/zwilias/elm-instrument";
+              license = lib.licenses.bsd3;
+              maintainers = [ lib.maintainers.turbomack ];
+            })
+            (
+              self.callPackage ./elm-instrument {
+                # elm-instrument's tests depend on an old version of elm-format, but we set doCheck to false for other reasons above
+                elm-format = null;
+              }
+            )
+        );
       };
 
       fixHaddock = overrideCabal (_: {
@@ -49,5 +89,8 @@ pkgs.haskell.packages.ghc94.override {
       elm-format-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/elm-format-lib.nix { }));
       elm-format-test-lib = fixHaddock (self.callPackage ./elm-format/elm-format-test-lib.nix { });
       elm-format-markdown = fixHaddock (self.callPackage ./elm-format/elm-format-markdown.nix { });
+
+      # elm-instrument needs this
+      indents = self.callPackage ./indents { };
     };
 }
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-instrument/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-instrument/default.nix
new file mode 100644
index 000000000000..efcab21123d6
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-instrument/default.nix
@@ -0,0 +1,92 @@
+{
+  mkDerivation,
+  ansi-terminal,
+  ansi-wl-pprint,
+  base,
+  binary,
+  bytestring,
+  Cabal,
+  cmark,
+  containers,
+  directory,
+  elm-format,
+  fetchgit,
+  filepath,
+  free,
+  HUnit,
+  indents,
+  json,
+  lib,
+  mtl,
+  optparse-applicative,
+  parsec,
+  process,
+  QuickCheck,
+  quickcheck-io,
+  split,
+  tasty,
+  tasty-golden,
+  tasty-hunit,
+  tasty-quickcheck,
+  text,
+}:
+mkDerivation {
+  pname = "elm-instrument";
+  version = "0.0.7";
+  src = fetchgit {
+    url = "https://github.com/zwilias/elm-instrument";
+    sha256 = "14yfzwsyvgc6rzn19sdmwk2mc1vma9hcljnmjnmlig8mp0271v56";
+    rev = "31b527e405a6afdb25bb87ad7bd14f979e65cff7";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  setupHaskellDepends = [
+    base
+    Cabal
+    directory
+    filepath
+    process
+  ];
+  libraryHaskellDepends = [
+    ansi-terminal
+    ansi-wl-pprint
+    base
+    binary
+    bytestring
+    containers
+    directory
+    filepath
+    free
+    indents
+    json
+    mtl
+    optparse-applicative
+    parsec
+    process
+    split
+    text
+  ];
+  executableHaskellDepends = [ base ];
+  testHaskellDepends = [
+    base
+    cmark
+    containers
+    elm-format
+    HUnit
+    mtl
+    parsec
+    QuickCheck
+    quickcheck-io
+    split
+    tasty
+    tasty-golden
+    tasty-hunit
+    tasty-quickcheck
+    text
+  ];
+  homepage = "http://elm-lang.org";
+  description = "Instrumentation library for Elm";
+  license = lib.licenses.bsd3;
+  mainProgram = "elm-instrument";
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/indents/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/indents/default.nix
new file mode 100644
index 000000000000..239ca059f710
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/indents/default.nix
@@ -0,0 +1,23 @@
+{
+  mkDerivation,
+  base,
+  concatenative,
+  lib,
+  mtl,
+  parsec,
+}:
+mkDerivation {
+  pname = "indents";
+  version = "0.3.3";
+  sha256 = "b61f51ac894609cb5571cc3ded12db5de97185a8de236c69ec24c87457109f9a";
+  libraryHaskellDepends = [
+    base
+    concatenative
+    mtl
+    parsec
+  ];
+  doCheck = false;
+  homepage = "http://patch-tag.com/r/salazar/indents";
+  description = "indentation sensitive parser-combinators for parsec";
+  license = lib.licenses.bsd3;
+}
