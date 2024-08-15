From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] ayatana-indicator-datetime: nixfmt, modernise
Date: Thu, 15 Aug 2024 20:39:53 +0000
Message-ID: <334952.patch.06d1ee2b4453@nixpkgs.nixlore.dev>
In-Reply-To: <334952@nixpkgs.nixlore.dev>
References: <334952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334952/commits/06d1ee2b4453557a5048931ae142f4c964ab39fb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ay/ayatana-indicator-datetime/package.nix | 132 +++++++++---------
 1 file changed, 67 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index d55574c0629e..b04a0611367e 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -1,29 +1,30 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, gitUpdater
-, nixosTests
-, ayatana-indicator-messages
-, cmake
-, dbus
-, dbus-test-runner
-, evolution-data-server
-, glib
-, gst_all_1
-, gtest
-, intltool
-, libaccounts-glib
-, libayatana-common
-, libical
-, libnotify
-, libuuid
-, lomiri
-, pkg-config
-, properties-cpp
-, python3
-, systemd
-, tzdata
-, wrapGAppsHook3
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  nixosTests,
+  ayatana-indicator-messages,
+  cmake,
+  dbus,
+  dbus-test-runner,
+  evolution-data-server,
+  glib,
+  gst_all_1,
+  gtest,
+  intltool,
+  libaccounts-glib,
+  libayatana-common,
+  libical,
+  libnotify,
+  libuuid,
+  lomiri,
+  pkg-config,
+  properties-cpp,
+  python3,
+  systemd,
+  tzdata,
+  wrapGAppsHook3,
 }:
 
 let
@@ -36,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "AyatanaIndicators";
     repo = "ayatana-indicator-datetime";
-    rev = finalAttrs.version;
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-lY49v2uZ7BawQoN/hmN6pbetHlSGjMHbS6S8Wl1bDmQ=";
   };
 
@@ -61,34 +62,35 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    ayatana-indicator-messages
-    evolution-data-server
-    glib
-    libaccounts-glib
-    libayatana-common
-    libical
-    libnotify
-    libuuid
-    properties-cpp
-    systemd
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-  ]) ++ (with lomiri; [
-    cmake-extras
-    lomiri-schemas
-    lomiri-sounds
-    lomiri-url-dispatcher
-  ]);
+  buildInputs =
+    [
+      ayatana-indicator-messages
+      evolution-data-server
+      glib
+      libaccounts-glib
+      libayatana-common
+      libical
+      libnotify
+      libuuid
+      properties-cpp
+      systemd
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+    ])
+    ++ (with lomiri; [
+      cmake-extras
+      lomiri-schemas
+      lomiri-sounds
+      lomiri-url-dispatcher
+    ]);
 
   nativeCheckInputs = [
     dbus
     dbus-test-runner
-    (python3.withPackages (ps: with ps; [
-      python-dbusmock
-    ]))
+    (python3.withPackages (ps: with ps; [ python-dbusmock ]))
     tzdata
   ];
 
@@ -109,13 +111,15 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelChecking = false;
 
   preCheck = ''
-    export XDG_DATA_DIRS=${lib.strings.concatStringsSep ":" [
-      # org.ayatana.common schema
-      (glib.passthru.getSchemaDataDirPath libayatana-common)
-
-      # loading EDS engines to handle ICS-loading
-      edsDataDir
-    ]}
+    export XDG_DATA_DIRS=${
+      lib.strings.concatStringsSep ":" [
+        # org.ayatana.common schema
+        (glib.passthru.getSchemaDataDirPath libayatana-common)
+
+        # loading EDS engines to handle ICS-loading
+        edsDataDir
+      ]
+    }
   '';
 
   # schema is already added automatically by wrapper, EDS needs to be added explicitly
@@ -126,16 +130,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    ayatana-indicators = [
-      "ayatana-indicator-datetime"
-    ];
+    ayatana-indicators = [ "ayatana-indicator-datetime" ];
     tests = {
       inherit (nixosTests) ayatana-indicators;
     };
     updateScript = gitUpdater { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Ayatana Indicator providing clock and calendar";
     longDescription = ''
       This Ayatana Indicator provides a combined calendar, clock, alarm and
@@ -143,8 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/AyatanaIndicators/ayatana-indicator-datetime";
     changelog = "https://github.com/AyatanaIndicators/ayatana-indicator-datetime/blob/${finalAttrs.version}/ChangeLog";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.linux;
   };
 })
