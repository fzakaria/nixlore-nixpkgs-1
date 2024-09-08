From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] bsd: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:27:58 +0000
Message-ID: <340592.patch.c0e250354a8e@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/c0e250354a8e25c8755fa6b0a1cb09a7325505eb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested netbsd.compat with and without structuredAttrs.
---
 pkgs/os-specific/bsd/setup-hook.sh | 41 +++++++++++++++---------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index bc8d372ca8b8..f711e423683b 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -35,25 +35,25 @@ addMakeFlags() {
   export MKUNPRIVED=yes
   export EXTERNAL_TOOLCHAIN=yes
 
-  makeFlags="MACHINE=$MACHINE $makeFlags"
-  makeFlags="MACHINE_ARCH=$MACHINE_ARCH $makeFlags"
-  makeFlags="AR=$AR $makeFlags"
-  makeFlags="CC=$CC $makeFlags"
-  makeFlags="CPP=$CPP $makeFlags"
-  makeFlags="CXX=$CXX $makeFlags"
-  makeFlags="LD=$LD $makeFlags"
-  makeFlags="STRIP=$STRIP $makeFlags"
-
-  makeFlags="BINDIR=${!outputBin}/bin $makeFlags"
-  makeFlags="LIBDIR=${!outputLib}/lib $makeFlags"
-  makeFlags="SHLIBDIR=${!outputLib}/lib $makeFlags"
-  makeFlags="SHAREDIR=${!outputLib}/share $makeFlags"
-  makeFlags="INFODIR=${!outputInfo}/share/info $makeFlags"
-  makeFlags="DOCDIR=${!outputDoc}/share/doc $makeFlags"
-  makeFlags="LOCALEDIR=${!outputLib}/share/locale $makeFlags"
+  prependToVar makeFlags "MACHINE=$MACHINE"
+  prependToVar makeFlags "MACHINE_ARCH=$MACHINE_ARCH"
+  prependToVar makeFlags "AR=$AR"
+  prependToVar makeFlags "CC=$CC"
+  prependToVar makeFlags "CPP=$CPP"
+  prependToVar makeFlags "CXX=$CXX"
+  prependToVar makeFlags "LD=$LD"
+  prependToVar makeFlags "STRIP=$STRIP"
+
+  prependToVar makeFlags "BINDIR=${!outputBin}/bin"
+  prependToVar makeFlags "LIBDIR=${!outputLib}/lib"
+  prependToVar makeFlags "SHLIBDIR=${!outputLib}/lib"
+  prependToVar makeFlags "SHAREDIR=${!outputLib}/share"
+  prependToVar makeFlags "INFODIR=${!outputInfo}/share/info"
+  prependToVar makeFlags "DOCDIR=${!outputDoc}/share/doc"
+  prependToVar makeFlags "LOCALEDIR=${!outputLib}/share/locale"
 
   # Parallel building. Needs the space.
-  makeFlags="-j $NIX_BUILD_CORES $makeFlags"
+  prependToVar makeFlags "-j $NIX_BUILD_CORES"
 }
 
 setBSDSourceDir() {
@@ -74,10 +74,9 @@ includesPhase() {
   if [ -z "${skipIncludesPhase:-}" ]; then
     runHook preIncludes
 
-    local flagsArray=(
-         $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
-         includes
-    )
+    local flagsArray=()
+    concatTo flagsArray makeFlags makeFlagsArray
+    flagsArray+=(includes)
 
     echoCmd 'includes flags' "${flagsArray[@]}"
     make ${makefile:+-f $makefile} "${flagsArray[@]}"
