From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Change to buildPythonApplication method
Date: Mon, 11 Dec 2023 03:40:18 +0000
Message-ID: <273471.patch.5d2c03d4a829@nixpkgs.nixlore.dev>
In-Reply-To: <273471@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471/commits/5d2c03d4a82980dc1fca420e3719a28de24c8e56
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/argos.nix | 36 +++++++++---------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
index 08eaff7aca29..bbdecbdd4496 100644
--- a/pkgs/applications/audio/mopidy/argos.nix
+++ b/pkgs/applications/audio/mopidy/argos.nix
@@ -8,54 +8,46 @@
   ninja,
   appstream-glib,
   desktop-file-utils,
-  python3,
   wrapGAppsHook3,
   gobject-introspection,
 }:
-stdenv.mkDerivation rec {
+python3Packages.buildPythonApplication rec {
   pname = "mopidy-argos";
   version = "1.14.0";
+  pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "orontee";
     repo = "argos";
     rev = "refs/tags/v${version}";
-    sha256 = "1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
+    hash = "sha256-1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
   };
+  postPatch = ''
+    patchShebangs build-aux/meson/postinstall.py
+  '';
 
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
     appstream-glib
+    gobject-introspection
     desktop-file-utils
-    python3
     wrapGAppsHook3
-    python3Packages.wrapPython
   ];
 
-  propagatedBuildInputs =
-    [
-      gobject-introspection
-    ]
-    ++ (with python3Packages; [
-      aiohttp
-      pycairo
-      pygobject3
-      pyxdg
-      zeroconf
-    ]);
+  dependencies = with python3Packages; [
+    aiohttp
+    pycairo
+    pygobject3
+    pyxdg
+    zeroconf
+  ];
 
-  postPatch = ''
-    patchShebangs build-aux/meson/postinstall.py
-  '';
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
-  postFixup = ''
-    wrapPythonPrograms
-  '';
 
   meta = {
     homepage = "https://github.com/orontee/argos";
