From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc9121: init at 9.12.1
Date: Sat, 21 Dec 2024 19:49:39 +0000
Message-ID: <367194.patch.6aa92d67267c@nixpkgs.nixlore.dev>
In-Reply-To: <367194@nixpkgs.nixlore.dev>
References: <367194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367194/commits/6aa92d67267ca48123ac94e883a6b1b99651fce7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haskell.org/ghc/blog/20241216-ghc-9.12.1-released.html
---
 pkgs/development/compilers/ghc/9.12.1.nix     |  4 ++++
 .../compilers/ghc/common-hadrian.nix          |  3 ++-
 .../tools/haskell/hadrian/hadrian.nix         |  6 ++++++
 pkgs/top-level/haskell-packages.nix           | 20 +++++++++++++++++++
 pkgs/top-level/release-haskell.nix            |  1 +
 5 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/ghc/9.12.1.nix

diff --git a/pkgs/development/compilers/ghc/9.12.1.nix b/pkgs/development/compilers/ghc/9.12.1.nix
new file mode 100644
index 000000000000..914c111e144b
--- /dev/null
+++ b/pkgs/development/compilers/ghc/9.12.1.nix
@@ -0,0 +1,4 @@
+import ./common-hadrian.nix rec {
+  version = "9.12.1";
+  sha256 = "4a7410bdeec70f75717087b8f94bf5a6598fd61b3a0e1f8501d8f10be1492754";
+}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 7bb2135779a4..3ea73b14653a 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -43,7 +43,8 @@
               || stdenv.targetPlatform.isPower
               || stdenv.targetPlatform.isSparc
               || stdenv.targetPlatform.isAarch64
-              || stdenv.targetPlatform.isGhcjs)
+              || stdenv.targetPlatform.isGhcjs
+              || (lib.versionAtLeast version "9.12" && stdenv.targetPlatform.isRiscV64))
 , # LLVM is conceptually a run-time-only dependency, but for
   # non-x86, we need LLVM to bootstrap later stages, so it becomes a
   # build-time dependency too.
diff --git a/pkgs/development/tools/haskell/hadrian/hadrian.nix b/pkgs/development/tools/haskell/hadrian/hadrian.nix
index e65481b79da2..c7cd894fcfe7 100644
--- a/pkgs/development/tools/haskell/hadrian/hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/hadrian.nix
@@ -47,6 +47,12 @@ mkDerivation {
     # See https://gitlab.haskell.org/ghc/ghc/-/merge_requests/1190
     "-O0"
   ];
+  jailbreak =
+    # Ignore lower bound on directory. Upstream uses this to avoid a race condition
+    # that only seems to affect Windows. We never build GHC natively on Windows.
+    # https://gitlab.haskell.org/ghc/ghc/-/issues/24382
+    # https://gitlab.haskell.org/ghc/ghc/-/commit/a2c033cf82635c83f3107706634bebee43297b99
+    (lib.versionAtLeast ghcVersion "9.12" && lib.versionOlder ghcVersion "9.13");
   isLibrary = false;
   isExecutable = true;
   executableHaskellDepends =
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 95a4da66225a..eac5f91a8b57 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -462,6 +462,20 @@ in
         llvmPackages = pkgs.llvmPackages_15;
       };
       ghc910 = compiler.ghc9101;
+      ghc9121 = callPackage ../development/compilers/ghc/9.12.1.nix {
+        bootPkgs =
+          # No suitable bindist packaged yet
+          bb.packages.ghc9101;
+        inherit (buildPackages.python3Packages) sphinx;
+        # Need to use apple's patched xattr until
+        # https://github.com/xattr/xattr/issues/44 and
+        # https://github.com/xattr/xattr/issues/55 are solved.
+        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
+        # 2024-12-21: Support range >= 13 && < 20
+        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_19;
+        llvmPackages = pkgs.llvmPackages_19;
+      };
+      ghc912 = compiler.ghc9121;
       ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -648,6 +662,12 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.10.x.nix { };
       };
       ghc910 = packages.ghc9101;
+      ghc9121 = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc9121;
+        ghc = bh.compiler.ghc9121;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
+      };
+      ghc912 = packages.ghc9121;
       ghcHEAD = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghcHEAD;
         ghc = bh.compiler.ghcHEAD;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index a969210f3683..0751f936d355 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -82,6 +82,7 @@ let
     ghc983
     ghc984
     ghc9101
+    ghc9121
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
