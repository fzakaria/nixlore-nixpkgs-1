From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] zoom-us: add Qt5 libraries required by vendored files
Date: Tue, 08 Apr 2025 08:27:21 +0000
Message-ID: <397036.patch.ee0a80d8c390@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036/commits/ee0a80d8c3906bbd868733b798f8df17a31b001c
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking library dependencies with `autoPatchelfHook` uncovered
some missing libraries that are required by vendored files.
While zoom seems to work alright without those,
adding them to the LD_LIBRARY_PATH seems to be The Right Thing
and might avoid subtle bugs now or in the future.
---
 pkgs/by-name/zo/zoom-us/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index e6aedacd4ebd..ba68f895652a 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -26,6 +26,7 @@
   nspr,
   nss,
   pango,
+  qt5,
   wayland,
   xorg,
   libxkbcommon,
@@ -94,6 +95,12 @@ let
       nspr
       nss
       pango
+      qt5.qt3d
+      qt5.qtgamepad
+      qt5.qtlottie
+      qt5.qtmultimedia
+      qt5.qtremoteobjects
+      qt5.qtxmlpatterns
       stdenv.cc.cc
       wayland
       xorg.libX11
