From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] wine: refactor builder-wow.sh
Date: Mon, 25 Mar 2024 23:26:24 +0000
Message-ID: <299045.patch.3391966ddd38@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/3391966ddd384725294a2c0eff5ad6608ab06666
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical toolings from setup.sh specified by Nixpkgs Manual, e.g.
genericBuild and runPhase. Don't assume if a phase is a Bash function or
a Bash variable.

Lint with ShellCheck and add shellcheck checking to substituteAll
postInstall.
---
 .../emulators/wine/builder-wow.sh             | 53 +++++++++++--------
 pkgs/applications/emulators/wine/packages.nix |  5 +-
 2 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/emulators/wine/builder-wow.sh b/pkgs/applications/emulators/wine/builder-wow.sh
index 7608e5c57eb4..ab78a83c5381 100644
--- a/pkgs/applications/emulators/wine/builder-wow.sh
+++ b/pkgs/applications/emulators/wine/builder-wow.sh
@@ -1,21 +1,30 @@
 ## build described at https://wiki.winehq.org/Building_Wine#Shared_WoW64
+# shellcheck shell=bash disable=SC2034,SC2154
 
-source $stdenv/setup
-preFlags="${configureFlags}"
 
-unpackPhase
-cd $TMP/$sourceRoot
-patchPhase
+# Hint ShellCheck we do this
+# TODO: Remove once we explicitly specify in ShellCheck directives
+# the path to `setup.sh`. See below.
+set -eu -o pipefail
 
-configureScript=$TMP/$sourceRoot/configure
-mkdir -p $TMP/wine-wow $TMP/wine64
+# Use directive `shellcheck source=../../../stdenv/generic/setup.sh`
+# instead of disabling source following, once setup.sh passes ShellCheck
+# See #298831
+# shellcheck disable=SC1091
+source "$stdenv/setup"
+preFlags="${configureFlags[*]-}"
 
-cd $TMP/wine64
-sourceRoot=`pwd`
+phases="unpackPhase patchPhase" \
+  sourceRoot="$TMP/$sourceRoot" \
+  genericBuild
+
+configureScript="$TMP/$sourceRoot/configure"
+mkdir -p "$TMP/wine-wow" "$TMP/wine64"
+
+cd "$TMP/wine64"
+sourceRoot="$(pwd)"
 configureFlags="${preFlags} --enable-win64"
-configurePhase
-buildPhase
-# checkPhase
+phases="configurePhase buildPhase" genericBuild
 
 # Remove 64 bit gstreamer from PKG_CONFIG_PATH
 IFS=":" read -ra LIST_ARRAY <<< "$PKG_CONFIG_PATH"
@@ -37,15 +46,13 @@ for ELEMENT in "${LIST_ARRAY[@]}"; do
 done
 PKG_CONFIG_PATH=$(IFS=":"; echo "${NEW_LIST_ARRAY[*]}")
 
-cd $TMP/wine-wow
-sourceRoot=`pwd`
+cd "$TMP/wine-wow"
+sourceRoot="$(pwd)"
 configureFlags="${preFlags} --with-wine64=../wine64"
-configurePhase
-buildPhase
-# checkPhase
-
-eval "$preInstall"
-cd $TMP/wine-wow && make install -j$NIX_BUILD_CORES
-cd $TMP/wine64 && make install -j$NIX_BUILD_CORES
-eval "$postInstall"
-fixupPhase
+phases="configurePhase buildPhase" genericBuild
+
+runHook preInstall
+cd "$TMP/wine-wow" && make install "-j$NIX_BUILD_CORES"
+cd "$TMP/wine64" && make install "-j$NIX_BUILD_CORES"
+runHook postInstall
+runPhase fixupPhase
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index b40f92dae81c..3d7591595554 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -1,4 +1,4 @@
-{ stdenv_32bit, lib, pkgs, pkgsi686Linux, pkgsCross, callPackage, substituteAll, moltenvk,
+{ stdenv_32bit, lib, pkgs, buildPackages, pkgsi686Linux, pkgsCross, callPackage, substituteAll, moltenvk,
   wineRelease ? "stable",
   supportFlags
 }:
@@ -38,6 +38,9 @@ in with src; {
         src = ./builder-wow.sh;
         # pkgconfig has trouble picking the right architecture
         pkgconfig64remove = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [ pkgs.glib pkgs.gst_all_1.gstreamer ];
+        postInstall = ''
+          ${lib.getExe buildPackages.shellcheck-minimal} "$target"
+        '';
       };
     platforms = [ "x86_64-linux" ];
     mainProgram = "wine64";
