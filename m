From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make work in more cases
Date: Mon, 06 Nov 2023 20:37:29 +0000
Message-ID: <265925.patch.f4bddddb771c@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925/commits/f4bddddb771ca3db5a5a8a78abb470880429fdbf
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib/compose.nix             | 3 ++-
 pkgs/test/haskell/setBuildTarget/Test.hs                     | 4 ++++
 .../test/haskell/setBuildTarget/haskell-setBuildTarget.cabal | 5 +++++
 3 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/haskell/setBuildTarget/Test.hs

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index fa6d2a20a9a2..49397801a09a 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -209,7 +209,8 @@ rec {
    *   > setBuildTarget "server" (callCabal2nix "thePackageName" thePackageSrc {})
    *
    */
-  setBuildTargets = xs: overrideCabal (drv: { buildTarget = lib.concatStringsSep " " xs; });
+  setBuildTargets = xs: justStaticExecutables
+     (dontCheck (overrideCabal (drv: { buildTarget = lib.concatStringsSep " " xs; })));
   setBuildTarget = x: setBuildTargets [x];
 
   doHyperlinkSource = overrideCabal (drv: { hyperlinkSource = true; });
diff --git a/pkgs/test/haskell/setBuildTarget/Test.hs b/pkgs/test/haskell/setBuildTarget/Test.hs
new file mode 100644
index 000000000000..584807fff806
--- /dev/null
+++ b/pkgs/test/haskell/setBuildTarget/Test.hs
@@ -0,0 +1,4 @@
+module Main where
+
+main :: IO ()
+main = putStrLn "PASS!"
diff --git a/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal b/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal
index 7395e139451c..7986b2537683 100644
--- a/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal
+++ b/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal
@@ -14,3 +14,8 @@ executable bar
   main-is:             Bar.hs
   build-depends:       base
   default-language:    Haskell2010
+
+test-suite tests
+  main-is:             Test.hs
+  build-depends:       base
+  default-language:    Haskell2010
