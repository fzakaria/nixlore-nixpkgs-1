From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] handbrake: reorder buildInputs and nativeBuildInputs
Date: Wed, 03 Jul 2024 21:29:18 +0000
Message-ID: <324418.patch.8738b8283487@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/8738b8283487808425069993afe4dc841e2509be
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 72ed40d090c6..75093c753612 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -124,12 +124,18 @@ let
       pkg-config
       python3
     ]
-    ++ optionals useGtk [ appstream desktop-file-utils intltool meson ninja wrapGAppsHook4 ];
+    ++ optionals useGtk [
+      appstream
+      desktop-file-utils
+      intltool
+      meson
+      ninja
+      wrapGAppsHook4
+    ];
 
     buildInputs = [
       a52dec
       dav1d
-      ffmpeg-hb
       fontconfig
       freetype
       fribidi
@@ -153,11 +159,16 @@ let
       speex
       svt-av1
       x264
-      x265-hb
       xz
       zimg
     ]
-    ++ optional (!stdenv.isDarwin) numactl
+    ++ [
+      ffmpeg-hb
+      x265-hb
+    ]
+    ++ optionals (!stdenv.isDarwin) [
+      numactl
+    ]
     ++ optionals useGtk [
       dbus-glib
       glib
@@ -173,7 +184,9 @@ let
       libnotify
       udev
     ]
-    ++ optional useFdk fdk_aac
+    ++ optionals useFdk [
+      fdk_aac
+    ]
     ++ optionals stdenv.isDarwin
       ([ darwin.libobjc ]
        ++ (with darwin.apple_sdk.frameworks; [
