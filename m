From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chiaki4deck: rename to chiaki-ng
Date: Sun, 04 Aug 2024 22:10:42 +0000
Message-ID: <332342.patch.6e7747792622@nixpkgs.nixlore.dev>
In-Reply-To: <332342@nixpkgs.nixlore.dev>
References: <332342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332342/commits/6e7747792622ca7fcbcb16d262aa91d17542b3bd
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chiaki-ng/default.nix   | 127 +++++++++++++++++++++++++++++
 pkgs/games/chiaki4deck/default.nix | 127 -----------------------------
 pkgs/top-level/aliases.nix         |   1 +
 pkgs/top-level/all-packages.nix    |   2 +-
 4 files changed, 129 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/games/chiaki-ng/default.nix
 delete mode 100644 pkgs/games/chiaki4deck/default.nix

diff --git a/pkgs/games/chiaki-ng/default.nix b/pkgs/games/chiaki-ng/default.nix
new file mode 100644
index 000000000000..54034e4b4dd1
--- /dev/null
+++ b/pkgs/games/chiaki-ng/default.nix
@@ -0,0 +1,127 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch2
+, stdenv
+, cmake
+, pkg-config
+, protobuf
+, python3
+, ffmpeg
+, libopus
+, wrapQtAppsHook
+, qtbase
+, qtmultimedia
+, qtsvg
+, qtwayland
+, qtdeclarative
+, qtwebengine
+, SDL2
+, libevdev
+, udev
+, curlFull
+, hidapi
+, json_c
+, fftw
+, miniupnpc
+, speexdsp
+, libplacebo
+, vulkan-loader
+, vulkan-headers
+, libunwind
+, shaderc
+, lcms2
+, libdovi
+, xxHash
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chiaki-ng";
+  version = "1.7.4";
+
+  src = fetchFromGitHub {
+    owner = "streetpea";
+    repo = "chiaki-ng";
+    rev = "v${version}";
+    hash = "sha256-9EF+Mm6nZeo3XYH8KO7e22cJ4e9TWUEinhkm+Z213RU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+    protobuf
+    python3
+    python3.pkgs.wrapPython
+    python3.pkgs.protobuf
+    python3.pkgs.setuptools
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libopus
+    qtbase
+    qtmultimedia
+    qtsvg
+    qtdeclarative
+    qtwayland
+    qtwebengine
+    protobuf
+    SDL2
+    curlFull
+    hidapi
+    json_c
+    fftw
+    miniupnpc
+    libevdev
+    udev
+    speexdsp
+    libplacebo
+    vulkan-headers
+    libunwind
+    shaderc
+    lcms2
+    libdovi
+    xxHash
+  ];
+
+  # handle library name discrepancy when curl not built with cmake
+  postPatch = ''
+    substituteInPlace lib/CMakeLists.txt \
+      --replace-fail 'libcurl_shared' 'libcurl'
+  '';
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeFeature "CHIAKI_USE_SYSTEM_CURL" "true")
+  ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+  ];
+
+  pythonPath = [
+    python3.pkgs.requests
+  ];
+
+  postInstall = ''
+    install -Dm755 $src/scripts/psn-account-id.py $out/bin/psn-account-id
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = with lib; {
+    homepage = "https://streetpea.github.io/chiaki-ng/";
+    description = "Fork of Chiaki (Open Source Playstation Remote Play) with Enhancements for Steam Deck";
+    # Includes OpenSSL linking exception that we currently have no way
+    # to represent.
+    #
+    # See also: <https://github.com/spdx/license-list-XML/issues/939>
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ devusb ];
+    platforms = platforms.linux;
+    mainProgram = "chiaki";
+  };
+}
diff --git a/pkgs/games/chiaki4deck/default.nix b/pkgs/games/chiaki4deck/default.nix
deleted file mode 100644
index 509fa9eccb22..000000000000
--- a/pkgs/games/chiaki4deck/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch2
-, stdenv
-, cmake
-, pkg-config
-, protobuf
-, python3
-, ffmpeg
-, libopus
-, wrapQtAppsHook
-, qtbase
-, qtmultimedia
-, qtsvg
-, qtwayland
-, qtdeclarative
-, qtwebengine
-, SDL2
-, libevdev
-, udev
-, curlFull
-, hidapi
-, json_c
-, fftw
-, miniupnpc
-, speexdsp
-, libplacebo
-, vulkan-loader
-, vulkan-headers
-, libunwind
-, shaderc
-, lcms2
-, libdovi
-, xxHash
-}:
-
-stdenv.mkDerivation rec {
-  pname = "chiaki4deck";
-  version = "1.7.4";
-
-  src = fetchFromGitHub {
-    owner = "streetpea";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-9EF+Mm6nZeo3XYH8KO7e22cJ4e9TWUEinhkm+Z213RU=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    protobuf
-    python3
-    python3.pkgs.wrapPython
-    python3.pkgs.protobuf
-    python3.pkgs.setuptools
-  ];
-
-  buildInputs = [
-    ffmpeg
-    libopus
-    qtbase
-    qtmultimedia
-    qtsvg
-    qtdeclarative
-    qtwayland
-    qtwebengine
-    protobuf
-    SDL2
-    curlFull
-    hidapi
-    json_c
-    fftw
-    miniupnpc
-    libevdev
-    udev
-    speexdsp
-    libplacebo
-    vulkan-headers
-    libunwind
-    shaderc
-    lcms2
-    libdovi
-    xxHash
-  ];
-
-  # handle library name discrepancy when curl not built with cmake
-  postPatch = ''
-    substituteInPlace lib/CMakeLists.txt \
-      --replace-fail 'libcurl_shared' 'libcurl'
-  '';
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeFeature "CHIAKI_USE_SYSTEM_CURL" "true")
-  ];
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
-  ];
-
-  pythonPath = [
-    python3.pkgs.requests
-  ];
-
-  postInstall = ''
-    install -Dm755 $src/scripts/psn-account-id.py $out/bin/psn-account-id
-  '';
-
-  postFixup = ''
-    wrapPythonPrograms
-  '';
-
-  meta = with lib; {
-    homepage = "https://streetpea.github.io/chiaki4deck/";
-    description = "Fork of Chiaki (Open Source Playstation Remote Play) with Enhancements for Steam Deck";
-    # Includes OpenSSL linking exception that we currently have no way
-    # to represent.
-    #
-    # See also: <https://github.com/spdx/license-list-XML/issues/939>
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ devusb ];
-    platforms = platforms.linux;
-    mainProgram = "chiaki";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a97ab1c0c949..1e0cdeeef0cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -225,6 +225,7 @@ mapAliases ({
   chia = throw "chia has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # Added 2023-11-30
   chia-dev-tools = throw "chia-dev-tools has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # Added 2023-11-30
   chia-plotter = throw "chia-plotter has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # Added 2023-11-30
+  chiaki4deck = chiaki-ng; # Added 2024-08-04
   chkservice = throw "chkservice has been removed from nixpkgs, as it has been deleted upstream"; # Added 2024-01-08
   chocolateDoom = chocolate-doom; # Added 2023-05-01
   ChowCentaur = chow-centaur; # Added 2024-06-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff116702190..84610d9d8925 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35928,7 +35928,7 @@ with pkgs;
 
   chiaki = libsForQt5.callPackage ../games/chiaki { };
 
-  chiaki4deck = qt6Packages.callPackage ../games/chiaki4deck { };
+  chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
 
   chromium-bsu = callPackage ../games/chromium-bsu { };
 
