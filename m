From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunapnr: init at 0.1.6
Date: Thu, 04 Jul 2024 21:35:18 +0000
Message-ID: <323156.c2209582026@nixpkgs.nixlore.dev>
In-Reply-To: <323156@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156#issuecomment-2209582026
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable release for lunapnr didn't work for me and I couldn't figure out why it didn't want to build the tools. However, switching to the unstable branch was quite successful, although I had to patch more things.

Now, not only does it compile correctly, but the app successfully opens as well 🥳:

![Screenshot from 2024-07-04 22-03-09](https://github.com/NixOS/nixpkgs/assets/83901271/3a699f84-3169-4091-bef1-c815e28ca3fa)

Here is a patch which you can just apply on top of the branch:

 0001-lunarpnr-0.1.6-0-unstable-2024-03-25.patch
```diff
From 2bd33a18c1718db9d797feb866e0a1c598d1050b Mon Sep 17 00:00:00 2001
From: eljamm <fedi.jamoussi@protonmail.ch>
Date: Thu, 4 Jul 2024 21:01:00 +0100
Subject: [PATCH] lunarpnr: 0.1.6 -> 0-unstable-2024-03-25

---
 pkgs/by-name/lu/lunapnr/package.nix | 96 ++++++++++++++++++++---------
 1 file changed, 68 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/lu/lunapnr/package.nix b/pkgs/by-name/lu/lunapnr/package.nix
index 00fa186ee7e2..bb4460104a63 100644
--- a/pkgs/by-name/lu/lunapnr/package.nix
+++ b/pkgs/by-name/lu/lunapnr/package.nix
@@ -1,45 +1,48 @@
-{ lib
-, fetchFromGitHub
-, fetchFromBitbucket
-, gcc11Stdenv
+{
+  lib,
+  fetchFromGitHub,
+  fetchFromBitbucket,
+  gcc13Stdenv,
 
   # dependencies
-, boost
-, cmake
-, eigen
-, ninja
-, opensta
-, python3
-, qt5
+  boost,
+  cmake,
+  eigen,
+  ninja,
+  opensta,
+  python3,
+  qt6,
+  readline,
+  cxxopts,
+  tomlplusplus,
 }:
 
 let
-  version = "0.1.6";
-
+  strutilspp = fetchFromBitbucket {
+    owner = "trcwm";
+    repo = "strutilspp";
+    rev = "e1b43c2fdeea765a613ae4d509a2016e5b3c2d19";
+    hash = "sha256-gd1r/6FlfUt7lgp+ZGphbeUG78wNJiJ7WbRKSJigrfI=";
+  };
   tinysvgpp = fetchFromBitbucket {
     owner = "trcwm";
     repo = "tinysvgpp";
-    rev = "2589ed";
-    hash = "sha256-VmD1NJUPUET1LMHn6IPTLaSJ0HEk/Q158xT0+3R9LFc=";
+    rev = "851ab2e2704871cc2a91afb99110a81d241233f0";
+    hash = "sha256-KEeW62VPn+sKJ3SOv7idfAQ+EkeXfdZJzGpUfgq2zFQ=";
   };
 in
-gcc11Stdenv.mkDerivation {
+gcc13Stdenv.mkDerivation {
   pname = "lunapnr";
-  inherit version;
+  version = "0-unstable-2024-03-25";
 
   src = fetchFromGitHub {
     owner = "asicsforthemasses";
     repo = "LunaPnR";
-    rev = "v${version}";
-    hash = "sha256-Xyt+isrMmy3MaN3cv1gsx3tOM30KLnbcaWJYgKhwjRU=";
+    rev = "c3ea6cb40bb10d4f72ca5627326210b141e3db95";
+    hash = "sha256-oEYJ/+vHDY2isTcTNBMcFT2ASjmgGpmdlmJ6NrUJi+Q=";
   };
 
   patchPhase = ''
-    cp -r ${tinysvgpp}/* contrib/tinysvgpp
-    substituteInPlace contrib/CMakeLists.txt \
-      --replace-fail 'find_package(Git REQUIRED)' ''' \
-      --replace-fail 'if(NOT EXISTS tinysvgpp/CMakeLists.txt)' 'if(FALSE)'
-
     substituteInPlace CMakeLists.txt \
       --replace-fail 'enable_testing()' ''' \
       --replace-fail 'add_subdirectory(test)' ''' \
@@ -47,14 +50,51 @@ gcc11Stdenv.mkDerivation {
 
     substituteInPlace gui/src/mainwindow.cpp \
       --replace-fail 'settings.value("opensta_location", "/usr/local/bin/sta").toString()' 'QString("${opensta}/bin/sta")'
+
+    # Remove CPM calls to download dependencies
+    substituteInPlace tools/CMakeLists.txt \
+      --replace-fail 'set(CPM_DOWNLOAD_VERSION 0.38.2)' ''' \
+      --replace-fail 'CPMAddPackage("bb:trcwm/strutilspp#main")' ''' \
+      --replace-fail 'CPMAddPackage("gh:jarro2783/cxxopts#v3.1.1")' ''' \
+      --replace-fail 'CPMAddPackage("gh:marzer/tomlplusplus#v3.3.0")' '''
+
+    substituteInPlace core/CMakeLists.txt \
+      --replace-fail 'set(CPM_DOWNLOAD_VERSION 0.38.2)' ''' \
+      --replace-fail 'CPMAddPackage("bb:trcwm/tinysvgpp#main")' ''' \
+      --replace-fail 'CPMAddPackage("bb:trcwm/strutilspp#main")' ''' \
+      --replace-fail 'CPMAddPackage("gh:marzer/tomlplusplus#v3.3.0")' '''
+
+    substituteInPlace gui/CMakeLists.txt \
+      --replace-fail 'CPMAddPackage("gh:marzer/tomlplusplus#v3.3.0")' '''
+
+    # Add CPM dependencies
+    cp -R --no-preserve=mode,ownership ${cxxopts.src} cxxopts
+    cp -R --no-preserve=mode,ownership ${tomlplusplus.src} tomlplusplus
+    cp -R --no-preserve=mode,ownership ${strutilspp} strutilspp
+    cp -R --no-preserve=mode,ownership ${tinysvgpp} tinysvgpp
+
+    cat >> CMakeLists.txt << EOF
+    add_subdirectory(strutilspp)
+    add_subdirectory(cxxopts)
+    add_subdirectory(tomlplusplus)
+    add_subdirectory(tinysvgpp)
+    EOF
   '';
 
-  buildInputs = [ qt5.qtbase qt5.qttools eigen boost ];
+  buildInputs = [
+    qt6.qtbase
+    boost
+    eigen
+  ];
   propagatedBuildInputs = [ python3 ];
-  nativeBuildInputs = [ qt5.wrapQtAppsHook cmake ninja ];
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    cmake
+    ninja
+    readline
+  ];
 
-  # broken as tools/doctool is used before it is being built
-  enableParallelBuilding = false;
+  cmakeFlags = [ "-DReadline_ROOT_DIR=${lib.getDev readline}" ];
 
   meta = {
     description = "A robust place and route tool intended for IC processes with features sizes greater than 100nm";
-- 
2.45.1
```
If this works as intended, perhaps we can ask upstream too add a release tag for it?
