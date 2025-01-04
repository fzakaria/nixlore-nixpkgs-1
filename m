From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] git-fast-export: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:21 +0000
Message-ID: <370895.patch.cd48b3042c8b@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/cd48b3042c8b6dc8e8ad28ea423c066e9661d347
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fast-export/package.nix | 28 ++++++++++++++-------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
index f94bf3a3e580..c12e760bf495 100644
--- a/pkgs/by-name/gi/git-fast-export/package.nix
+++ b/pkgs/by-name/gi/git-fast-export/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   mercurial,
   makeWrapper,
   nix-update-script,
@@ -27,7 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    gitMinimal
+    makeWrapper
+  ];
   buildInputs = [
     mercurial.python
     mercurial
@@ -48,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for script in $out/bin/*.sh; do
       wrapProgram $script \
-        --prefix PATH : "${git}/bin":"${mercurial.python}/bin":$libexec \
+        --prefix PATH : "${gitMinimal}/bin":"${mercurial.python}/bin":$libexec \
         --prefix PYTHONPATH : "${mercurial}/${mercurial.python.sitePackages}":$sitepackagesPath
     done
   '';
@@ -56,22 +59,28 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   # deliberately not adding git or hg into nativeInstallCheckInputs - package should
   # be able to work without them in runtime env
+
+  nativeCheckInputs = [
+    gitMinimal
+    mercurial
+  ];
+
   installCheckPhase = ''
     mkdir repo-hg
     pushd repo-hg
-    ${mercurial}/bin/hg init
+    hg init
     echo foo > bar
-    ${mercurial}/bin/hg add bar
-    ${mercurial}/bin/hg commit --message "baz"
+    hg add bar
+    hg commit --message "baz"
     popd
 
     mkdir repo-git
     pushd repo-git
-    ${git}/bin/git init
-    ${git}/bin/git config core.ignoreCase false  # for darwin
+    git init
+    git config core.ignoreCase false  # for darwin
     $out/bin/hg-fast-export.sh -r ../repo-hg/ --hg-hash
     for s in "foo" "bar" "baz" ; do
-      (${git}/bin/git show | grep $s > /dev/null) && echo $s found
+      (git show | grep $s > /dev/null) && echo $s found
     done
     popd
   '';
@@ -84,5 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.koral ];
     platforms = lib.platforms.unix;
+    mainProgram = "hg-fast-export.sh";
   };
 })
