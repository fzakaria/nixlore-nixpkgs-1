From: =?utf-8?q?Paw_M=C3=B8ller?= <pawsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: 2.9.6 -> 2.9.8; install desktop file (#357930)
Date: Thu, 05 Dec 2024 08:39:42 +0000
Message-ID: <362003.patch.a448c4b18fc6@nixpkgs.nixlore.dev>
In-Reply-To: <362003@nixpkgs.nixlore.dev>
References: <362003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362003/commits/a448c4b18fc66855d1c92d8624e9c715536abd05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* urh: 2.9.6 -> 2.9.8

* urh: dont double wrap binary with GApps

Fix for previous pull-request #357400. See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped

* urh: install desktop-file

---------

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit 47b5e2e54c47453fbd223eee2ad49fa4880ff1e8)
---
 pkgs/by-name/ur/urh/package.nix | 35 ++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index bdb6a2efce6d..8643ca9e7607 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -1,22 +1,25 @@
 { stdenv, lib, fetchFromGitHub, python3Packages
 , hackrf, rtl-sdr, airspy, limesuite, libiio
 , libbladeRF
+, imagemagick
+, makeDesktopItem
+, copyDesktopItems
 , qt5
 , wrapGAppsHook3
 , USRPSupport ? false, uhd }:
 
 python3Packages.buildPythonApplication rec {
   pname = "urh";
-  version = "2.9.6";
+  version = "2.9.8";
 
   src = fetchFromGitHub {
     owner = "jopohl";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-4Fe2+BUdnVdNQHqZeftXLabn/vTzgyynOtqy0rAb0Rk=";
+    hash = "sha256-r3d80dzGwgf5Tuwt1IWGcmNbblwBNKTKKm+GGx1r2HE=";
   };
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook wrapGAppsHook3 ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook wrapGAppsHook3 copyDesktopItems ];
   buildInputs = [ hackrf rtl-sdr airspy limesuite libiio libbladeRF ]
     ++ lib.optional USRPSupport uhd
     ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
@@ -25,12 +28,34 @@ python3Packages.buildPythonApplication rec {
     pyqt5 numpy psutil cython pyzmq pyaudio setuptools
   ];
 
-  postFixup = ''
-    wrapQtApp $out/bin/urh
+  # dont double wrap
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=(
+      ''${gappsWrapperArgs[@]}
+      ''${qtWrapperArgs[@]}
+    )
   '';
 
   doCheck = false;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "urh";
+      exec = "urh";
+      icon = "urh";
+      desktopName = "Universal Radio Hacker";
+      categories = [ "Network" "HamRadio" ];
+      comment = meta.description;
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 data/icons/appicon.png $out/share/pixmaps/urh.png
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/jopohl/urh";
     description = "Universal Radio Hacker: investigate wireless protocols like a boss";
