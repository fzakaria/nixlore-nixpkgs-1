From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qidi-slicer-bin: 1.2.0 -> 1.2.3
Date: Mon, 14 Apr 2025 16:06:48 +0000
Message-ID: <398605.patch.a7c94e4fdf25@nixpkgs.nixlore.dev>
In-Reply-To: <398605@nixpkgs.nixlore.dev>
References: <398605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398605/commits/a7c94e4fdf2570ccaaa65e46829ca31fc55c3f86
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-slicer-bin/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
index 416f4e4b22e5..a27fd1940f90 100644
--- a/pkgs/by-name/qi/qidi-slicer-bin/package.nix
+++ b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
@@ -3,15 +3,16 @@
   fetchurl,
   webkitgtk_4_1,
   libsoup_3,
+  libpng,
   lib,
 }:
 let
   pname = "qidi-slicer";
-  version = "1.2.1";
+  version = "1.2.3";
 
   src = fetchurl {
-    url = "https://github.com/QIDITECH/QIDISlicer/releases/download/V${version}/QIDISlicer_${version}_Linux_ubuntu_24.04.AppImage";
-    hash = "sha256-sKdNAhnL2jk4UaSxFwKEFKGiC3kvpkyXRzbMXVAg7Kk=";
+    url = "https://github.com/QIDITECH/QIDISlicer/releases/download/V${version}/QIDISlicer_${version}_Linux_Ubuntu24.AppImage";
+    hash = "sha256-76bdVQu+xCf6uCwkHcpLNNna5MgHm4vbuwMFoQ26N0Y=";
   };
 
   appimageContents = appimageTools.extract {
@@ -23,6 +24,7 @@ appimageTools.wrapType2 {
   extraPkgs = pkgs: [
     webkitgtk_4_1
     libsoup_3
+    libpng
   ];
 
   extraInstallCommands = ''
