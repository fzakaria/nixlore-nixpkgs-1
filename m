From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/49] guile-sdl: migrate to by-name
Date: Wed, 01 May 2024 22:02:28 +0000
Message-ID: <308379.patch.a5ca567c5e9c@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/a5ca567c5e9cb44dc4b867e9f9dfa9bee6e42efc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-sdl/package.nix         | 60 +++++++++++++++++++
 .../guile-modules/guile-sdl/default.nix       | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-sdl/package.nix
 delete mode 100644 pkgs/development/guile-modules/guile-sdl/default.nix

diff --git a/pkgs/by-name/gu/guile-sdl/package.nix b/pkgs/by-name/gu/guile-sdl/package.nix
new file mode 100644
index 000000000000..75ca3d8e4aa4
--- /dev/null
+++ b/pkgs/by-name/gu/guile-sdl/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchurl
+, guile
+, lzip
+, pkg-config
+, SDL
+, SDL_image
+, SDL_mixer
+, SDL_ttf
+, buildEnv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-sdl";
+  version = "0.6.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.lz";
+    hash = "sha256-/9sTTvntkRXck3FoRalROjqUQC8hkePtLTnHNZotKOE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile
+    lzip
+    pkg-config
+    SDL
+  ];
+
+  buildInputs = [
+    guile
+    (lib.getDev SDL)
+    SDL_image
+    SDL_mixer
+    SDL_ttf
+  ];
+
+  makeFlags =
+    let
+      sdl-env = buildEnv {
+        name = "sdl-env";
+        paths = buildInputs;
+      };
+    in
+    [
+      "SDLMINUSI=-I${sdl-env}/include/SDL"
+    ];
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/guile-sdl/";
+    description = "Guile bindings for SDL";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = guile.meta.platforms;
+    # configure: error: *** SDL version  not found!
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-sdl/default.nix b/pkgs/development/guile-modules/guile-sdl/default.nix
deleted file mode 100644
index 75ca3d8e4aa4..000000000000
--- a/pkgs/development/guile-modules/guile-sdl/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, lzip
-, pkg-config
-, SDL
-, SDL_image
-, SDL_mixer
-, SDL_ttf
-, buildEnv
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-sdl";
-  version = "0.6.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.lz";
-    hash = "sha256-/9sTTvntkRXck3FoRalROjqUQC8hkePtLTnHNZotKOE=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    guile
-    lzip
-    pkg-config
-    SDL
-  ];
-
-  buildInputs = [
-    guile
-    (lib.getDev SDL)
-    SDL_image
-    SDL_mixer
-    SDL_ttf
-  ];
-
-  makeFlags =
-    let
-      sdl-env = buildEnv {
-        name = "sdl-env";
-        paths = buildInputs;
-      };
-    in
-    [
-      "SDLMINUSI=-I${sdl-env}/include/SDL"
-    ];
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/guile-sdl/";
-    description = "Guile bindings for SDL";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
-    # configure: error: *** SDL version  not found!
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c52528d6f0e9..6bf10c4b48da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17734,7 +17734,7 @@ with pkgs;
 
   guile-reader = callPackage ../development/guile-modules/guile-reader { };
 
-  guile-sdl = callPackage ../development/guile-modules/guile-sdl {
+  guile-sdl = callPackage ../by-name/gu/guile-sdl/package.nix {
     guile = guile_2_2;
   };
 
