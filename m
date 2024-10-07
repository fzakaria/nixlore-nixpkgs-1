From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: fix build on Darwin
Date: Mon, 07 Oct 2024 04:05:02 +0000
Message-ID: <347008.patch.80fdf7d31f47@nixpkgs.nixlore.dev>
In-Reply-To: <347008@nixpkgs.nixlore.dev>
References: <347008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347008/commits/80fdf7d31f47bfdd212c4531272e42e9f0378dbc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the 11.0 SDK with a 10.13 deployment target.
---
 pkgs/applications/office/espanso/default.nix | 33 +++-----------------
 pkgs/top-level/all-packages.nix              |  4 +--
 2 files changed, 5 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index 5679c44ca2dc..4e4e27f749fc 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -18,17 +18,8 @@
 , wxGTK32
 , makeWrapper
 , stdenv
-, AppKit
-, Cocoa
-, Foundation
-, IOKit
-, Kernel
-, AVFoundation
-, Carbon
-, QTKit
-, AVKit
-, WebKit
-, System
+, apple-sdk_11
+, darwinMinVersionHook
 , waylandSupport ? false
 , x11Support ? stdenv.hostPlatform.isLinux
 , testers
@@ -83,17 +74,8 @@ rustPlatform.buildRustPackage rec {
     libnotify
     libxkbcommon
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
-    Cocoa
-    Foundation
-    IOKit
-    Kernel
-    AVFoundation
-    Carbon
-    QTKit
-    AVKit
-    WebKit
-    System
+    apple-sdk_11
+    (darwinMinVersionHook "10.13")
   ] ++ lib.optionals waylandSupport [
     wl-clipboard
   ] ++ lib.optionals x11Support [
@@ -148,13 +130,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
     platforms = platforms.unix;
-    # With apple_sdk_10_12,
-    # kCFURLVolumeAvailableCapacityForImportantUsageKey
-    # is undefined.
-    # With apple_sdk_11_0, there is an issue with
-    # kColorSyncGenericGrayProfile.
-    broken = stdenv.hostPlatform.system == "x86_64-darwin";
-
 
     longDescription = ''
       Espanso detects when you type a keyword and replaces it while you're typing.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6744b93ea24..60199ae6a8ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4855,9 +4855,7 @@ with pkgs;
 
   eschalot = callPackage ../tools/security/eschalot { };
 
-  espanso = callPackage ../applications/office/espanso {
-    inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa Foundation IOKit Kernel AVFoundation Carbon QTKit AVKit WebKit System;
-  };
+  espanso = callPackage ../applications/office/espanso { };
   espanso-wayland = espanso.override {
     x11Support = false;
     waylandSupport = true;
