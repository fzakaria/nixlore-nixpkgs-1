From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nekoray: switch to Qt6
Date: Thu, 26 Dec 2024 17:42:02 +0000
Message-ID: <368385.patch.6e8342f01e99@nixpkgs.nixlore.dev>
In-Reply-To: <368385@nixpkgs.nixlore.dev>
References: <368385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368385/commits/6e8342f01e9921e3fc0bd1cc02ab1761a2b43fd8
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekoray/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 3111d9e6ae2b..0ee2aead6968 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libsForQt5,
+  qt6,
 
   cmake,
   ninja,
@@ -82,20 +82,22 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     copyDesktopItems
-    libsForQt5.wrapQtAppsHook
     ninja
+    qt6.qtsvg
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
-    libsForQt5.qtwayland
-    libsForQt5.qtx11extras
     protobuf
+    qt6.qtbase
+    qt6.qtsvg
     yaml-cpp
     zxing-cpp
   ];
 
+  cmakeFlags = [ "-DQT_VERSION_MAJOR=6" ];
+
   installPhase = ''
     runHook preInstall
 
