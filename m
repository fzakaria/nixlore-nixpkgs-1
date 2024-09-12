From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gzdoom: move to pkgs/by-name
Date: Thu, 12 Sep 2024 21:12:49 +0000
Message-ID: <341447.patch.31246e060b20@nixpkgs.nixlore.dev>
In-Reply-To: <341447@nixpkgs.nixlore.dev>
References: <341447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341447/commits/31246e060b20a05c725bcb369b0af52cc05d61dc
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix       | 115 +++++++++++++++++++++++
 pkgs/games/doom-ports/gzdoom/default.nix | 115 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 115 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/gz/gzdoom/package.nix
 delete mode 100644 pkgs/games/doom-ports/gzdoom/default.nix

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
new file mode 100644
index 000000000000..f34276c7783f
--- /dev/null
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -0,0 +1,115 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+, SDL2
+, bzip2
+, cmake
+, fluidsynth
+, game-music-emu
+, gtk3
+, imagemagick
+, libGL
+, libjpeg
+, libsndfile
+, libvpx
+, libwebp
+, mpg123
+, ninja
+, openal
+, pkg-config
+, vulkan-loader
+, zlib
+, zmusic
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gzdoom";
+  version = "4.12.2";
+
+  src = fetchFromGitHub {
+    owner = "ZDoom";
+    repo = "gzdoom";
+    rev = "g${version}";
+    fetchSubmodules = true;
+    hash = "sha256-taie1Iod3pXvuxxBC7AArmtndkIV0Di9mtJoPvPkioo=";
+  };
+
+  outputs = [ "out" "doc" ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    imagemagick
+    makeWrapper
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    bzip2
+    fluidsynth
+    game-music-emu
+    gtk3
+    libGL
+    libjpeg
+    libsndfile
+    libvpx
+    libwebp
+    mpg123
+    openal
+    vulkan-loader
+    zlib
+    zmusic
+  ];
+
+  postPatch = ''
+    substituteInPlace tools/updaterevision/UpdateRevision.cmake \
+      --replace "ret_var(Tag)" "ret_var(\"${src.rev}\")" \
+      --replace "ret_var(Timestamp)" "ret_var(\"1970-00-00 00:00:00 +0000\")" \
+      --replace "ret_var(Hash)" "ret_var(\"${src.rev}\")"
+  '';
+
+  cmakeFlags = [
+    "-DDYN_GTK=OFF"
+    "-DDYN_OPENAL=OFF"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gzdoom";
+      exec = "gzdoom";
+      desktopName = "GZDoom";
+      comment = meta.description;
+      icon = "gzdoom";
+      categories = [ "Game" ];
+    })
+  ];
+
+  postInstall = ''
+    mv $out/bin/gzdoom $out/share/games/doom/gzdoom
+    makeWrapper $out/share/games/doom/gzdoom $out/bin/gzdoom
+
+    for size in 16 24 32 48 64 128; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -background none -resize "$size"x"$size" $src/src/win32/icon1.ico -flatten \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/gzdoom.png
+    done;
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ZDoom/gzdoom";
+    description = "Modder-friendly OpenGL and Vulkan source port based on the DOOM engine";
+    mainProgram = "gzdoom";
+    longDescription = ''
+      GZDoom is a feature centric port for all DOOM engine games, based on
+      ZDoom, adding an OpenGL renderer and powerful scripting capabilities.
+    '';
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ azahi lassulus ];
+  };
+}
diff --git a/pkgs/games/doom-ports/gzdoom/default.nix b/pkgs/games/doom-ports/gzdoom/default.nix
deleted file mode 100644
index f34276c7783f..000000000000
--- a/pkgs/games/doom-ports/gzdoom/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeWrapper
-, makeDesktopItem
-, copyDesktopItems
-, SDL2
-, bzip2
-, cmake
-, fluidsynth
-, game-music-emu
-, gtk3
-, imagemagick
-, libGL
-, libjpeg
-, libsndfile
-, libvpx
-, libwebp
-, mpg123
-, ninja
-, openal
-, pkg-config
-, vulkan-loader
-, zlib
-, zmusic
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gzdoom";
-  version = "4.12.2";
-
-  src = fetchFromGitHub {
-    owner = "ZDoom";
-    repo = "gzdoom";
-    rev = "g${version}";
-    fetchSubmodules = true;
-    hash = "sha256-taie1Iod3pXvuxxBC7AArmtndkIV0Di9mtJoPvPkioo=";
-  };
-
-  outputs = [ "out" "doc" ];
-
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-    imagemagick
-    makeWrapper
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    bzip2
-    fluidsynth
-    game-music-emu
-    gtk3
-    libGL
-    libjpeg
-    libsndfile
-    libvpx
-    libwebp
-    mpg123
-    openal
-    vulkan-loader
-    zlib
-    zmusic
-  ];
-
-  postPatch = ''
-    substituteInPlace tools/updaterevision/UpdateRevision.cmake \
-      --replace "ret_var(Tag)" "ret_var(\"${src.rev}\")" \
-      --replace "ret_var(Timestamp)" "ret_var(\"1970-00-00 00:00:00 +0000\")" \
-      --replace "ret_var(Hash)" "ret_var(\"${src.rev}\")"
-  '';
-
-  cmakeFlags = [
-    "-DDYN_GTK=OFF"
-    "-DDYN_OPENAL=OFF"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "gzdoom";
-      exec = "gzdoom";
-      desktopName = "GZDoom";
-      comment = meta.description;
-      icon = "gzdoom";
-      categories = [ "Game" ];
-    })
-  ];
-
-  postInstall = ''
-    mv $out/bin/gzdoom $out/share/games/doom/gzdoom
-    makeWrapper $out/share/games/doom/gzdoom $out/bin/gzdoom
-
-    for size in 16 24 32 48 64 128; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert -background none -resize "$size"x"$size" $src/src/win32/icon1.ico -flatten \
-        $out/share/icons/hicolor/"$size"x"$size"/apps/gzdoom.png
-    done;
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ZDoom/gzdoom";
-    description = "Modder-friendly OpenGL and Vulkan source port based on the DOOM engine";
-    mainProgram = "gzdoom";
-    longDescription = ''
-      GZDoom is a feature centric port for all DOOM engine games, based on
-      ZDoom, adding an OpenGL renderer and powerful scripting capabilities.
-    '';
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ azahi lassulus ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dda1e36002a..9bbe61e7b98a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35112,8 +35112,6 @@ with pkgs;
 
   eternity = callPackage ../games/doom-ports/eternity-engine { };
 
-  gzdoom = callPackage ../games/doom-ports/gzdoom { };
-
   odamex = callPackage ../games/doom-ports/odamex { };
 
   prboom-plus = callPackage ../games/doom-ports/prboom-plus { };
