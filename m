From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] obs-studio-plugins.advanced-scene-switcher: pin httplib sources
Date: Mon, 23 Sep 2024 13:42:57 +0000
Message-ID: <343963.patch.8b5c3428d601@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/8b5c3428d601bcf796ff4c46a2b9d58be8c28767
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-scene-switcher/default.nix        | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index 68d48e71d1c7..9037ccd0ac67 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   asio,
   curl,
+  libremidi,
   nlohmann_json,
   obs-studio,
   opencv,
@@ -16,12 +17,17 @@
   stdenv,
   tesseract,
   websocketpp,
-  xorg,
-
-  httplib,
-  libremidi,
+  libXScrnSaver,
 }:
 
+let
+  httplib-src = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    rev = "v0.17.3";
+    hash = "sha256-yvaPIbRqJGkiob3Nrv3H1ieFAC5b+h1tTncJWTy4dmk=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "advanced-scene-switcher";
   version = "1.27.2";
@@ -50,13 +56,13 @@ stdenv.mkDerivation rec {
     qtbase
     tesseract
     websocketpp
-    xorg.libXScrnSaver
+    libXScrnSaver
   ];
 
   dontWrapQtApps = true;
 
   postUnpack = ''
-    cp -r ${httplib.src}/* $sourceRoot/deps/cpp-httplib
+    cp -r ${httplib-src}/* $sourceRoot/deps/cpp-httplib
     cp -r ${libremidi.src}/* $sourceRoot/deps/libremidi
     chmod -R +w $sourceRoot/deps/cpp-httplib
     chmod -R +w $sourceRoot/deps/libremidi
