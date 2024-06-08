From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] haskell.compiler.ghc948: fix expression file name
Date: Sat, 08 Jun 2024 20:47:42 +0000
Message-ID: <318363.patch.702d636d7894@nixpkgs.nixlore.dev>
In-Reply-To: <318363@nixpkgs.nixlore.dev>
References: <318363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318363/commits/702d636d789428464d4be337381ab13937b4e0b9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a left over to do from #308776. Rebasing existing PR (prior
to #308776) would need to be rebased on a change before the commit
included in this PR.
---
 pkgs/development/compilers/ghc/9.4.8.fixme.nix | 6 ------
 pkgs/development/compilers/ghc/9.4.8.nix       | 6 ++++++
 pkgs/top-level/haskell-packages.nix            | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.4.8.fixme.nix
 create mode 100644 pkgs/development/compilers/ghc/9.4.8.nix

diff --git a/pkgs/development/compilers/ghc/9.4.8.fixme.nix b/pkgs/development/compilers/ghc/9.4.8.fixme.nix
deleted file mode 100644
index a98d7404b7ac..000000000000
--- a/pkgs/development/compilers/ghc/9.4.8.fixme.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-# DO NOT port this expression to hadrian. It is not possible to build a GHC
-# cross compiler with 9.4.* and hadrian.
-import ./common-make-native-bignum.nix {
-  version = "9.4.8";
-  sha256 = "0bf407eb67fe3e3c24b0f4c8dea8cb63e07f63ca0f76cf2058565143507ab85e";
-}
diff --git a/pkgs/development/compilers/ghc/9.4.8.nix b/pkgs/development/compilers/ghc/9.4.8.nix
new file mode 100644
index 000000000000..a98d7404b7ac
--- /dev/null
+++ b/pkgs/development/compilers/ghc/9.4.8.nix
@@ -0,0 +1,6 @@
+# DO NOT port this expression to hadrian. It is not possible to build a GHC
+# cross compiler with 9.4.* and hadrian.
+import ./common-make-native-bignum.nix {
+  version = "9.4.8";
+  sha256 = "0bf407eb67fe3e3c24b0f4c8dea8cb63e07f63ca0f76cf2058565143507ab85e";
+}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 75f0e54d697c..562c4d732824 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -229,7 +229,7 @@ in {
       buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_12;
       llvmPackages = pkgs.llvmPackages_12;
     };
-    ghc948 = callPackage ../development/compilers/ghc/9.4.8.fixme.nix {
+    ghc948 = callPackage ../development/compilers/ghc/9.4.8.nix {
       bootPkgs =
         # Building with 9.2 is broken due to
         # https://gitlab.haskell.org/ghc/ghc/-/issues/21914
