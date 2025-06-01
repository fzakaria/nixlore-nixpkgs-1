From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Sun, 01 Jun 2025 21:39:02 +0000
Message-ID: <413046.patch.dd23e181c8bf@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/dd23e181c8bfe6b2f7a9bc63cc94ce66e8aa6fe1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release officially supports GHC 9.6.

To avoid dependency conflicts with the elm compiler (see ansi-wl-pprint), elm-format is now built with GHC 9.8.

The GHC 9.4 elm package overrides have been removed.
---
 pkgs/development/compilers/elm/default.nix    |  8 +-
 .../compilers/elm/packages/ghc9_4/default.nix | 53 -------------
 .../packages/ghc9_4/elm-format/avh4-lib.nix   | 60 --------------
 .../ghc9_4/elm-format/elm-format-lib.nix      | 72 -----------------
 .../ghc9_4/elm-format/elm-format-markdown.nix | 28 -------
 .../ghc9_4/elm-format/elm-format-test-lib.nix | 61 ---------------
 .../packages/ghc9_4/elm-format/elm-format.nix | 68 ----------------
 .../compilers/elm/packages/ghc9_8/default.nix | 36 +++++++++
 .../packages/ghc9_8/elm-format/avh4-lib.nix   | 59 ++++++++++++++
 .../ghc9_8/elm-format/elm-format-lib.nix      | 73 +++++++++++++++++
 .../ghc9_8/elm-format/elm-format-markdown.nix | 29 +++++++
 .../ghc9_8/elm-format/elm-format-test-lib.nix | 62 +++++++++++++++
 .../packages/ghc9_8/elm-format/elm-format.nix | 78 +++++++++++++++++++
 13 files changed, 341 insertions(+), 346 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-markdown.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index c1b530471c3b..6fc37cc58db8 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -8,6 +8,9 @@
 let
   fetchElmDeps = pkgs.callPackage ./lib/fetchElmDeps.nix { };
 
+  # Haskell packages that require ghc 9.8
+  hs98Pkgs = import ./packages/ghc9_8 { inherit pkgs lib; };
+
   # Haskell packages that require ghc 9.6
   hs96Pkgs = import ./packages/ghc9_6 {
     inherit
@@ -19,9 +22,6 @@ let
       ;
   };
 
-  # Haskell packages that require ghc 9.4
-  hs94Pkgs = import ./packages/ghc9_4 { inherit pkgs lib; };
-
   # Patched, originally npm-downloaded, packages
   patchedNodePkgs = import ./packages/node {
     inherit
@@ -34,7 +34,7 @@ let
 
   assembleScope =
     self: basics:
-    (hs96Pkgs self).elmPkgs // (hs94Pkgs self).elmPkgs // (patchedNodePkgs self) // basics;
+    (hs98Pkgs self).elmPkgs // (hs96Pkgs self).elmPkgs // (patchedNodePkgs self) // basics;
 in
 lib.makeScope pkgs.newScope (
   self:
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
deleted file mode 100644
index 2f44db00458e..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ pkgs, lib }:
-
-self:
-pkgs.haskell.packages.ghc94.override {
-  overrides =
-    self: super:
-    let
-      inherit (pkgs.haskell.lib.compose) justStaticExecutables overrideCabal doJailbreak;
-      elmPkgs = {
-        /*
-          The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
-          `package/nix/build.sh`
-        */
-        elm-format = justStaticExecutables (
-          overrideCabal (drv: {
-            jailbreak = true;
-            doHaddock = false;
-            postPatch = ''
-              mkdir -p ./generated
-              cat <<EOHS > ./generated/Build_elm_format.hs
-              module Build_elm_format where
-              gitDescribe :: String
-              gitDescribe = "${drv.version}"
-              EOHS
-            '';
-
-            description = "Formats Elm source code according to a standard set of rules based on the official Elm Style Guide";
-            homepage = "https://github.com/avh4/elm-format";
-            license = lib.licenses.bsd3;
-            maintainers = with lib.maintainers; [
-              avh4
-              turbomack
-            ];
-          }) (self.callPackage ./elm-format/elm-format.nix { })
-        );
-      };
-
-      fixHaddock = overrideCabal (_: {
-        configureFlags = [ "--ghc-option=-Wno-error=unused-packages" ];
-        doHaddock = false;
-      });
-    in
-    elmPkgs
-    // {
-      inherit elmPkgs;
-
-      # Needed for elm-format
-      avh4-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/avh4-lib.nix { }));
-      elm-format-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/elm-format-lib.nix { }));
-      elm-format-test-lib = fixHaddock (self.callPackage ./elm-format/elm-format-test-lib.nix { });
-      elm-format-markdown = fixHaddock (self.callPackage ./elm-format/elm-format-markdown.nix { });
-    };
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
deleted file mode 100644
index 472afd58b6e8..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  mkDerivation,
-  array,
-  base,
-  bytestring,
-  directory,
-  fetchgit,
-  filepath,
-  lib,
-  mtl,
-  pooled-io,
-  process,
-  relude,
-  tasty,
-  tasty-discover,
-  tasty-hspec,
-  tasty-hunit,
-  text,
-}:
-mkDerivation {
-  pname = "avh4-lib";
-  version = "0.0.0.1";
-  src = fetchgit {
-    url = "https://github.com/avh4/elm-format";
-    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
-    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
-    fetchSubmodules = true;
-  };
-  postUnpack = "sourceRoot+=/avh4-lib; echo source root reset to $sourceRoot";
-  libraryHaskellDepends = [
-    array
-    base
-    bytestring
-    directory
-    filepath
-    mtl
-    pooled-io
-    process
-    relude
-    text
-  ];
-  testHaskellDepends = [
-    array
-    base
-    bytestring
-    directory
-    filepath
-    mtl
-    pooled-io
-    process
-    relude
-    tasty
-    tasty-hspec
-    tasty-hunit
-    text
-  ];
-  testToolDepends = [ tasty-discover ];
-  description = "Common code for haskell projects";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
deleted file mode 100644
index 823c2c3f2729..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  mkDerivation,
-  aeson,
-  avh4-lib,
-  base,
-  bimap,
-  binary,
-  bytestring,
-  containers,
-  elm-format-markdown,
-  elm-format-test-lib,
-  fetchgit,
-  hspec,
-  lib,
-  mtl,
-  optparse-applicative,
-  relude,
-  split,
-  tasty,
-  tasty-discover,
-  tasty-hspec,
-  tasty-hunit,
-  text,
-}:
-mkDerivation {
-  pname = "elm-format-lib";
-  version = "0.0.0.1";
-  src = fetchgit {
-    url = "https://github.com/avh4/elm-format";
-    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
-    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
-    fetchSubmodules = true;
-  };
-  postUnpack = "sourceRoot+=/elm-format-lib; echo source root reset to $sourceRoot";
-  libraryHaskellDepends = [
-    aeson
-    avh4-lib
-    base
-    bimap
-    binary
-    bytestring
-    containers
-    elm-format-markdown
-    mtl
-    optparse-applicative
-    relude
-    text
-  ];
-  testHaskellDepends = [
-    aeson
-    avh4-lib
-    base
-    bimap
-    binary
-    bytestring
-    containers
-    elm-format-markdown
-    elm-format-test-lib
-    hspec
-    mtl
-    optparse-applicative
-    relude
-    split
-    tasty
-    tasty-hspec
-    tasty-hunit
-    text
-  ];
-  testToolDepends = [ tasty-discover ];
-  description = "Common code used by elm-format and elm-refactor";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
deleted file mode 100644
index 4d3420da3f6c..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  mkDerivation,
-  base,
-  containers,
-  fetchgit,
-  lib,
-  mtl,
-  text,
-}:
-mkDerivation {
-  pname = "elm-format-markdown";
-  version = "0.0.0.1";
-  src = fetchgit {
-    url = "https://github.com/avh4/elm-format";
-    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
-    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
-    fetchSubmodules = true;
-  };
-  postUnpack = "sourceRoot+=/elm-format-markdown; echo source root reset to $sourceRoot";
-  libraryHaskellDepends = [
-    base
-    containers
-    mtl
-    text
-  ];
-  description = "Markdown parsing for Elm documentation comments";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
deleted file mode 100644
index c9ddc2b25293..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  mkDerivation,
-  avh4-lib,
-  base,
-  containers,
-  fetchgit,
-  filepath,
-  hspec,
-  hspec-core,
-  hspec-golden,
-  lib,
-  mtl,
-  split,
-  tasty,
-  tasty-discover,
-  tasty-hspec,
-  tasty-hunit,
-  text,
-}:
-mkDerivation {
-  pname = "elm-format-test-lib";
-  version = "0.0.0.1";
-  src = fetchgit {
-    url = "https://github.com/avh4/elm-format";
-    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
-    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
-    fetchSubmodules = true;
-  };
-  postUnpack = "sourceRoot+=/elm-format-test-lib; echo source root reset to $sourceRoot";
-  libraryHaskellDepends = [
-    avh4-lib
-    base
-    containers
-    filepath
-    hspec
-    hspec-core
-    hspec-golden
-    mtl
-    split
-    tasty-hunit
-    text
-  ];
-  testHaskellDepends = [
-    avh4-lib
-    base
-    containers
-    filepath
-    hspec
-    hspec-core
-    hspec-golden
-    mtl
-    split
-    tasty
-    tasty-hspec
-    tasty-hunit
-    text
-  ];
-  testToolDepends = [ tasty-discover ];
-  description = "Test helpers used by elm-format-tests and elm-refactor-tests";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix
deleted file mode 100644
index 7a8cf08f644d..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  mkDerivation,
-  aeson,
-  ansi-wl-pprint,
-  avh4-lib,
-  base,
-  bytestring,
-  elm-format-lib,
-  elm-format-test-lib,
-  fetchgit,
-  hspec,
-  lib,
-  optparse-applicative,
-  QuickCheck,
-  quickcheck-io,
-  relude,
-  tasty,
-  tasty-hspec,
-  tasty-hunit,
-  tasty-quickcheck,
-  text,
-}:
-mkDerivation {
-  pname = "elm-format";
-  version = "0.8.7";
-  src = fetchgit {
-    url = "https://github.com/avh4/elm-format";
-    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
-    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
-    fetchSubmodules = true;
-  };
-  isLibrary = false;
-  isExecutable = true;
-  executableHaskellDepends = [
-    aeson
-    ansi-wl-pprint
-    avh4-lib
-    base
-    bytestring
-    elm-format-lib
-    optparse-applicative
-    relude
-    text
-  ];
-  testHaskellDepends = [
-    aeson
-    ansi-wl-pprint
-    avh4-lib
-    base
-    bytestring
-    elm-format-lib
-    elm-format-test-lib
-    hspec
-    optparse-applicative
-    QuickCheck
-    quickcheck-io
-    relude
-    tasty
-    tasty-hspec
-    tasty-hunit
-    tasty-quickcheck
-    text
-  ];
-  homepage = "https://elm-lang.org";
-  description = "Source code formatter for Elm";
-  license = lib.licenses.bsd3;
-  mainProgram = "elm-format";
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/default.nix b/pkgs/development/compilers/elm/packages/ghc9_8/default.nix
new file mode 100644
index 000000000000..0e8cf8749d96
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/default.nix
@@ -0,0 +1,36 @@
+{ pkgs, lib }:
+
+self:
+pkgs.haskell.packages.ghc98.override {
+  overrides =
+    self: super:
+    let
+      inherit (pkgs.haskell.lib.compose) justStaticExecutables overrideCabal;
+
+      elmPkgs = {
+        /*
+          The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
+          `package/nix/build.sh`
+        */
+        elm-format = justStaticExecutables (
+          overrideCabal (drv: {
+            homepage = "https://github.com/avh4/elm-format";
+            maintainers = with lib.maintainers; [
+              avh4
+              turbomack
+            ];
+          }) (self.callPackage ./elm-format/elm-format.nix { })
+        );
+      };
+    in
+    elmPkgs
+    // {
+      inherit elmPkgs;
+
+      # Needed for elm-format
+      avh4-lib = self.callPackage ./elm-format/avh4-lib.nix { };
+      elm-format-lib = self.callPackage ./elm-format/elm-format-lib.nix { };
+      elm-format-test-lib = self.callPackage ./elm-format/elm-format-test-lib.nix { };
+      elm-format-markdown = self.callPackage ./elm-format/elm-format-markdown.nix { };
+    };
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix
new file mode 100644
index 000000000000..ac2963015b39
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix
@@ -0,0 +1,59 @@
+{
+  mkDerivation,
+  array,
+  base,
+  bytestring,
+  directory,
+  fetchgit,
+  filepath,
+  lib,
+  mtl,
+  pooled-io,
+  process,
+  relude,
+  tasty,
+  tasty-discover,
+  tasty-hunit,
+  text,
+}:
+mkDerivation {
+  pname = "avh4-lib";
+  version = "0.0.0.1";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "13i1wgva6p9zsx1a7sfb3skc0rv187isb920chkhljyh48c12k8l";
+    rev = "d07fddc8c0eef412dba07be4ab8768d6abcca796";
+    fetchSubmodules = true;
+  };
+  postUnpack = "sourceRoot+=/avh4-lib; echo source root reset to $sourceRoot";
+  libraryHaskellDepends = [
+    array
+    base
+    bytestring
+    directory
+    filepath
+    mtl
+    pooled-io
+    process
+    relude
+    text
+  ];
+  testHaskellDepends = [
+    array
+    base
+    bytestring
+    directory
+    filepath
+    mtl
+    pooled-io
+    process
+    relude
+    tasty
+    tasty-hunit
+    text
+  ];
+  testToolDepends = [ tasty-discover ];
+  doHaddock = false;
+  description = "Common code for haskell projects";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-lib.nix
new file mode 100644
index 000000000000..1431976b603a
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-lib.nix
@@ -0,0 +1,73 @@
+{
+  mkDerivation,
+  aeson,
+  avh4-lib,
+  base,
+  bimap,
+  binary,
+  bytestring,
+  containers,
+  elm-format-markdown,
+  elm-format-test-lib,
+  fetchgit,
+  hspec,
+  lib,
+  mtl,
+  optparse-applicative,
+  relude,
+  split,
+  tasty,
+  tasty-discover,
+  tasty-hspec,
+  tasty-hunit,
+  text,
+}:
+mkDerivation {
+  pname = "elm-format-lib";
+  version = "0.0.0.1";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "13i1wgva6p9zsx1a7sfb3skc0rv187isb920chkhljyh48c12k8l";
+    rev = "d07fddc8c0eef412dba07be4ab8768d6abcca796";
+    fetchSubmodules = true;
+  };
+  postUnpack = "sourceRoot+=/elm-format-lib; echo source root reset to $sourceRoot";
+  libraryHaskellDepends = [
+    aeson
+    avh4-lib
+    base
+    bimap
+    binary
+    bytestring
+    containers
+    elm-format-markdown
+    mtl
+    optparse-applicative
+    relude
+    text
+  ];
+  testHaskellDepends = [
+    aeson
+    avh4-lib
+    base
+    bimap
+    binary
+    bytestring
+    containers
+    elm-format-markdown
+    elm-format-test-lib
+    hspec
+    mtl
+    optparse-applicative
+    relude
+    split
+    tasty
+    tasty-hspec
+    tasty-hunit
+    text
+  ];
+  testToolDepends = [ tasty-discover ];
+  doHaddock = false;
+  description = "Common code used by elm-format and elm-refactor";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-markdown.nix
new file mode 100644
index 000000000000..639870aa4671
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-markdown.nix
@@ -0,0 +1,29 @@
+{
+  mkDerivation,
+  base,
+  containers,
+  fetchgit,
+  lib,
+  mtl,
+  text,
+}:
+mkDerivation {
+  pname = "elm-format-markdown";
+  version = "0.0.0.1";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "13i1wgva6p9zsx1a7sfb3skc0rv187isb920chkhljyh48c12k8l";
+    rev = "d07fddc8c0eef412dba07be4ab8768d6abcca796";
+    fetchSubmodules = true;
+  };
+  postUnpack = "sourceRoot+=/elm-format-markdown; echo source root reset to $sourceRoot";
+  libraryHaskellDepends = [
+    base
+    containers
+    mtl
+    text
+  ];
+  doHaddock = false;
+  description = "Markdown parsing for Elm documentation comments";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix
new file mode 100644
index 000000000000..48c86d2e3c37
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix
@@ -0,0 +1,62 @@
+{
+  mkDerivation,
+  avh4-lib,
+  base,
+  containers,
+  fetchgit,
+  filepath,
+  hspec,
+  hspec-core,
+  hspec-golden,
+  lib,
+  mtl,
+  split,
+  tasty,
+  tasty-discover,
+  tasty-hspec,
+  tasty-hunit,
+  text,
+}:
+mkDerivation {
+  pname = "elm-format-test-lib";
+  version = "0.0.0.1";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "13i1wgva6p9zsx1a7sfb3skc0rv187isb920chkhljyh48c12k8l";
+    rev = "d07fddc8c0eef412dba07be4ab8768d6abcca796";
+    fetchSubmodules = true;
+  };
+  postUnpack = "sourceRoot+=/elm-format-test-lib; echo source root reset to $sourceRoot";
+  libraryHaskellDepends = [
+    avh4-lib
+    base
+    containers
+    filepath
+    hspec
+    hspec-core
+    hspec-golden
+    mtl
+    split
+    tasty-hunit
+    text
+  ];
+  testHaskellDepends = [
+    avh4-lib
+    base
+    containers
+    filepath
+    hspec
+    hspec-core
+    hspec-golden
+    mtl
+    split
+    tasty
+    tasty-hspec
+    tasty-hunit
+    text
+  ];
+  testToolDepends = [ tasty-discover ];
+  doHaddock = false;
+  description = "Test helpers used by elm-format-tests and elm-refactor-tests";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format.nix
new file mode 100644
index 000000000000..b7a805abb57b
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format.nix
@@ -0,0 +1,78 @@
+{
+  mkDerivation,
+  aeson,
+  ansi-wl-pprint,
+  avh4-lib,
+  base,
+  bytestring,
+  elm-format-lib,
+  elm-format-test-lib,
+  fetchgit,
+  hspec,
+  lib,
+  optparse-applicative,
+  QuickCheck,
+  quickcheck-io,
+  relude,
+  tasty,
+  tasty-hspec,
+  tasty-hunit,
+  tasty-quickcheck,
+  text,
+}:
+mkDerivation rec {
+  pname = "elm-format";
+  version = "0.8.8";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "0klhnfvy1l6mck46qwk6pp4d66cvj0m5w91ylghdcr4fb6ka1gp0";
+    rev = "b06902f1e450f8be1e7b318caab7ccb1950893fa";
+    fetchSubmodules = true;
+  };
+  isLibrary = false;
+  isExecutable = true;
+  executableHaskellDepends = [
+    aeson
+    ansi-wl-pprint
+    avh4-lib
+    base
+    bytestring
+    elm-format-lib
+    optparse-applicative
+    relude
+    text
+  ];
+  testHaskellDepends = [
+    aeson
+    ansi-wl-pprint
+    avh4-lib
+    base
+    bytestring
+    elm-format-lib
+    elm-format-test-lib
+    hspec
+    optparse-applicative
+    QuickCheck
+    quickcheck-io
+    relude
+    tasty
+    tasty-hspec
+    tasty-hunit
+    tasty-quickcheck
+    text
+  ];
+  doHaddock = false;
+  homepage = "https://elm-lang.org";
+  description = "A source code formatter for Elm";
+  license = lib.licenses.bsd3;
+  mainProgram = "elm-format";
+  postPatch = ''
+    mkdir -p ./generated
+    cat <<EOHS > ./generated/Build_elm_format.hs
+    module Build_elm_format where
+
+    gitDescribe :: String
+    gitDescribe = "${version}"
+    EOHS
+  '';
+}
