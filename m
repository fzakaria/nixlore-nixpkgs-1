From: "Red_M" <git@red-m.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_znc:_1.8.2_=E2=86=92_1.9.1?=
Date: Mon, 21 Apr 2025 08:49:23 +0000
Message-ID: <400492.patch.d732b40ff389@nixpkgs.nixlore.dev>
In-Reply-To: <400492@nixpkgs.nixlore.dev>
References: <400492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400492/commits/d732b40ff3891a6e56948e5fc554ac765afb6f01
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/default.nix  | 29 ++++--
 .../networking/znc/module_builds.patch        | 89 +++++++++++++++++++
 pkgs/applications/networking/znc/modules.nix  | 10 ++-
 3 files changed, 117 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/networking/znc/module_builds.patch

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 18a4b9f3ac84..5edc8c6c9fde 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch2,
+  cmake,
   openssl,
   pkg-config,
   withPerl ? false,
@@ -23,22 +24,33 @@
 
 stdenv.mkDerivation rec {
   pname = "znc";
-  version = "1.8.2";
+  version = "1.9.1";
 
   src = fetchurl {
     url = "https://znc.in/releases/archive/${pname}-${version}.tar.gz";
-    sha256 = "03fyi0j44zcanj1rsdx93hkdskwfvhbywjiwd17f9q1a7yp8l8zz";
+    sha256 = "sha256-6KfPgOGarVELTigur2G1a8MN+I6i4PZPrc3TA8SJTzw=";
   };
 
   patches = [
-    (fetchpatch2 {
-      name = "CVE-2024-39844.patch";
-      url = "https://github.com/znc/znc/commit/8cbf8d628174ddf23da680f3f117dc54da0eb06e.patch";
-      hash = "sha256-JeKirXReiCiNDUS9XodI0oHASg2mPDvQYtV6P4L0mHM=";
-    })
+    ./module_builds.patch
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  postPatch = ''
+    substituteInPlace znc.pc.cmake.in \
+      --replace-fail '$'{exec_prefix}/@CMAKE_INSTALL_BINDIR@ @CMAKE_INSTALL_FULL_BINDIR@ \
+      --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
+      --replace-fail '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+    substituteInPlace znc-buildmod-old.cmake.in \
+      --replace-fail '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
+      --replace-fail @prefix@ $out \
+      --replace-fail @openssl@ ${openssl} \
+      --replace-fail @icu@ ${icu}
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   buildInputs =
     [ openssl ]
@@ -63,6 +75,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
+    changelog = "https://github.com/znc/znc/blob/znc-${version}/ChangeLog.md";
     description = "Advanced IRC bouncer";
     homepage = "https://wiki.znc.in/ZNC";
     maintainers = with maintainers; [
diff --git a/pkgs/applications/networking/znc/module_builds.patch b/pkgs/applications/networking/znc/module_builds.patch
new file mode 100644
index 000000000000..47282a665415
--- /dev/null
+++ b/pkgs/applications/networking/znc/module_builds.patch
@@ -0,0 +1,89 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a38513d9..674f320a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -445,6 +445,9 @@ install(FILES
+ configure_file("znc-buildmod.cmake.in" "znc-buildmod" @ONLY)
+ install(PROGRAMS "${PROJECT_BINARY_DIR}/znc-buildmod"
+ 	DESTINATION "${CMAKE_INSTALL_BINDIR}")
++configure_file("znc-buildmod-old.cmake.in" "znc-buildmod-old" @ONLY)
++install(PROGRAMS "${PROJECT_BINARY_DIR}/znc-buildmod-old"
++	DESTINATION "${CMAKE_INSTALL_BINDIR}")
+ 
+ configure_file("znc.pc.cmake.in" "znc.pc" @ONLY)
+ install(FILES "${PROJECT_BINARY_DIR}/znc.pc"
+diff --git a/znc-buildmod-old.cmake.in b/znc-buildmod-old.cmake.in
+new file mode 100755
+index 00000000..da6ce7a7
+--- /dev/null
++++ b/znc-buildmod-old.cmake.in
+@@ -0,0 +1,69 @@
++#!/bin/sh
++
++ERROR="[ !! ]"
++WARNING="[ ** ]"
++OK="[ ok ]"
++
++# Check if we got everything we need
++
++check_binary()
++{
++	which $1 > /dev/null 2>&1
++	if test $? = 1 ; then
++		echo "${ERROR} Could not find $1. $2"
++		exit 1
++	fi
++}
++
++if test "x$CXX" = "x" ; then
++	CXX="@CMAKE_CXX_COMPILER@"
++fi
++if test "x$CXX" = "x" ; then
++	CXX=g++
++fi
++
++check_binary ${CXX} "What happened to your compiler?"
++
++if test -z "$1"; then
++	echo "${WARNING} USAGE: $0 <file.cpp> [file.cpp ... ]"
++	exit 1
++fi
++
++CXXFLAGS="  -O2 -Wall -W -Wno-unused-parameter -Woverloaded-virtual -Wshadow -I@openssl@/include -I@icu@/include -fvisibility=hidden -fPIC -include znc/zncconfig.h -I${prefix}/@CMAKE_INSTALL_INCLUDEDIR@ $CXXFLAGS"
++LIBS="-L@openssl@/lib -lssl -lcrypto -lz -L@icu@/lib -licuuc -licudata $LIBS"
++MODLINK="-shared $MODLINK"
++VERSION="@ZNC_VERSION@"
++
++# Ugly cygwin stuff :(
++if test -n "@LIBZNC@"; then
++	prefix="@prefix@"
++	exec_prefix="${prefix}"
++	LDFLAGS="-L${exec_prefix}/lib $LDFLAGS"
++	LIBS="-lznc $LIBS"
++fi
++
++while test -n "$1"
++do
++	FILE=$1
++	shift
++
++	MOD="${FILE%.cpp}"
++	MOD="${MOD%.cc}"
++	MOD="${MOD##*/}"
++
++	if test ! -f "${FILE}"; then
++		echo "${ERROR} Building \"${MOD}\" for ZNC $VERSION... File not found"
++		exit 1
++	else
++		printf "Building \"${MOD}.so\" for ZNC $VERSION... "
++		printf "${CXX} ${CXXFLAGS} ${INCLUDES} ${LDFLAGS} ${MODLINK} -o \"${MOD}.so\" \"${FILE}\" ${LIBS}"
++		if ${CXX} ${CXXFLAGS} ${INCLUDES} ${LDFLAGS} ${MODLINK} -o "${MOD}.so" "${FILE}" ${LIBS} ; then
++			echo "${OK}"
++		else
++			echo "${ERROR} Error while building \"${MOD}.so\""
++			exit 1
++		fi
++	fi
++done
++
++exit 0
diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index cde866ff60fe..1ab71641303a 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   znc,
+  python3,
+  cmake,
 }:
 
 let
@@ -11,7 +13,7 @@ let
       pname,
       src,
       module_name,
-      buildPhase ? "${znc}/bin/znc-buildmod ${module_name}.cpp",
+      buildPhase ? "${znc}/bin/znc-buildmod-old ${module_name}.cpp",
       installPhase ? "install -D ${module_name}.so $out/lib/znc/${module_name}.so",
       ...
     }:
@@ -21,7 +23,9 @@ let
         inherit buildPhase;
         inherit installPhase;
 
-        buildInputs = znc.buildInputs;
+        buildInputs = znc.buildInputs ++ [ python3 ];
+        nativeBuildInputs = znc.nativeBuildInputs;
+        dontUseCmakeConfigure = true;
 
         meta = a.meta // {
           platforms = lib.platforms.unix;
@@ -33,7 +37,7 @@ let
 in
 {
 
-  backlog = zncDerivation {
+  backlog = zncDerivation rec {
     pname = "znc-backlog";
     version = "unstable-2017-06-13";
     module_name = "backlog";
