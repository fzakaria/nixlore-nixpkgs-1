From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cava: move to by-name
Date: Thu, 24 Oct 2024 02:50:42 +0000
Message-ID: <350822.patch.1dfebceb6e98@nixpkgs.nixlore.dev>
In-Reply-To: <350822@nixpkgs.nixlore.dev>
References: <350822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350822/commits/1dfebceb6e98e46cd24052f71207d66bc2e3ed82
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 80 ------------------------
 pkgs/by-name/ca/cava/package.nix         | 80 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/audio/cava/default.nix
 create mode 100644 pkgs/by-name/ca/cava/package.nix

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
deleted file mode 100644
index 7f09e13c9d17..000000000000
--- a/pkgs/applications/audio/cava/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoconf-archive,
-  alsa-lib,
-  fftw,
-  iniparser,
-  libGL,
-  libpulseaudio,
-  libtool,
-  ncurses,
-  pipewire,
-  pkgconf,
-  portaudio,
-  SDL2,
-  versionCheckHook,
-  withSDL2 ? false,
-  withPipewire ? stdenv.hostPlatform.isLinux,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cava";
-  version = "0.10.2";
-
-  src = fetchFromGitHub {
-    owner = "karlstav";
-    repo = "cava";
-    rev = version;
-    hash = "sha256-y6RslsU/zmr0Ai/rnr73N3OtjuBcWa3JCwh9P5GkNss=";
-  };
-
-  buildInputs =
-    [
-      fftw
-      iniparser
-      libpulseaudio
-      libtool
-      ncurses
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      portaudio
-    ]
-    ++ lib.optionals withSDL2 [
-      libGL
-      SDL2
-    ]
-    ++ lib.optionals withPipewire [
-      pipewire
-    ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkgconf
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgramArg = "-v";
-
-  preAutoreconf = ''
-    echo ${version} > version
-  '';
-
-  meta = with lib; {
-    description = "Console-based Audio Visualizer for Alsa";
-    homepage = "https://github.com/karlstav/cava";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      offline
-      mirrexagon
-    ];
-    platforms = platforms.unix;
-    mainProgram = "cava";
-  };
-}
diff --git a/pkgs/by-name/ca/cava/package.nix b/pkgs/by-name/ca/cava/package.nix
new file mode 100644
index 000000000000..7f09e13c9d17
--- /dev/null
+++ b/pkgs/by-name/ca/cava/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  alsa-lib,
+  fftw,
+  iniparser,
+  libGL,
+  libpulseaudio,
+  libtool,
+  ncurses,
+  pipewire,
+  pkgconf,
+  portaudio,
+  SDL2,
+  versionCheckHook,
+  withSDL2 ? false,
+  withPipewire ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cava";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "karlstav";
+    repo = "cava";
+    rev = version;
+    hash = "sha256-y6RslsU/zmr0Ai/rnr73N3OtjuBcWa3JCwh9P5GkNss=";
+  };
+
+  buildInputs =
+    [
+      fftw
+      iniparser
+      libpulseaudio
+      libtool
+      ncurses
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      portaudio
+    ]
+    ++ lib.optionals withSDL2 [
+      libGL
+      SDL2
+    ]
+    ++ lib.optionals withPipewire [
+      pipewire
+    ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkgconf
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-v";
+
+  preAutoreconf = ''
+    echo ${version} > version
+  '';
+
+  meta = with lib; {
+    description = "Console-based Audio Visualizer for Alsa";
+    homepage = "https://github.com/karlstav/cava";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      offline
+      mirrexagon
+    ];
+    platforms = platforms.unix;
+    mainProgram = "cava";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b68d1d177ca..76d7a62e6b8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28400,8 +28400,6 @@ with pkgs;
 
   catt = callPackage ../applications/video/catt { };
 
-  cava = callPackage ../applications/audio/cava { };
-
   cb2bib = libsForQt5.callPackage ../applications/office/cb2bib { };
 
   cbatticon = callPackage ../applications/misc/cbatticon { };
