From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plex-mpv-shim: pin to python311
Date: Tue, 09 Jul 2024 05:39:14 +0000
Message-ID: <325746.patch.a76e7ebc034b@nixpkgs.nixlore.dev>
In-Reply-To: <325746@nixpkgs.nixlore.dev>
References: <325746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325746/commits/a76e7ebc034b1e4b30a68ec19b218e946838a20e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-mpv-shim/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                   | 5 ++++-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 7d862fb216d7..0c2b4eff5950 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -1,7 +1,7 @@
-{ lib, buildPythonApplication, fetchFromGitHub, fetchpatch, python, mpv, requests, python-mpv-jsonipc, pystray, tkinter
-, wrapGAppsHook3, gobject-introspection, mpv-shim-default-shaders }:
+{ lib, python3Packages, fetchFromGitHub, fetchpatch, python,
+ wrapGAppsHook3, gobject-introspection, mpv-shim-default-shaders }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "plex-mpv-shim";
   version = "1.11.0";
 
@@ -25,7 +25,7 @@ buildPythonApplication rec {
     gobject-introspection
   ];
 
-  propagatedBuildInputs = [ mpv requests python-mpv-jsonipc pystray tkinter ];
+  propagatedBuildInputs = with python3Packages; [ mpv requests python-mpv-jsonipc pystray tkinter ];
 
   # needed for pystray to access appindicator using GI
   preFixup = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 457cae8e28b2..3898da92641f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33428,7 +33428,10 @@ with pkgs;
 
   plex-media-player = libsForQt5.callPackage ../applications/video/plex-media-player { };
 
-  plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
+  plex-mpv-shim = callPackage ../applications/video/plex-mpv-shim {
+    python3Packages = python311Packages;
+    python = python311;
+  };
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
 
