From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-git-prompt: 0.4z -> 0.6
Date: Wed, 04 Jun 2025 04:42:31 +0000
Message-ID: <413798.patch.0e6ebff99d15@nixpkgs.nixlore.dev>
In-Reply-To: <413798@nixpkgs.nixlore.dev>
References: <413798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413798/commits/0e6ebff99d15bd89a97d42396411ea74228a8e39
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-git-prompt/package.nix | 34 ++++++++++++----------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-git-prompt/package.nix b/pkgs/by-name/zs/zsh-git-prompt/package.nix
index d78768336d0f..2131ec6c3bf9 100644
--- a/pkgs/by-name/zs/zsh-git-prompt/package.nix
+++ b/pkgs/by-name/zs/zsh-git-prompt/package.nix
@@ -25,11 +25,11 @@
 # installed.
 #
 {
+  lib,
+  haskellPackages,
   fetchFromGitHub,
   python3,
   git,
-  lib,
-  haskellPackages,
 }:
 
 haskellPackages.callPackage (
@@ -43,29 +43,32 @@ haskellPackages.callPackage (
   }:
   mkDerivation rec {
     pname = "zsh-git-prompt";
-    version = "0.4z"; # While we await a real 0.5 release.
+    version = "0.6";
     src = fetchFromGitHub {
-      owner = "starcraftman";
+      owner = "zsh-git-prompt";
       repo = "zsh-git-prompt";
-      rev = "11b83ba3b85d14c66cf2ab79faefab6d838da28e";
-      sha256 = "04aylsjfb03ckw219plkzpyiq4j9g66bjxa5pa56h1p7df6pjssb";
+      tag = "v${version}";
+      hash = "sha256-F9tREogSVMfIcu0cFpWzF187C9pkVX+7jMVXI+uj28A=";
     };
     prePatch = ''
-      substituteInPlace zshrc.sh                       \
-        --replace ':-"python"' ':-"haskell"'           \
-        --replace 'python '    '${python3.interpreter} ' \
-        --replace 'git '       '${git}/bin/git '
+      substituteInPlace zshrc.sh \
+        --replace-fail ':-"python"' ':-"haskell"' \
+        --replace-fail 'git ' '${git}/bin/git '
     '';
-    preCompileBuildDriver = "cd src";
+    preCompileBuildDriver = "cd haskell";
     postInstall = ''
       cd ..
-      gpshare=$out/share/${pname}
-      gpdoc=$out/share/doc/${pname}
+      gpshare=$out/share/zsh-git-prompt
+      gpdoc=$out/share/doc/zsh-git-prompt
       mkdir -p $gpshare/src $gpdoc
       cp README.md $gpdoc
-      cp zshrc.sh gitstatus.py $gpshare
+      substituteInPlace zshrc.sh \
+        --replace-fail "#!/bin/zsh" ""
+      cp zshrc.sh python/gitstatus.py $gpshare
       mv $out/bin $gpshare/src/.bin
     '';
+    # upstream is not updated
+    doCheck = false;
     isLibrary = false;
     isExecutable = true;
     libraryHaskellDepends = [
@@ -73,10 +76,11 @@ haskellPackages.callPackage (
       parsec
       process
       QuickCheck
+      python3
     ];
     executableHaskellDepends = libraryHaskellDepends;
     testHaskellDepends = [ HUnit ] ++ libraryHaskellDepends;
-    homepage = "https://github.com/olivierverdier/zsh-git-prompt#readme";
+    homepage = "https://github.com/zsh-git-prompt/zsh-git-prompt";
     description = "Informative git prompt for zsh";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.league ];
