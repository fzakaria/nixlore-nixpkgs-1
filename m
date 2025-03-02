From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flightgear: 2020.3.19 -> 2024.1.1
Date: Sun, 02 Mar 2025 08:44:38 +0000
Message-ID: <386331.patch.79049ef75917@nixpkgs.nixlore.dev>
In-Reply-To: <386331@nixpkgs.nixlore.dev>
References: <386331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386331/commits/79049ef759178bb8dc7d16422c0be9427f11dbfc
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://www.flightgear.org/download/releases/2024-1/
---
 pkgs/games/flightgear/default.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
index ec9b9358b155..4bd4cbfab7ff 100644
--- a/pkgs/games/flightgear/default.nix
+++ b/pkgs/games/flightgear/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   wrapQtAppsHook,
   libglut,
   freealut,
@@ -28,30 +28,31 @@
   udev,
   fltk13,
   apr,
-  makeDesktopItem,
   qtbase,
+  qtquickcontrols2,
   qtdeclarative,
   glew,
   curl,
 }:
 
 let
-  version = "2020.3.19";
-  shortVersion = builtins.substring 0 6 version;
+  version = "2024.1.1";
   data = stdenv.mkDerivation rec {
     pname = "flightgear-data";
     inherit version;
 
-    src = fetchurl {
-      url = "mirror://sourceforge/flightgear/release-${shortVersion}/FlightGear-${version}-data.txz";
-      sha256 = "sha256-863EnNBU+rYTdxHwMV6HbBu99lO6H3mKGuyumm6YR5U=";
+    src = fetchFromGitLab {
+      owner = "flightgear";
+      repo = "fgdata";
+      tag = "v${version}";
+      hash = "sha256-PdqsIZw9mSrvnqqB/fVFjWPW9njhXLWR/2LQCMoBLQI=";
     };
 
     dontUnpack = true;
 
     installPhase = ''
       mkdir -p "$out/share/FlightGear"
-      tar xf "${src}" -C "$out/share/FlightGear/" --strip-components=1
+      cp ${src}/* -a "$out/share/FlightGear/"
     '';
   };
 in
@@ -60,9 +61,11 @@ stdenv.mkDerivation rec {
   # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
   inherit version data;
 
-  src = fetchurl {
-    url = "mirror://sourceforge/flightgear/release-${shortVersion}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-Fn0I3pzA9yIYs3myPNflbH9u4Y19VZUS2lGjvWfzjm4=";
+  src = fetchFromGitLab {
+    owner = "flightgear";
+    repo = "flightgear";
+    tag = "v${version}";
+    hash = "sha256-h4N18VAbJGQSBKA+eEQxej5e5MEwAcZpvH+dpTypM+k=";
   };
 
   nativeBuildInputs = [
@@ -95,6 +98,7 @@ stdenv.mkDerivation rec {
     fltk13
     apr
     qtbase
+    qtquickcontrols2
     glew
     qtdeclarative
     curl
