From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] SDL_compat: migrate to by-name
Date: Tue, 03 Sep 2024 18:21:50 +0000
Message-ID: <339311.patch.77b1cefe321e@nixpkgs.nixlore.dev>
In-Reply-To: <339311@nixpkgs.nixlore.dev>
References: <339311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339311/commits/77b1cefe321e18a15032ff4597b474282894ae21
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix        | 62 +++++++++++++++++++
 pkgs/by-name/sd/SDL_compat/setup-hook.sh      | 16 +++++
 .../libraries/SDL_compat/default.nix          | 62 -------------------
 .../libraries/SDL_compat/setup-hook.sh        | 16 -----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL_compat/package.nix
 create mode 100644 pkgs/by-name/sd/SDL_compat/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/SDL_compat/default.nix
 delete mode 100644 pkgs/development/libraries/SDL_compat/setup-hook.sh

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
new file mode 100644
index 000000000000..a5f3d6360f89
--- /dev/null
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, SDL2
+, libiconv
+, mesa
+, libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms
+, openglSupport ? libGLSupported
+, libGLU
+, darwin
+}:
+
+let
+  inherit (lib) optionals makeLibraryPath;
+  inherit (darwin.apple_sdk.frameworks) Cocoa;
+  inherit (darwin) autoSignDarwinBinariesHook;
+in
+stdenv.mkDerivation rec {
+  pname = "SDL_compat";
+  version = "1.2.68";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "sdl12-compat";
+    rev = "release-" + version;
+    hash = "sha256-f2dl3L7/qoYNl4sjik1npcW/W09zsEumiV9jHuKnUmM=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ]
+    ++ optionals (stdenv.isDarwin && stdenv.isAarch64) [ autoSignDarwinBinariesHook ];
+
+  propagatedBuildInputs = [ SDL2 ]
+    ++ optionals stdenv.hostPlatform.isDarwin [ libiconv Cocoa ]
+    ++ optionals openglSupport [ libGLU ];
+
+  enableParallelBuilding = true;
+
+  setupHook = ./setup-hook.sh;
+
+  postFixup = ''
+    for lib in $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}* ; do
+      if [[ -L "$lib" ]]; then
+        ${if stdenv.hostPlatform.isDarwin then ''
+          install_name_tool ${lib.strings.concatMapStrings (x: " -add_rpath ${makeLibraryPath [x]} ") propagatedBuildInputs} "$lib"
+        '' else ''
+          patchelf --set-rpath "$(patchelf --print-rpath $lib):${makeLibraryPath propagatedBuildInputs}" "$lib"
+        ''}
+      fi
+    done
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform multimedia library - build SDL 1.2 applications against 2.0";
+    mainProgram = "sdl-config";
+    homepage = "https://www.libsdl.org/";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/sd/SDL_compat/setup-hook.sh b/pkgs/by-name/sd/SDL_compat/setup-hook.sh
new file mode 100644
index 000000000000..54a9b3e8bfab
--- /dev/null
+++ b/pkgs/by-name/sd/SDL_compat/setup-hook.sh
@@ -0,0 +1,16 @@
+addSDLPath () {
+  if [ -e "$1/include/SDL" ]; then
+    export SDL_PATH="${SDL_PATH-}${SDL_PATH:+ }$1/include/SDL"
+    # NB this doesn’t work with split dev packages because different packages
+    # will contain "include/SDL/" and "lib/" directories.
+    #
+    # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
+    # libraries like SDL_mixer, SDL_image, etc which are not split-package
+    # so the check above will only trigger on them.
+    if [ -e "$1/lib" ]; then
+      export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
+    fi
+  fi
+}
+
+addEnvHooks "$hostOffset" addSDLPath
diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
deleted file mode 100644
index a5f3d6360f89..000000000000
--- a/pkgs/development/libraries/SDL_compat/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, SDL2
-, libiconv
-, mesa
-, libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms
-, openglSupport ? libGLSupported
-, libGLU
-, darwin
-}:
-
-let
-  inherit (lib) optionals makeLibraryPath;
-  inherit (darwin.apple_sdk.frameworks) Cocoa;
-  inherit (darwin) autoSignDarwinBinariesHook;
-in
-stdenv.mkDerivation rec {
-  pname = "SDL_compat";
-  version = "1.2.68";
-
-  src = fetchFromGitHub {
-    owner = "libsdl-org";
-    repo = "sdl12-compat";
-    rev = "release-" + version;
-    hash = "sha256-f2dl3L7/qoYNl4sjik1npcW/W09zsEumiV9jHuKnUmM=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ]
-    ++ optionals (stdenv.isDarwin && stdenv.isAarch64) [ autoSignDarwinBinariesHook ];
-
-  propagatedBuildInputs = [ SDL2 ]
-    ++ optionals stdenv.hostPlatform.isDarwin [ libiconv Cocoa ]
-    ++ optionals openglSupport [ libGLU ];
-
-  enableParallelBuilding = true;
-
-  setupHook = ./setup-hook.sh;
-
-  postFixup = ''
-    for lib in $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}* ; do
-      if [[ -L "$lib" ]]; then
-        ${if stdenv.hostPlatform.isDarwin then ''
-          install_name_tool ${lib.strings.concatMapStrings (x: " -add_rpath ${makeLibraryPath [x]} ") propagatedBuildInputs} "$lib"
-        '' else ''
-          patchelf --set-rpath "$(patchelf --print-rpath $lib):${makeLibraryPath propagatedBuildInputs}" "$lib"
-        ''}
-      fi
-    done
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform multimedia library - build SDL 1.2 applications against 2.0";
-    mainProgram = "sdl-config";
-    homepage = "https://www.libsdl.org/";
-    license = licenses.zlib;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/SDL_compat/setup-hook.sh b/pkgs/development/libraries/SDL_compat/setup-hook.sh
deleted file mode 100644
index 54a9b3e8bfab..000000000000
--- a/pkgs/development/libraries/SDL_compat/setup-hook.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-addSDLPath () {
-  if [ -e "$1/include/SDL" ]; then
-    export SDL_PATH="${SDL_PATH-}${SDL_PATH:+ }$1/include/SDL"
-    # NB this doesn’t work with split dev packages because different packages
-    # will contain "include/SDL/" and "lib/" directories.
-    #
-    # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
-    # libraries like SDL_mixer, SDL_image, etc which are not split-package
-    # so the check above will only trigger on them.
-    if [ -e "$1/lib" ]; then
-      export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
-    fi
-  fi
-}
-
-addEnvHooks "$hostOffset" addSDLPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0cbfba5ab7a..6cba631e167d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23454,8 +23454,6 @@ with pkgs;
     libGLU = null;
   });
 
-  SDL_compat = callPackage ../development/libraries/SDL_compat { };
-
   SDL = SDL_classic;
 
   SDL2 = callPackage ../development/libraries/SDL2 {
