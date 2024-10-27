From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] work in fixes
Date: Sun, 27 Oct 2024 15:56:58 +0000
Message-ID: <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/cabeb5a8c8185664e7822fd6530d14becf2e9c42
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index 09426b7e215e..fb3c1e311116 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -1,31 +1,32 @@
 {
   bash,
-  fetchurl,
+  fetchFromGitea,
   ffmpeg,
   gettext,
-  glib,
-  gobject-introspection,
   lib,
   mpv-unwrapped,
-  python3,
-  stdenv,
+  python3Packages,
+  qt6,
+  python3
 }:
 
-stdenv.mkDerivation rec {
+python3Packages.buildPythonApplication rec {
   pname = "yuki-iptv";
   version = "0.0.15";
+  pyproject = false;
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "liya";
     repo = "yuki-iptv";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "";
+    rev = "refs/tags/${version}";
+    hash = "sha256-fejAKHvJVDz/UfzAlPbKHQfJTOLy+HY9LfsDgO8vyAU=";
   };
 
   buildInputs = [
     ffmpeg
     mpv-unwrapped
+    qt6.qtbase
   ];
 
   nativeBuildInputs = [
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     qt6.wrapQtAppsHook
   ];
 
-  pythonPath = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     chardet
     pygobject3
     pyqt6
@@ -50,6 +51,10 @@ stdenv.mkDerivation rec {
 
     substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
       --replace "ctypes.util.find_library('mpv')" "'${lib.getLib mpv-unwrapped}/lib/libmpv.so'"
+
+    substituteInPlace usr/bin/yuki-iptv \
+      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
+      --replace "python3" "${python3}/bin/python3"
   '';
 
   installPhase = ''
