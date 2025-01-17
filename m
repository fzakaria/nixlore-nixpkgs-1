From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pygame-sdl2: modernize derivation
Date: Fri, 17 Jan 2025 21:10:14 +0000
Message-ID: <374642.patch.d1fb7e8474a3@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642/commits/d1fb7e8474a30cedf2089722a97ff418333bfe01
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygame-sdl2/default.nix    | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index 67affee61c65..e8bea65a499f 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -1,15 +1,15 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  renpy,
   cython_0,
+  fetchFromGitHub,
+  lib,
+  libjpeg,
+  libpng,
+  nix-update-script,
   SDL2,
   SDL2_image,
-  SDL2_ttf,
   SDL2_mixer,
-  libjpeg,
-  libpng,
+  SDL2_ttf,
   setuptools,
 }:
 
@@ -25,35 +25,40 @@ buildPythonPackage rec {
     hash = "sha256-0itOmDScM+4HmWTpjkln56pv+yXDPB1KIDbE6ub2Tls=";
   };
 
-  nativeBuildInputs = [
-    SDL2.dev
+  build-system = [
     cython_0
+    SDL2
     setuptools
   ];
 
-  buildInputs = [
+  dependencies = [
+    libjpeg
+    libpng
     SDL2
     SDL2_image
-    SDL2_ttf
     SDL2_mixer
-    libjpeg
-    libpng
+    SDL2_ttf
   ];
 
   doCheck = true;
 
   preBuild = ''
-    sed -i "s/2.1.0/${version}/" setup.py
-    sed -i "s/2, 1, 0/$(echo ${version} | sed 's/\./,\ /g')/g" src/pygame_sdl2/version.py
+    substituteInPlace setup.py --replace-fail "2.1.0" "${version}"
+    substituteInPlace src/pygame_sdl2/version.py --replace-fail "2, 1, 0" "${
+      builtins.replaceStrings [ "." ] [ ", " ] version
+    }"
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=renpy-(.*)" ]; };
+
   meta = {
-    description = "Reimplementation of parts of pygame API using SDL2";
+    description = "Reimplementation of the Pygame API using SDL2 and related libraries";
     homepage = "https://github.com/renpy/pygame_sdl2";
     license = with lib.licenses; [
       lgpl2
       zlib
     ];
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ raskin ];
   };
 }
