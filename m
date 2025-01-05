From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] elmPackages.elm-format: build using GHC 9.4
Date: Sun, 05 Jan 2025 01:30:54 +0000
Message-ID: <371032.patch.6df185049563@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/6df185049563d9a635b954d879d8cfdfa2a998c5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elm-format 0.8.7 supports GHC 9.4. Compared to using GHC 9.2, using that
version causes less friction since it ships text >= 2.0 by default.
---
 pkgs/development/compilers/elm/default.nix    |  6 +-
 .../compilers/elm/packages/ghc9_2/default.nix | 60 ----------------
 .../packages/ghc9_2/elm-format/avh4-lib.nix   | 60 ----------------
 .../ghc9_2/elm-format/elm-format-lib.nix      | 72 -------------------
 .../ghc9_2/elm-format/elm-format-markdown.nix | 28 --------
 .../ghc9_2/elm-format/elm-format-test-lib.nix | 61 ----------------
 .../packages/ghc9_2/elm-format/elm-format.nix | 68 ------------------
 .../compilers/elm/packages/ghc9_4/default.nix | 53 ++++++++++++++
 .../packages/ghc9_4/elm-format/avh4-lib.nix   | 60 ++++++++++++++++
 .../ghc9_4/elm-format/elm-format-lib.nix      | 72 +++++++++++++++++++
 .../ghc9_4/elm-format/elm-format-markdown.nix | 28 ++++++++
 .../ghc9_4/elm-format/elm-format-test-lib.nix | 61 ++++++++++++++++
 .../packages/ghc9_4/elm-format/elm-format.nix | 68 ++++++++++++++++++
 13 files changed, 345 insertions(+), 352 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index c9a6c0f48a4f..c4bd0c5c34f4 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -13,14 +13,14 @@ let
   # Haskell packages that require ghc 8.10
   hs810Pkgs = import ./packages/ghc8_10 { inherit pkgs lib; };
 
-  # Haskell packages that require ghc 9.2
-  hs92Pkgs = import ./packages/ghc9_2 { inherit pkgs lib; };
+  # Haskell packages that require ghc 9.4
+  hs94Pkgs = import ./packages/ghc9_4 { inherit pkgs lib; };
 
   # Patched, originally npm-downloaded, packages
   patchedNodePkgs = import ./packages/node { inherit pkgs lib nodejs makeWrapper; };
 
   assembleScope = self: basics:
-    (hs96Pkgs self).elmPkgs // (hs92Pkgs self).elmPkgs // (hs810Pkgs self).elmPkgs // (patchedNodePkgs self) // basics;
+    (hs96Pkgs self).elmPkgs // (hs94Pkgs self).elmPkgs // (hs810Pkgs self).elmPkgs // (patchedNodePkgs self) // basics;
 in
 lib.makeScope pkgs.newScope
   (self: assembleScope self
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/default.nix b/pkgs/development/compilers/elm/packages/ghc9_2/default.nix
deleted file mode 100644
index 00cb7f6cf53b..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ pkgs, lib }:
-
-self:
-pkgs.haskell.packages.ghc92.override {
-  overrides =
-    self: super:
-    let
-      inherit (pkgs.haskell.lib.compose) justStaticExecutables overrideCabal doJailbreak;
-      elmPkgs = rec {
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
-
-      # elm-format requires text >= 2.0
-      text = self.text_2_0_2;
-      # unordered-container's tests indirectly depend on text < 2.0
-      unordered-containers = overrideCabal (drv: { doCheck = false; }) super.unordered-containers;
-      # relude-1.1.0.0's tests depend on hedgehog < 1.2, which indirectly depends on text < 2.0
-      relude = overrideCabal (drv: { doCheck = false; }) super.relude;
-    };
-}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
deleted file mode 100644
index 472afd58b6e8..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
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
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix
deleted file mode 100644
index 823c2c3f2729..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix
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
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix
deleted file mode 100644
index 4d3420da3f6c..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix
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
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
deleted file mode 100644
index c9ddc2b25293..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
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
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
deleted file mode 100644
index 7a8cf08f644d..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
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
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/default.nix b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
new file mode 100644
index 000000000000..c563a0a7f07f
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/default.nix
@@ -0,0 +1,53 @@
+{ pkgs, lib }:
+
+self:
+pkgs.haskell.packages.ghc94.override {
+  overrides =
+    self: super:
+    let
+      inherit (pkgs.haskell.lib.compose) justStaticExecutables overrideCabal doJailbreak;
+      elmPkgs = rec {
+        /*
+          The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
+          `package/nix/build.sh`
+        */
+        elm-format = justStaticExecutables (
+          overrideCabal (drv: {
+            jailbreak = true;
+            doHaddock = false;
+            postPatch = ''
+              mkdir -p ./generated
+              cat <<EOHS > ./generated/Build_elm_format.hs
+              module Build_elm_format where
+              gitDescribe :: String
+              gitDescribe = "${drv.version}"
+              EOHS
+            '';
+
+            description = "Formats Elm source code according to a standard set of rules based on the official Elm Style Guide";
+            homepage = "https://github.com/avh4/elm-format";
+            license = lib.licenses.bsd3;
+            maintainers = with lib.maintainers; [
+              avh4
+              turbomack
+            ];
+          }) (self.callPackage ./elm-format/elm-format.nix { })
+        );
+      };
+
+      fixHaddock = overrideCabal (_: {
+        configureFlags = [ "--ghc-option=-Wno-error=unused-packages" ];
+        doHaddock = false;
+      });
+    in
+    elmPkgs
+    // {
+      inherit elmPkgs;
+
+      # Needed for elm-format
+      avh4-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/avh4-lib.nix { }));
+      elm-format-lib = fixHaddock (doJailbreak (self.callPackage ./elm-format/elm-format-lib.nix { }));
+      elm-format-test-lib = fixHaddock (self.callPackage ./elm-format/elm-format-test-lib.nix { });
+      elm-format-markdown = fixHaddock (self.callPackage ./elm-format/elm-format-markdown.nix { });
+    };
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
new file mode 100644
index 000000000000..472afd58b6e8
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/avh4-lib.nix
@@ -0,0 +1,60 @@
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
+  tasty-hspec,
+  tasty-hunit,
+  text,
+}:
+mkDerivation {
+  pname = "avh4-lib";
+  version = "0.0.0.1";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
+    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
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
+    tasty-hspec
+    tasty-hunit
+    text
+  ];
+  testToolDepends = [ tasty-discover ];
+  description = "Common code for haskell projects";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
new file mode 100644
index 000000000000..823c2c3f2729
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-lib.nix
@@ -0,0 +1,72 @@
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
+    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
+    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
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
+  description = "Common code used by elm-format and elm-refactor";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
new file mode 100644
index 000000000000..4d3420da3f6c
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-markdown.nix
@@ -0,0 +1,28 @@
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
+    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
+    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
+    fetchSubmodules = true;
+  };
+  postUnpack = "sourceRoot+=/elm-format-markdown; echo source root reset to $sourceRoot";
+  libraryHaskellDepends = [
+    base
+    containers
+    mtl
+    text
+  ];
+  description = "Markdown parsing for Elm documentation comments";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
new file mode 100644
index 000000000000..c9ddc2b25293
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format-test-lib.nix
@@ -0,0 +1,61 @@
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
+    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
+    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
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
+  description = "Test helpers used by elm-format-tests and elm-refactor-tests";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix
new file mode 100644
index 000000000000..7a8cf08f644d
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/ghc9_4/elm-format/elm-format.nix
@@ -0,0 +1,68 @@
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
+mkDerivation {
+  pname = "elm-format";
+  version = "0.8.7";
+  src = fetchgit {
+    url = "https://github.com/avh4/elm-format";
+    sha256 = "04l1bn4w8q3ifd6mc4mfrqxfbihmqnpfjdn6gr0x2jqcasjbk0bi";
+    rev = "b5cca4c26b473dab06e5d73b98148637e4770d45";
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
+  homepage = "https://elm-lang.org";
+  description = "Source code formatter for Elm";
+  license = lib.licenses.bsd3;
+  mainProgram = "elm-format";
+}
