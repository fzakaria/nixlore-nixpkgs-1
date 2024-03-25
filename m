From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/generic/setup.sh: extract Make logic
Date: Mon, 25 Mar 2024 04:36:15 +0000
Message-ID: <298838.patch.1b204ad32984@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838/commits/1b204ad32984c8afcb7c401b0bb701e065bb6f5b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract Make-related logics into separate functions.
- Bash functions to call configure-script-related logics
    - scriptConfigure
- Bash functions to call the make-related logics
    - makeBuild
    - makeCheck
    - makeInstall
    - makeInstallCheck
    - makeDist
- Benefits:
    - Increase reusability. If applied, developers can call them from
      their pre* or post* phases when using language- or
      framework-specific build helpers that overwrites those Make-based
      phases.

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 doc/stdenv/stdenv.chapter.md | 24 ++++++++++++++++++++++++
 pkgs/stdenv/generic/setup.sh | 36 ++++++++++++++++++++++++------------
 2 files changed, 48 insertions(+), 12 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index ce0dacb7148e..f6e60d20673f 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -772,6 +772,10 @@ Hook executed at the start of the configure phase.
 
 Hook executed at the end of the configure phase.
 
+::: {.note}
+If you wish to run `$configureScript` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}Configure` hooks, you can run the shell function `scriptConfigure`.
+:::
+
 ### The build phase {#build-phase}
 
 The build phase is responsible for actually building the package (e.g. compiling it). The default `buildPhase` calls `make` if a file named `Makefile`, `makefile` or `GNUmakefile` exists in the current directory (or the `makefile` is explicitly set); otherwise it does nothing.
@@ -828,6 +832,10 @@ You can set flags for `make` through the `makeFlags` variable.
 
 Before and after running `make`, the hooks `preBuild` and `postBuild` are called, respectively.
 
+::: {.note}
+If you wish to run `make` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}Build` hooks, you can run the shell function `makeBuild`.
+:::
+
 ### The check phase {#ssec-check-phase}
 
 The check phase checks whether the package was built correctly by running its test suite. The default `checkPhase` calls `make $checkTarget`, but only if the [`doCheck` variable](#var-stdenv-doCheck) is enabled.
@@ -875,6 +883,10 @@ Hook executed at the start of the check phase.
 
 Hook executed at the end of the check phase.
 
+::: {.note}
+If you wish to run `make $checkTarget` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}Check` hooks, you can run the shell function `makeCheck`.
+:::
+
 ### The install phase {#ssec-install-phase}
 
 The install phase is responsible for installing the package in the Nix store under `out`. The default `installPhase` creates the directory `$out` and calls `make install`.
@@ -909,6 +921,10 @@ Hook executed at the start of the install phase.
 
 Hook executed at the end of the install phase.
 
+::: {.note}
+If you wish to run `make $installTargets` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}Install` hooks, you can run the shell function `makeInstall`.
+:::
+
 ### The fixup phase {#ssec-fixup-phase}
 
 The fixup phase performs (Nix-specific) post-processing actions on the files installed under `$out` by the install phase. The default `fixupPhase` does the following:
@@ -1106,6 +1122,10 @@ Hook executed at the start of the installCheck phase.
 
 Hook executed at the end of the installCheck phase.
 
+::: {.note}
+If you wish to run `make $installCheckTarget` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}InstallCheck` hooks, you can run the shell function `makeInstallCheck`.
+:::
+
 ### The distribution phase {#ssec-distribution-phase}
 
 The distribution phase is intended to produce a source distribution of the package. The default `distPhase` first calls `make dist`, then it copies the resulting source tarballs to `$out/tarballs/`. This phase is only executed if the attribute `doDist` is set.
@@ -1140,6 +1160,10 @@ Hook executed at the start of the distribution phase.
 
 Hook executed at the end of the distribution phase.
 
+::: {.note}
+If you wish to run `make $distTarget` with flags compiled via all the variables described above, but wish to avoid running `{pre,post}Dist` hooks, you can run the shell function `makeDist`.
+:::
+
 ## Shell functions and utilities {#ssec-stdenv-functions}
 
 The standard environment provides a number of useful functions.
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1c5c82be25b7..26fb63653acc 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1422,7 +1422,11 @@ fixLibtool() {
 
 configurePhase() {
     runHook preConfigure
+    scriptConfigure
+    runHook postConfigure
+}
 
+scriptConfigure() {
     # set to empty if unset
     : "${configureScript=}"
 
@@ -1498,14 +1502,16 @@ configurePhase() {
     else
         echo "no configure script, doing nothing"
     fi
-
-    runHook postConfigure
 }
 
 
 buildPhase() {
     runHook preBuild
+    makeBuild
+    runHook postBuild
+}
 
+makeBuild() {
     if [[ -z "${makeFlags-}" && -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
         echo "no Makefile or custom buildPhase, doing nothing"
     else
@@ -1522,14 +1528,16 @@ buildPhase() {
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
     fi
-
-    runHook postBuild
 }
 
 
 checkPhase() {
     runHook preCheck
+    makeCheck
+    runHook postCheck
+}
 
+makeCheck() {
     if [[ -z "${foundMakefile:-}" ]]; then
         echo "no Makefile or custom checkPhase, doing nothing"
         runHook postCheck
@@ -1569,11 +1577,14 @@ checkPhase() {
 
 installPhase() {
     runHook preInstall
+    makeInstall
+    runHook postInstall
+}
 
+makeInstall() {
     # Dont reuse 'foundMakefile' set in buildPhase, a makefile may have been created in buildPhase
     if [[ -z "${makeFlags-}" && -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
         echo "no Makefile or custom installPhase, doing nothing"
-        runHook postInstall
         return
     else
         foundMakefile=1
@@ -1594,8 +1605,6 @@ installPhase() {
     echoCmd 'install flags' "${flagsArray[@]}"
     make ${makefile:+-f $makefile} "${flagsArray[@]}"
     unset flagsArray
-
-    runHook postInstall
 }
 
 
@@ -1656,7 +1665,11 @@ fixupPhase() {
 
 installCheckPhase() {
     runHook preInstallCheck
+    makeInstallCheck
+    runHook postInstallCheck
+}
 
+makeInstallCheck() {
     if [[ -z "${foundMakefile:-}" ]]; then
         echo "no Makefile or custom installCheckPhase, doing nothing"
     #TODO(@oxij): should flagsArray influence make -n?
@@ -1678,14 +1691,15 @@ installCheckPhase() {
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
     fi
-
-    runHook postInstallCheck
 }
 
 
 distPhase() {
     runHook preDist
-
+    makeDist
+    runHook postDist
+}
+makeDist() {
     local flagsArray=()
     concatTo flagsArray distFlags distFlagsArray distTarget=dist
 
@@ -1700,8 +1714,6 @@ distPhase() {
         # shellcheck disable=SC2086
         cp -pvd ${tarballs[*]:-*.tar.gz} "$out/tarballs"
     fi
-
-    runHook postDist
 }
 
 
