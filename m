From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qbittorrent: nixfmt
Date: Fri, 22 Nov 2024 10:43:38 +0000
Message-ID: <358115.patch.b10a84893ecd@nixpkgs.nixlore.dev>
In-Reply-To: <358115@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115/commits/b10a84893ecdfa2f07f72cffcd86d6206dc33a11
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/qbittorrent/default.nix    | 96 +++++++++----------
 1 file changed, 46 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 414c67a01461..052b5ec0a64a 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,34 +1,34 @@
-{ lib
-, stdenv
-, fetchFromGitHub
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
 
-, boost
-, cmake
-, Cocoa
-, libtorrent-rasterbar
-, ninja
-, qtbase
-, qtsvg
-, qttools
-, wrapGAppsHook3
-, wrapQtAppsHook
+  boost,
+  cmake,
+  Cocoa,
+  libtorrent-rasterbar,
+  ninja,
+  qtbase,
+  qtsvg,
+  qttools,
+  wrapGAppsHook3,
+  wrapQtAppsHook,
 
-, guiSupport ? true
-, dbus
-, qtwayland
+  guiSupport ? true,
+  dbus,
+  qtwayland,
 
-, trackerSearch ? true
-, python3
+  trackerSearch ? true,
+  python3,
 
-, webuiSupport ? true
+  webuiSupport ? true,
 }:
 
 let
   qtVersion = lib.versions.major qtbase.version;
 in
 stdenv.mkDerivation rec {
-  pname = "qbittorrent"
-    + lib.optionalString (!guiSupport) "-nox";
+  pname = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
   version = "5.0.2";
 
   src = fetchFromGitHub {
@@ -45,33 +45,28 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
-  buildInputs = [
-    boost
-    libtorrent-rasterbar
-    qtbase
-    qtsvg
-    qttools
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Cocoa
-  ] ++ lib.optionals guiSupport [
-    dbus
-  ] ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [
-    qtwayland
-  ] ++ lib.optionals trackerSearch [
-    python3
-  ];
+  buildInputs =
+    [
+      boost
+      libtorrent-rasterbar
+      qtbase
+      qtsvg
+      qttools
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ]
+    ++ lib.optionals guiSupport [ dbus ]
+    ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qtwayland ]
+    ++ lib.optionals trackerSearch [ python3 ];
 
-  cmakeFlags = lib.optionals (!guiSupport) [
-    "-DGUI=OFF"
-    "-DSYSTEMD=ON"
-    "-DSYSTEMD_SERVICES_INSTALL_DIR=${placeholder "out"}/lib/systemd/system"
-  ] ++ lib.optionals (!webuiSupport) [
-    "-DWEBUI=OFF"
-  ];
+  cmakeFlags =
+    lib.optionals (!guiSupport) [
+      "-DGUI=OFF"
+      "-DSYSTEMD=ON"
+      "-DSYSTEMD_SERVICES_INSTALL_DIR=${placeholder "out"}/lib/systemd/system"
+    ]
+    ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
 
-  qtWrapperArgs = lib.optionals trackerSearch [
-    "--prefix PATH : ${lib.makeBinPath [ python3 ]}"
-  ];
+  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
 
   dontWrapGApps = true;
 
@@ -92,9 +87,10 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/qbittorrent/qBittorrent/blob/release-${version}/Changelog";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ Anton-Latukha kashw2 ];
-    mainProgram =
-      "qbittorrent"
-      + lib.optionalString (!guiSupport) "-nox";
+    maintainers = with maintainers; [
+      Anton-Latukha
+      kashw2
+    ];
+    mainProgram = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
   };
 }
