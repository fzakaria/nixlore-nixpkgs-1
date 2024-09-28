From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] treewide: specify stdenv in srcOnly calls
Date: Sat, 28 Sep 2024 22:50:19 +0000
Message-ID: <345198.patch.fbcfd5812569@nixpkgs.nixlore.dev>
In-Reply-To: <345198@nixpkgs.nixlore.dev>
References: <345198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345198/commits/fbcfd5812569148bac57d79ff27225b0afd3c205
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix                  | 2 ++
 pkgs/development/compilers/ghc/common-hadrian.nix            | 3 +++
 pkgs/development/tools/build-managers/gradle/update-deps.nix | 3 +++
 3 files changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 35f6601d60be..5d1b5926f749 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,5 @@
 { stdenv
+, stdenvNoCC
 , lib
 , callPackage
 , fetchurl
@@ -70,6 +71,7 @@ in
         url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
         sha256 = "0cxpv9q681nk7gjcs1msn2rnj8i86hlrkb0x4ja1id42aj4xwrqy";
       };
+      stdenv = stdenvNoCC;
     };
 
     tests = { inherit (nixosTests) vscode-remote-ssh; };
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 31d1e52ea95b..e6b76dc8ac1e 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -10,6 +10,7 @@
 
 { lib
 , stdenv
+, stdenvNoCC
 , pkgsBuildTarget
 , pkgsHostTarget
 , targetPackages
@@ -201,6 +202,8 @@
         ++ lib.optionals (lib.elem version [ "9.8.1" "9.8.2" ]) [
           ../../tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch
         ];
+
+      stdenv = stdenvNoCC;
     }
 
   # GHC's build system hadrian built from the GHC-to-build's source tree
diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 96e46a0d98fd..51959fa69f38 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -1,6 +1,7 @@
 { lib
 , runtimeShell
 , srcOnly
+, stdenvNoCC
 , writeTextFile
 , writeShellScript
 , path
@@ -38,6 +39,8 @@ let
   source = srcOnly (pkg.overrideAttrs (old: {
     mitmCache = "";
     gradleInitScript = ./init-deps.gradle;
+
+    stdenv = old.stdenv or stdenvNoCC;
   }));
   sourceDrvPath = builtins.unsafeDiscardOutputDependency source.drvPath;
   nixShellKeep = lib.concatMapStringsSep " " (x: "--keep ${x}") keep;
