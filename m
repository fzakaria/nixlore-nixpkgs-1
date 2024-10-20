From: "Laurent Meunier" <laurent@deltalima.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] opentrack: use fetchpatch
Date: Sun, 20 Oct 2024 08:32:16 +0000
Message-ID: <349971.patch.988622f746ca@nixpkgs.nixlore.dev>
In-Reply-To: <349971@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971/commits/988622f746caa15d48da6c6ed80b5e0f9029da00
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentrack/0001-fix-wine-no-wrapper.patch  | 24 -------------------
 pkgs/applications/misc/opentrack/default.nix  |  6 ++++-
 2 files changed, 5 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch

diff --git a/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch b/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch
deleted file mode 100644
index 2f4dcdf7ec68..000000000000
--- a/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From d501d7e0b237ed0c305525788b423d842ffa356d Mon Sep 17 00:00:00 2001
-From: Francesco Zanini <francesco@zanini.me>
-Date: Mon, 13 Nov 2023 08:59:42 +0100
-Subject: [PATCH] Fix build for wine without wrapper
-
-`connected_game` is only declared in a specific configuration.
----
- proto-wine/ftnoir_protocol_wine.cpp | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/proto-wine/ftnoir_protocol_wine.cpp b/proto-wine/ftnoir_protocol_wine.cpp
-index 75526c54a..c44cfc43b 100644
---- a/proto-wine/ftnoir_protocol_wine.cpp
-+++ b/proto-wine/ftnoir_protocol_wine.cpp
-@@ -137,7 +137,9 @@ module_status wine::initialize()
-         qDebug() << "proto/wine: shm success";
- 
-         // display "waiting for game message" (overwritten once a game is detected)
-+#ifndef OTR_WINE_NO_WRAPPER
-         connected_game = "waiting for game...";
-+#endif
-     }
-     else {
-         qDebug() << "proto/wine: shm no success";
diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 5547b8601aa0..9546e89ce4d7 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -17,6 +17,7 @@
   libevdev,
   makeDesktopItem,
   fetchurl,
+  fetchpatch,
 }: let
   version = "2023.3.0";
 
@@ -41,7 +42,10 @@ in
 
     patches = [
       # https://github.com/opentrack/opentrack/pull/1754
-      ./0001-fix-wine-no-wrapper.patch
+      (fetchpatch {
+        url = "https://github.com/opentrack/opentrack/commit/d501d7e0b237ed0c305525788b423d842ffa356d.patch";
+        hash = "sha256-XMGHV78vt/Xn3hS+4V//pqtsdBQCfJPjIXxfwtdXX+Q=";
+      })
     ];
 
     nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems];
