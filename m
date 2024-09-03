From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/85] haskell.compiler.*: don't declare stage0 ghc as dep to stdenv
Date: Tue, 03 Sep 2024 15:12:12 +0000
Message-ID: <339272.patch.0cac1f100d43@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272/commits/0cac1f100d430a58733616e9fbe7010374b05112
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some GHC bindists have a normal `$out/lib` directory which contains
symlinks to all core libs. Because it is a normal lib directory, the
bintools setup hook will pick up on it and cause ld to pass the
appropriate -L and -rpath flags. We do not want this to happen,
especially in the case of the stage2 compiler. Not only will the final
ghc have an unnecessary reference (and thus increased closure size) to
the binary ghc, but the extra libraries in the rpath mess with the rts
and cause e.g. segfaults in GHCi.

Unfortunately, there is no way to prevent this. It is a fundamental flaw
in the cc and bintools wrappers that they do not actually distinguish
between the roles of dependencies (build, host, target). Instead
the mangleVar* function will translate the dependencies split up by
roles into platforms. This means that the wrappers can't distinguish
between depsBuildBuild and depsHostTarget (== buildInputs) when natively
compiling. As long as we are natively compiling the wrappers will put
the stage0 ghc (be it in depsBuildBuild, nativeBuildInputs etc.) into
the linker flags of the final ghc.

The solution is to sidestep the issue. We just had ghc in depsBuildBuild
to have it added to PATH. GHC itself will pass the appropriate linker
flags if necessary. To avoid the setup hooks picking up on the GHC
libraries we just don't put it into depsBuildBuild or any other
dependency list. Since the GHC build system accepts the GHC binary via
an absolute path, we don't even need to add the stage0 GHC to PATH.
---
 pkgs/development/compilers/ghc/8.10.7.nix     | 12 +++++++----
 .../compilers/ghc/common-hadrian.nix          | 13 ++++++++----
 .../ghc/common-make-native-bignum.nix         | 12 +++++++----
 pkgs/top-level/haskell-packages.nix           | 20 -------------------
 4 files changed, 25 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index 4a973b000672..82096646c9a2 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -316,6 +316,8 @@ stdenv.mkDerivation (rec {
     for env in $(env | grep '^TARGET_' | sed -E 's|\+?=.*||'); do
       export "''${env#TARGET_}=''${!env}"
     done
+    # Stage0 (build->build) which builds stage 1
+    export GHC="${bootPkgs.ghc}/bin/ghc"
     # GHC is a bit confused on its cross terminology, as these would normally be
     # the *host* tools.
     export CC="${toolPath "cc" targetCC}"
@@ -433,11 +435,13 @@ stdenv.mkDerivation (rec {
     sphinx
   ];
 
-  # Stage0 compiler and the tools/libs it needs to build Stage1. Stage0 is
-  # build->build, Stage1 is build->target (which may be the same as
-  # host->target)
+  # Everything the stage0 compiler needs to build stage1: CC, bintools, extra libs.
+  # See also GHC, {CC,LD,AR}_STAGE0 in preConfigure.
   depsBuildBuild = [
-    bootPkgs.ghc
+    # N.B. We do not declare bootPkgs.ghc in any of the stdenv.mkDerivation
+    # dependency lists to prevent the bintools setup hook from adding ghc's
+    # lib directory to the linker flags. Instead we tell configure about it
+    # via the GHC environment variable.
     buildCC
     # stage0 builds terminfo unconditionally, so we always need ncurses
     ncurses
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 2b3dd4ff4985..52b9c5938fec 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -403,6 +403,9 @@ stdenv.mkDerivation ({
     export CC_STAGE0="$CC_FOR_BUILD"
     export LD_STAGE0="$LD_FOR_BUILD"
     export AR_STAGE0="$AR_FOR_BUILD"
+
+    # Stage0 (build->build) which builds stage 1
+    export GHC="${bootPkgs.ghc}/bin/ghc"
     # GHC is a bit confused on its cross terminology, as these would normally be
     # the *host* tools.
     export CC="${toolPath "cc" targetCC}"
@@ -557,11 +560,13 @@ stdenv.mkDerivation ({
 
   # For building runtime libs
   depsBuildTarget = toolsForTarget;
-  # Stage0 compiler and the tools/libs it needs to build Stage1. Stage0 is
-  # build->build, Stage1 is build->target (which may be the same as
-  # host->target)
+  # Everything the stage0 compiler needs to build stage1: CC, bintools, extra libs.
+  # See also GHC, {CC,LD,AR}_STAGE0 in preConfigure.
   depsBuildBuild = [
-    bootPkgs.ghc
+    # N.B. We do not declare bootPkgs.ghc in any of the stdenv.mkDerivation
+    # dependency lists to prevent the bintools setup hook from adding ghc's
+    # lib directory to the linker flags. Instead we tell configure about it
+    # via the GHC environment variable.
     buildCC
     # stage0 builds terminfo unconditionally, so we always need ncurses
     ncurses
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index f92bba3f5b5a..2e3c60cd99da 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -317,6 +317,8 @@ stdenv.mkDerivation (rec {
     for env in $(env | grep '^TARGET_' | sed -E 's|\+?=.*||'); do
       export "''${env#TARGET_}=''${!env}"
     done
+    # Stage0 (build->build) which builds stage 1
+    export GHC="${bootPkgs.ghc}/bin/ghc"
     # GHC is a bit confused on its cross terminology, as these would normally be
     # the *host* tools.
     export CC="${toolPath "cc" targetCC}"
@@ -451,11 +453,13 @@ stdenv.mkDerivation (rec {
     xattr
   ];
 
-  # Stage0 compiler and the tools/libs it needs to build Stage1. Stage0 is
-  # build->build, Stage1 is build->target (which may be the same as
-  # host->target)
+  # Everything the stage0 compiler needs to build stage1: CC, bintools, extra libs.
+  # See also GHC, {CC,LD,AR}_STAGE0 in preConfigure.
   depsBuildBuild = [
-    bootPkgs.ghc
+    # N.B. We do not declare bootPkgs.ghc in any of the stdenv.mkDerivation
+    # dependency lists to prevent the bintools setup hook from adding ghc's
+    # lib directory to the linker flags. Instead we tell configure about it
+    # via the GHC environment variable.
     buildCC
     # stage0 builds terminfo unconditionally, so we always need ncurses
     ncurses
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ae8eb3f1d6cc..7db5618ec314 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -280,11 +280,6 @@ in {
           bb.packages.ghc928
         else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
           bb.packages.ghc928
-        else if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isLinux then
-          # For unknown reasons, compiling with a bindist GHC causes the final
-          # GHC's rpaths to contain the boot compiler on aarch64-linux / GHC 9.6.*.
-          # Note: Unclear if this is due to host or build aarch64-linux.
-          bb.packages.ghc928
         else
           bb.packages.ghc924Binary;
       inherit (buildPackages.python3Packages) sphinx;
@@ -303,11 +298,6 @@ in {
           bb.packages.ghc928
         else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
           bb.packages.ghc928
-        else if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isLinux then
-          # For unknown reasons, compiling with a bindist GHC causes the final
-          # GHC's rpaths to contain the boot compiler on aarch64-linux / GHC 9.6.*.
-          # Note: Unclear if this is due to host or build aarch64-linux.
-          bb.packages.ghc928
         else
           bb.packages.ghc924Binary;
       inherit (buildPackages.python3Packages) sphinx;
@@ -326,11 +316,6 @@ in {
           bb.packages.ghc928
         else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
           bb.packages.ghc928
-        else if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isLinux then
-          # For unknown reasons, compiling with a bindist GHC causes the final
-          # GHC's rpaths to contain the boot compiler on aarch64-linux / GHC 9.6.*.
-          # Note: Unclear if this is due to host or build aarch64-linux.
-          bb.packages.ghc928
         else
           bb.packages.ghc924Binary;
       inherit (buildPackages.python3Packages) sphinx;
@@ -349,11 +334,6 @@ in {
           bb.packages.ghc928
         else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
           bb.packages.ghc928
-        else if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isLinux then
-          # For unknown reasons, compiling with a bindist GHC causes the final
-          # GHC's rpaths to contain the boot compiler on aarch64-linux / GHC 9.6.*.
-          # Note: Unclear if this is due to host or build aarch64-linux.
-          bb.packages.ghc928
         else
           bb.packages.ghc924Binary;
       inherit (buildPackages.python3Packages) sphinx;
