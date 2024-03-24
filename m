From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plattenalbum: cosmetic changes and set pyproject=false
Date: Sun, 24 Mar 2024 15:30:10 +0000
Message-ID: <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
In-Reply-To: <298658@nixpkgs.nixlore.dev>
References: <298658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298658/commits/dd535df3aab63508af3241e3e0e687ae6b9c2732
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/pl/plattenalbum/package.nix | 42 +++++++++++++++++++-----
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pl/plattenalbum/package.nix b/pkgs/by-name/pl/plattenalbum/package.nix
index 9350953251a9..aa91ccee7be4 100644
--- a/pkgs/by-name/pl/plattenalbum/package.nix
+++ b/pkgs/by-name/pl/plattenalbum/package.nix
@@ -1,9 +1,18 @@
-{ lib, fetchFromGitHub
-, pkg-config, meson, ninja
+{ lib
+, fetchFromGitHub
+, pkg-config
+, meson
+, ninja
 , python3Packages
-, gdk-pixbuf, glib, gobject-introspection, gtk4, libadwaita, desktop-file-utils
+, gdk-pixbuf
+, glib
+, gobject-introspection
+, gtk4
+, libadwaita
+, desktop-file-utils
 , libnotify
-, wrapGAppsHook }:
+, wrapGAppsHook
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "plattenalbum";
@@ -11,23 +20,38 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "SoongNoonien";
-    repo = pname;
+    repo = "plattenalbum";
     rev = "refs/tags/v${version}";
     sha256 = "sha256-rxHtcKbvwoOteSD3gC0uEp+3GCUFpKWoicznELVilpY=";
   };
 
-  format = "other";
+  pyproject = false;
 
   nativeBuildInputs = [
-    glib.dev gobject-introspection gtk4 pkg-config meson ninja wrapGAppsHook desktop-file-utils libadwaita
+    glib.dev
+    gobject-introspection
+    gtk4
+    pkg-config
+    meson
+    ninja
+    wrapGAppsHook
+    desktop-file-utils
+    libadwaita
   ];
 
   buildInputs = [
-    gdk-pixbuf glib libnotify
+    gdk-pixbuf
+    glib
+    libnotify
   ];
 
   propagatedBuildInputs = with python3Packages; [
-    beautifulsoup4 distutils-extra mpd2 notify-py pygobject3 requests
+    beautifulsoup4
+    distutils-extra
+    mpd2
+    notify-py
+    pygobject3
+    requests
   ];
 
   postInstall = ''
