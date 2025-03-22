From: "Thomas Miedema" <thomasmiedema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.haskell.setBuildTarget: demonstrate configure bug
Date: Sat, 22 Mar 2025 23:36:39 +0000
Message-ID: <392228.patch.6b679f5db948@nixpkgs.nixlore.dev>
In-Reply-To: <392228@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228/commits/6b679f5db9483176418f47812e2c8099f2222e65
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a seemingly harmless and unused library component to the test for
setBuildTarget makes the test fail in the installPhase (`./Setup
register ..`) with:

  Error: Setup: '/nix/store/ah2iqzixws3fkhvlml0859hqzjjrvgsz-ghc-9.8.4/bin/ghc'
  exited with an error:
  <command line>: Could not find module ‘SomeModule’.
  Use -v to see a list of the files searched for.
---
 pkgs/test/haskell/setBuildTarget/default.nix                | 3 ++-
 pkgs/test/haskell/setBuildTarget/src/SomeModule.hs          | 1 +
 .../haskell/setBuildTarget/src/haskell-setBuildTarget.cabal | 6 ++++++
 3 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/haskell/setBuildTarget/src/SomeModule.hs

diff --git a/pkgs/test/haskell/setBuildTarget/default.nix b/pkgs/test/haskell/setBuildTarget/default.nix
index e7956b0086f4..26a7b264a221 100644
--- a/pkgs/test/haskell/setBuildTarget/default.nix
+++ b/pkgs/test/haskell/setBuildTarget/default.nix
@@ -19,8 +19,9 @@ let
       pname = "haskell-setBuildTarget";
       version = "0.1.0.0";
       src = ./src;
-      isLibrary = false;
+      isLibrary = true;
       isExecutable = true;
+      libraryHaskellDepends = [ base ];
       executableHaskellDepends = [ base ];
       testHaskellDepends = [ base ];
       license = "unknown";
diff --git a/pkgs/test/haskell/setBuildTarget/src/SomeModule.hs b/pkgs/test/haskell/setBuildTarget/src/SomeModule.hs
new file mode 100644
index 000000000000..a1058854828e
--- /dev/null
+++ b/pkgs/test/haskell/setBuildTarget/src/SomeModule.hs
@@ -0,0 +1 @@
+module SomeModule where
diff --git a/pkgs/test/haskell/setBuildTarget/src/haskell-setBuildTarget.cabal b/pkgs/test/haskell/setBuildTarget/src/haskell-setBuildTarget.cabal
index d59a7ca933cb..e4fe60a0f3b1 100644
--- a/pkgs/test/haskell/setBuildTarget/src/haskell-setBuildTarget.cabal
+++ b/pkgs/test/haskell/setBuildTarget/src/haskell-setBuildTarget.cabal
@@ -15,6 +15,12 @@ executable bar
   build-depends:       base
   default-language:    Haskell2010
 
+-- A library that the executables don't depend on.
+library
+  exposed-modules:     SomeModule
+  build-depends:       base
+  default-language:    Haskell2010
+
 test-suite sometest
   type:                exitcode-stdio-1.0
   main-is:             sometest.hs
