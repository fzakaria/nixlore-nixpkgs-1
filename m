From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] SDL_compat: migrate to by-name
Date: Mon, 02 Sep 2024 21:56:41 +0000
Message-ID: <339116.patch.9c4d5aa9241b@nixpkgs.nixlore.dev>
In-Reply-To: <339116@nixpkgs.nixlore.dev>
References: <339116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339116/commits/9c4d5aa9241b95a855b8c2cbc3539c2a19029829
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix        | 63 +++++++++++++++++++
 .../libraries/SDL_compat/default.nix          | 63 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL_compat/package.nix
 delete mode 100644 pkgs/development/libraries/SDL_compat/default.nix

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
new file mode 100644
index 000000000000..eb097951ed47
--- /dev/null
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -0,0 +1,63 @@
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
+, SDL1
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
+  inherit (SDL1) setupHook;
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
diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
deleted file mode 100644
index eb097951ed47..000000000000
--- a/pkgs/development/libraries/SDL_compat/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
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
-, SDL1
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
-  inherit (SDL1) setupHook;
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 996b2b1527f4..59184069f17e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23462,8 +23462,6 @@ with pkgs;
     libGLU = null;
   });
 
-  SDL_compat = callPackage ../development/libraries/SDL_compat { };
-
   SDL2 = callPackage ../development/libraries/SDL2 {
     inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
   };
