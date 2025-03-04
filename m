From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toppler: modernize derivation
Date: Tue, 04 Mar 2025 23:07:24 +0000
Message-ID: <387132.patch.45693de57e77@nixpkgs.nixlore.dev>
In-Reply-To: <387132@nixpkgs.nixlore.dev>
References: <387132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387132/commits/45693de57e779b302506ff958ea6bfd48f727f8f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toppler/package.nix | 50 +++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/to/toppler/package.nix b/pkgs/by-name/to/toppler/package.nix
index ae8e7ccff4d2..e1a118094795 100644
--- a/pkgs/by-name/to/toppler/package.nix
+++ b/pkgs/by-name/to/toppler/package.nix
@@ -2,14 +2,17 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
 
+  buildPackages,
   pkg-config,
   gettext,
   povray,
   imagemagick,
   gimp,
 
-  SDL2,
+  sdl2-compat,
   SDL2_mixer,
   SDL2_image,
   libpng,
@@ -27,19 +30,31 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ecEaELu52Nmov/BD9VzcUw6wyWeHJcsKQkEzTnaW330=";
   };
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+    sdl2-compat
+    SDL2_image
+    libpng
+    zlib
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
     povray
     imagemagick
     gimp
+    # GIMP needs a writable home
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
-    SDL2
+    sdl2-compat
     SDL2_mixer
-    SDL2_image
-    libpng
     zlib
   ];
 
@@ -48,20 +63,29 @@ stdenv.mkDerivation (finalAttrs: {
     ./gcc14.patch
   ];
 
-  # GIMP needs a writable home
+  makeFlags = [
+    "CXX_NATIVE=$(CXX_FOR_BUILD)"
+    "PKG_CONFIG_NATIVE=$(PKG_CONFIG_FOR_BUILD)"
+    "PREFIX=${placeholder "out"}"
+  ];
+
   preBuild = ''
-    export HOME=$(mktemp -d)
+    # The `$` is escaped in `makeFlags` so using it for these parameters results in infinite recursion
+    makeFlagsArray+=(CXX=$CXX PKG_CONFIG=$PKG_CONFIG);
   '';
 
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  hardeningDisable = [ "format" ];
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Jump and run game, reimplementation of Tower Toppler/Nebulus";
     homepage = "https://gitlab.com/roever/toppler";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
+    license = with lib.licenses; [
+      gpl2Plus
+      # Makefile
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+    mainProgram = "toppler";
   };
 })
