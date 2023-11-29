From: "Evan Goode" <mail@evangoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pollymc: init at 8.0
Date: Wed, 29 Nov 2023 05:06:23 +0000
Message-ID: <270815.patch.9cd740fcf035@nixpkgs.nixlore.dev>
In-Reply-To: <270815@nixpkgs.nixlore.dev>
References: <270815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270815/commits/9cd740fcf0353fc237c945effb81d190cd65e9f6
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pollymc/default.nix  | 81 ++++++++++++++++++++++++++++
 pkgs/games/pollymc/wrapper.nix  | 95 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix | 12 +++++
 3 files changed, 188 insertions(+)
 create mode 100644 pkgs/games/pollymc/default.nix
 create mode 100644 pkgs/games/pollymc/wrapper.nix

diff --git a/pkgs/games/pollymc/default.nix b/pkgs/games/pollymc/default.nix
new file mode 100644
index 000000000000..2b94c89c4b65
--- /dev/null
+++ b/pkgs/games/pollymc/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, canonicalize-jars-hook
+, cmake
+, cmark
+, Cocoa
+, ninja
+, jdk17
+, zlib
+, qtbase
+, quazip
+, extra-cmake-modules
+, tomlplusplus
+, ghc_filesystem
+, gamemode
+, msaClientID ? null
+, gamemodeSupport ? stdenv.isLinux
+,
+}:
+let
+  libnbtplusplus = fetchFromGitHub {
+    owner = "PrismLauncher";
+    repo = "libnbtplusplus";
+    rev = "a5e8fd52b8bf4ab5d5bcc042b2a247867589985f";
+    hash = "sha256-A5kTgICnx+Qdq3Fir/bKTfdTt/T1NQP2SC+nhN1ENug=";
+  };
+in
+
+assert lib.assertMsg (stdenv.isLinux || !gamemodeSupport) "gamemodeSupport is only available on Linux";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pollymc-unwrapped";
+  version = "8.0";
+
+  src = fetchFromGitHub {
+    owner = "fn2006";
+    repo = "PollyMC";
+    rev = finalAttrs.version;
+    hash = "sha256-DF1lxQHetDKZEpRrRZ0HQWqqMDAGNiTZoCJUARdXFSk=";
+  };
+
+  nativeBuildInputs = [ extra-cmake-modules cmake jdk17 ninja canonicalize-jars-hook ];
+  buildInputs =
+    [
+      qtbase
+      zlib
+      quazip
+      ghc_filesystem
+      tomlplusplus
+      cmark
+    ]
+    ++ lib.optional gamemodeSupport gamemode
+    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
+
+  hardeningEnable = lib.optionals stdenv.isLinux [ "pie" ];
+
+  cmakeFlags = [
+    # downstream branding
+    "-DLauncher_BUILD_PLATFORM=nixpkgs"
+  ] ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
+  ++ lib.optionals (lib.versionOlder qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=5" ]
+  ++ lib.optionals stdenv.isDarwin [ "-DINSTALL_BUNDLE=nodeps" "-DMACOSX_SPARKLE_UPDATE_FEED_URL=''" ];
+
+  postUnpack = ''
+    rm -rf source/libraries/libnbtplusplus
+    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    mainProgram = "pollymc";
+    homepage = "https://github.com/fn2006/PollyMC";
+    description = "DRM-free Prism Launcher fork with support for custom auth servers";
+    platforms = with platforms; linux ++ darwin;
+    changelog = "https://github.com/fn2006/PollyMC/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ evan-goode ];
+  };
+})
diff --git a/pkgs/games/pollymc/wrapper.nix b/pkgs/games/pollymc/wrapper.nix
new file mode 100644
index 000000000000..d07312332da6
--- /dev/null
+++ b/pkgs/games/pollymc/wrapper.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  symlinkJoin,
+  pollymc-unwrapped,
+  wrapQtAppsHook,
+  addOpenGLRunpath,
+  qtbase, # needed for wrapQtAppsHook
+  qtsvg,
+  qtwayland,
+  xorg,
+  libpulseaudio,
+  libGL,
+  glfw,
+  openal,
+  jdk8,
+  jdk17,
+  gamemode,
+  flite,
+  mesa-demos,
+  udev,
+  libusb1,
+  msaClientID ? null,
+  gamemodeSupport ? stdenv.isLinux,
+  textToSpeechSupport ? stdenv.isLinux,
+  controllerSupport ? stdenv.isLinux,
+  jdks ? [jdk17 jdk8],
+  additionalLibs ? [],
+  additionalPrograms ? [],
+}: let
+  pollymcFinal = pollymc-unwrapped.override {
+    inherit msaClientID gamemodeSupport;
+  };
+in
+  symlinkJoin {
+    name = "pollymc-${pollymcFinal.version}";
+
+    paths = [pollymcFinal];
+
+    nativeBuildInputs = [
+      wrapQtAppsHook
+    ];
+
+    buildInputs =
+      [
+        qtbase
+        qtsvg
+      ]
+      ++ lib.optional (lib.versionAtLeast qtbase.version "6" && stdenv.isLinux) qtwayland;
+
+    postBuild = ''
+      wrapQtAppsHook
+    '';
+
+    qtWrapperArgs = let
+      runtimeLibs =
+        (with xorg; [
+          libX11
+          libXext
+          libXcursor
+          libXrandr
+          libXxf86vm
+        ])
+        ++ [
+          # lwjgl
+          libpulseaudio
+          libGL
+          glfw
+          openal
+          stdenv.cc.cc.lib
+
+          # oshi
+          udev
+        ]
+        ++ lib.optional gamemodeSupport gamemode.lib
+        ++ lib.optional textToSpeechSupport flite
+        ++ lib.optional controllerSupport libusb1
+        ++ additionalLibs;
+
+      runtimePrograms =
+        [
+          xorg.xrandr
+          mesa-demos # need glxinfo
+        ]
+        ++ additionalPrograms;
+    in
+      ["--prefix POLLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"]
+      ++ lib.optionals stdenv.isLinux [
+        "--set LD_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+        # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+        "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+      ];
+
+    inherit (pollymcFinal) meta;
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5da23acd9534..278b8ea826e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38216,6 +38216,18 @@ with pkgs;
 
   prismlauncher = qt6Packages.callPackage ../games/prismlauncher/wrapper.nix { };
 
+  pollymc-qt5-unwrapped = libsForQt5.callPackage ../games/pollymc {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
+
+  pollymc-qt5 = libsForQt5.callPackage ../games/pollymc/wrapper.nix { pollymc-unwrapped = pollymc-qt5-unwrapped; };
+
+  pollymc-unwrapped = qt6Packages.callPackage ../games/pollymc {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
+
+  pollymc = qt6Packages.callPackage ../games/pollymc/wrapper.nix { };
+
   pong3d = callPackage ../games/pong3d { };
 
   pokerth = libsForQt5.callPackage ../games/pokerth {
