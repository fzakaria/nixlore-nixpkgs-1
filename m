From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-mpv-shim: format
Date: Tue, 09 Jul 2024 05:39:15 +0000
Message-ID: <325746.patch.a8424c9258d0@nixpkgs.nixlore.dev>
In-Reply-To: <325746@nixpkgs.nixlore.dev>
References: <325746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325746/commits/a8424c9258d0c8a1da27d183d0064be08106589f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-mpv-shim/default.nix           | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 0c2b4eff5950..1346c95824d7 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -1,5 +1,13 @@
-{ lib, python3Packages, fetchFromGitHub, fetchpatch, python,
- wrapGAppsHook3, gobject-introspection, mpv-shim-default-shaders }:
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+  python,
+  wrapGAppsHook3,
+  gobject-introspection,
+  mpv-shim-default-shaders,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "plex-mpv-shim";
@@ -25,7 +33,13 @@ python3Packages.buildPythonApplication rec {
     gobject-introspection
   ];
 
-  propagatedBuildInputs = with python3Packages; [ mpv requests python-mpv-jsonipc pystray tkinter ];
+  propagatedBuildInputs = with python3Packages; [
+    mpv
+    requests
+    python-mpv-jsonipc
+    pystray
+    tkinter
+  ];
 
   # needed for pystray to access appindicator using GI
   preFixup = ''
