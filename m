From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] performous: move to pkgs/by-name
Date: Thu, 07 Nov 2024 03:06:42 +0000
Message-ID: <354129.patch.72fc0b165adb@nixpkgs.nixlore.dev>
In-Reply-To: <354129@nixpkgs.nixlore.dev>
References: <354129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354129/commits/72fc0b165adba16e6cceda5b20361eb011edd216
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/performous/package.nix        | 87 +++++++++++++++++++
 .../pe/performous/performous-cmake.patch      | 18 ++++
 .../pe/performous/performous-fftw.patch       | 15 ++++
 pkgs/games/performous/default.nix             | 87 -------------------
 pkgs/games/performous/performous-cmake.patch  | 18 ----
 pkgs/games/performous/performous-fftw.patch   | 15 ----
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 120 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/by-name/pe/performous/package.nix
 create mode 100644 pkgs/by-name/pe/performous/performous-cmake.patch
 create mode 100644 pkgs/by-name/pe/performous/performous-fftw.patch
 delete mode 100644 pkgs/games/performous/default.nix
 delete mode 100644 pkgs/games/performous/performous-cmake.patch
 delete mode 100644 pkgs/games/performous/performous-fftw.patch

diff --git a/pkgs/by-name/pe/performous/package.nix b/pkgs/by-name/pe/performous/package.nix
new file mode 100644
index 000000000000..20a40922544e
--- /dev/null
+++ b/pkgs/by-name/pe/performous/package.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, aubio
+, boost
+, cmake
+, ffmpeg
+, fmt
+, gettext
+, glew
+, glibmm
+, glm
+, icu
+, libepoxy
+, librsvg
+, libxmlxx
+, nlohmann_json
+, pango
+, pkg-config
+, portaudio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "performous";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "performous";
+    repo = "performous";
+    rev = "refs/tags/${version}";
+    hash = "sha256-f70IHA8LqIlkMRwJqSmszx3keStSx50nKcEWLGEjc3g=";
+  };
+
+  cedSrc = fetchFromGitHub {
+    owner = "performous";
+    repo = "compact_enc_det";
+    rev = "9ca1351fe0b1e85992a407b0fc54a63e9b3adc6e";
+    hash = "sha256-ztfeblR4YnB5+lb+rwOQJjogl+C9vtPH9IVnYO7oxec=";
+  };
+
+  patches = [
+    ./performous-cmake.patch
+    ./performous-fftw.patch
+  ];
+
+  postPatch = ''
+    mkdir ced-src
+    cp -R ${cedSrc}/* ced-src
+
+    substituteInPlace data/CMakeLists.txt \
+      --replace "/usr" "$out"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    aubio
+    boost
+    ffmpeg
+    fmt
+    glew
+    glibmm
+    glm
+    icu
+    libepoxy
+    librsvg
+    libxmlxx
+    nlohmann_json
+    pango
+    portaudio
+  ];
+
+  meta = with lib; {
+    description = "Karaoke, band and dancing game";
+    mainProgram = "performous";
+    homepage = "https://performous.org/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/pe/performous/performous-cmake.patch b/pkgs/by-name/pe/performous/performous-cmake.patch
new file mode 100644
index 000000000000..6f56959792cd
--- /dev/null
+++ b/pkgs/by-name/pe/performous/performous-cmake.patch
@@ -0,0 +1,18 @@
+diff --git a/cmake/Modules/FindCed.cmake b/cmake/Modules/FindCed.cmake
+index 5794bc84..08d6b49d 100644
+--- a/cmake/Modules/FindCed.cmake
++++ b/cmake/Modules/FindCed.cmake
+@@ -22,12 +22,7 @@ elseif(SELF_BUILT_CED STREQUAL "AUTO")
+ 	pkg_check_modules(CED IMPORTED_TARGET GLOBAL CED)
+ 	if(NOT CED_FOUND)
+ 		message(STATUS "ced build from source because not found on system")
+-		libfetch_git_pkg(Ced
+-			REPOSITORY ${SELF_BUILT_GIT_BASE}/compact_enc_det.git
+-			#https://github.com/google/compact_enc_det.git
+-			REFERENCE  ${Ced_GIT_VERSION}
+-			FIND_PATH  compact_enc_det/compact_enc_det.h
+-		)
++		add_subdirectory(../ced-src ced-src)
+ 	else()
+ 		add_library(ced ALIAS PkgConfig::CED)
+ 		set(Ced_VERSION ${CED_VERSION})
diff --git a/pkgs/by-name/pe/performous/performous-fftw.patch b/pkgs/by-name/pe/performous/performous-fftw.patch
new file mode 100644
index 000000000000..f24808ae80d0
--- /dev/null
+++ b/pkgs/by-name/pe/performous/performous-fftw.patch
@@ -0,0 +1,15 @@
+diff --git a/game/audio.cc b/game/audio.cc
+index da810488..d7f3d072 100644
+--- a/game/audio.cc
++++ b/game/audio.cc
+@@ -121,8 +121,8 @@ Music::Music(Audio::Files const& files, unsigned int sr, bool preview): srate(sr
+ 	suppressCenterChannel = config["audio/suppress_center_channel"].b();
+ }
+ 
+-unsigned Audio::aubio_win_size = 1536;
+-unsigned Audio::aubio_hop_size = 768;
++unsigned Audio::aubio_win_size = 2048;
++unsigned Audio::aubio_hop_size = 1024;
+ 
+ std::unique_ptr<aubio_tempo_t, void(*)(aubio_tempo_t*)> Audio::aubioTempo =
+ 					std::unique_ptr<aubio_tempo_t, void(*)(aubio_tempo_t*)>(
diff --git a/pkgs/games/performous/default.nix b/pkgs/games/performous/default.nix
deleted file mode 100644
index 20a40922544e..000000000000
--- a/pkgs/games/performous/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, aubio
-, boost
-, cmake
-, ffmpeg
-, fmt
-, gettext
-, glew
-, glibmm
-, glm
-, icu
-, libepoxy
-, librsvg
-, libxmlxx
-, nlohmann_json
-, pango
-, pkg-config
-, portaudio
-}:
-
-stdenv.mkDerivation rec {
-  pname = "performous";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "performous";
-    repo = "performous";
-    rev = "refs/tags/${version}";
-    hash = "sha256-f70IHA8LqIlkMRwJqSmszx3keStSx50nKcEWLGEjc3g=";
-  };
-
-  cedSrc = fetchFromGitHub {
-    owner = "performous";
-    repo = "compact_enc_det";
-    rev = "9ca1351fe0b1e85992a407b0fc54a63e9b3adc6e";
-    hash = "sha256-ztfeblR4YnB5+lb+rwOQJjogl+C9vtPH9IVnYO7oxec=";
-  };
-
-  patches = [
-    ./performous-cmake.patch
-    ./performous-fftw.patch
-  ];
-
-  postPatch = ''
-    mkdir ced-src
-    cp -R ${cedSrc}/* ced-src
-
-    substituteInPlace data/CMakeLists.txt \
-      --replace "/usr" "$out"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gettext
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    aubio
-    boost
-    ffmpeg
-    fmt
-    glew
-    glibmm
-    glm
-    icu
-    libepoxy
-    librsvg
-    libxmlxx
-    nlohmann_json
-    pango
-    portaudio
-  ];
-
-  meta = with lib; {
-    description = "Karaoke, band and dancing game";
-    mainProgram = "performous";
-    homepage = "https://performous.org/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/performous/performous-cmake.patch b/pkgs/games/performous/performous-cmake.patch
deleted file mode 100644
index 6f56959792cd..000000000000
--- a/pkgs/games/performous/performous-cmake.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/cmake/Modules/FindCed.cmake b/cmake/Modules/FindCed.cmake
-index 5794bc84..08d6b49d 100644
---- a/cmake/Modules/FindCed.cmake
-+++ b/cmake/Modules/FindCed.cmake
-@@ -22,12 +22,7 @@ elseif(SELF_BUILT_CED STREQUAL "AUTO")
- 	pkg_check_modules(CED IMPORTED_TARGET GLOBAL CED)
- 	if(NOT CED_FOUND)
- 		message(STATUS "ced build from source because not found on system")
--		libfetch_git_pkg(Ced
--			REPOSITORY ${SELF_BUILT_GIT_BASE}/compact_enc_det.git
--			#https://github.com/google/compact_enc_det.git
--			REFERENCE  ${Ced_GIT_VERSION}
--			FIND_PATH  compact_enc_det/compact_enc_det.h
--		)
-+		add_subdirectory(../ced-src ced-src)
- 	else()
- 		add_library(ced ALIAS PkgConfig::CED)
- 		set(Ced_VERSION ${CED_VERSION})
diff --git a/pkgs/games/performous/performous-fftw.patch b/pkgs/games/performous/performous-fftw.patch
deleted file mode 100644
index f24808ae80d0..000000000000
--- a/pkgs/games/performous/performous-fftw.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/game/audio.cc b/game/audio.cc
-index da810488..d7f3d072 100644
---- a/game/audio.cc
-+++ b/game/audio.cc
-@@ -121,8 +121,8 @@ Music::Music(Audio::Files const& files, unsigned int sr, bool preview): srate(sr
- 	suppressCenterChannel = config["audio/suppress_center_channel"].b();
- }
- 
--unsigned Audio::aubio_win_size = 1536;
--unsigned Audio::aubio_hop_size = 768;
-+unsigned Audio::aubio_win_size = 2048;
-+unsigned Audio::aubio_hop_size = 1024;
- 
- std::unique_ptr<aubio_tempo_t, void(*)(aubio_tempo_t*)> Audio::aubioTempo =
- 					std::unique_ptr<aubio_tempo_t, void(*)(aubio_tempo_t*)>(
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cc0cbc90f96..74353267352d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34721,8 +34721,6 @@ with pkgs;
 
   pentobi = libsForQt5.callPackage ../games/pentobi { };
 
-  performous = callPackage ../games/performous { };
-
   pinball = callPackage ../games/pinball { };
 
   pingus = callPackage ../games/pingus { };
