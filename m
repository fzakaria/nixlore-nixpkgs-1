From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gqrx: move to by-name
Date: Thu, 26 Jun 2025 19:02:36 +0000
Message-ID: <420317.patch.a10bca57bb2e@nixpkgs.nixlore.dev>
In-Reply-To: <420317@nixpkgs.nixlore.dev>
References: <420317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420317/commits/a10bca57bb2e8146513de8cf09e8ca4092f39c0d
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gqrx/default.nix | 114 -----------------------
 pkgs/by-name/gq/gqrx/package.nix         | 111 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   5 +-
 3 files changed, 113 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/applications/radio/gqrx/default.nix
 create mode 100644 pkgs/by-name/gq/gqrx/package.nix

diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
deleted file mode 100644
index 61e77bba6824..000000000000
--- a/pkgs/applications/radio/gqrx/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  cmake,
-  desktopToDarwinBundle,
-  pkg-config,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  gnuradioMinimal,
-  thrift,
-  mpir,
-  fftwFloat,
-  alsa-lib,
-  libjack2,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-  # drivers (optional):
-  rtl-sdr,
-  hackrf,
-  stdenv,
-  pulseaudioSupport ? !stdenv.hostPlatform.isDarwin,
-  libpulseaudio,
-  portaudioSupport ? stdenv.hostPlatform.isDarwin,
-  portaudio,
-}:
-
-assert pulseaudioSupport -> libpulseaudio != null;
-assert portaudioSupport -> portaudio != null;
-# audio backends are mutually exclusive
-assert !(pulseaudioSupport && portaudioSupport);
-
-gnuradioMinimal.pkgs.mkDerivation rec {
-  pname = "gqrx";
-  version = "2.17.7";
-
-  src = fetchFromGitHub {
-    owner = "gqrx-sdr";
-    repo = "gqrx";
-    rev = "v${version}";
-    hash = "sha256-uvKIxppnNkQge0QE5d1rw0qKo1fT8jwJPTiHilYaT28=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
-
-  buildInputs =
-    [
-      gnuradioMinimal.unwrapped.logLib
-      mpir
-      fftwFloat
-      libjack2
-      gnuradioMinimal.unwrapped.boost
-      qtbase
-      qtsvg
-      gnuradioMinimal.pkgs.osmosdr
-      rtl-sdr
-      hackrf
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      qtwayland
-    ]
-    ++ lib.optionals (gnuradioMinimal.hasFeature "gr-ctrlport") [
-      thrift
-      gnuradioMinimal.unwrapped.python.pkgs.thrift
-    ]
-    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
-    ++ lib.optionals portaudioSupport [ portaudio ];
-
-  cmakeFlags =
-    let
-      audioBackend =
-        if pulseaudioSupport then
-          "Pulseaudio"
-        else if portaudioSupport then
-          "Portaudio"
-        else
-          "Gr-audio";
-    in
-    [
-      "-D${if stdenv.hostPlatform.isDarwin then "OSX" else "LINUX"}_AUDIO_BACKEND=${audioBackend}"
-    ];
-
-  # Prevent double-wrapping, inject wrapper args manually instead.
-  dontWrapGApps = true;
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "Software defined radio (SDR) receiver";
-    mainProgram = "gqrx";
-    longDescription = ''
-      Gqrx is a software defined radio receiver powered by GNU Radio and the Qt
-      GUI toolkit. It can process I/Q data from many types of input devices,
-      including Funcube Dongle Pro/Pro+, rtl-sdr, HackRF, and Universal
-      Software Radio Peripheral (USRP) devices.
-    '';
-    homepage = "https://gqrx.dk/";
-    # Some of the code comes from the Cutesdr project, with a BSD license, but
-    # it's currently unknown which version of the BSD license that is.
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [
-      bjornfor
-      fpletz
-    ];
-  };
-}
diff --git a/pkgs/by-name/gq/gqrx/package.nix b/pkgs/by-name/gq/gqrx/package.nix
new file mode 100644
index 000000000000..1db90ede113f
--- /dev/null
+++ b/pkgs/by-name/gq/gqrx/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  desktopToDarwinBundle,
+  pkg-config,
+  qt6Packages,
+  gnuradioMinimal,
+  thrift,
+  mpir,
+  fftwFloat,
+  alsa-lib,
+  libjack2,
+  wrapGAppsHook3,
+  # drivers (optional):
+  rtl-sdr,
+  hackrf,
+  stdenv,
+  pulseaudioSupport ? !stdenv.hostPlatform.isDarwin,
+  libpulseaudio,
+  portaudioSupport ? stdenv.hostPlatform.isDarwin,
+  portaudio,
+}:
+
+assert pulseaudioSupport -> libpulseaudio != null;
+assert portaudioSupport -> portaudio != null;
+# audio backends are mutually exclusive
+assert !(pulseaudioSupport && portaudioSupport);
+
+gnuradioMinimal.pkgs.mkDerivation rec {
+  pname = "gqrx";
+  version = "2.17.7";
+
+  src = fetchFromGitHub {
+    owner = "gqrx-sdr";
+    repo = "gqrx";
+    rev = "v${version}";
+    hash = "sha256-uvKIxppnNkQge0QE5d1rw0qKo1fT8jwJPTiHilYaT28=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+    wrapGAppsHook3
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  buildInputs =
+    [
+      gnuradioMinimal.unwrapped.logLib
+      mpir
+      fftwFloat
+      libjack2
+      gnuradioMinimal.unwrapped.boost
+      qt6Packages.qtbase
+      qt6Packages.qtsvg
+      gnuradioMinimal.pkgs.osmosdr
+      rtl-sdr
+      hackrf
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      qt6Packages.qtwayland
+    ]
+    ++ lib.optionals (gnuradioMinimal.hasFeature "gr-ctrlport") [
+      thrift
+      gnuradioMinimal.unwrapped.python.pkgs.thrift
+    ]
+    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
+    ++ lib.optionals portaudioSupport [ portaudio ];
+
+  cmakeFlags =
+    let
+      audioBackend =
+        if pulseaudioSupport then
+          "Pulseaudio"
+        else if portaudioSupport then
+          "Portaudio"
+        else
+          "Gr-audio";
+    in
+    [
+      "-D${if stdenv.hostPlatform.isDarwin then "OSX" else "LINUX"}_AUDIO_BACKEND=${audioBackend}"
+    ];
+
+  # Prevent double-wrapping, inject wrapper args manually instead.
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "Software defined radio (SDR) receiver";
+    mainProgram = "gqrx";
+    longDescription = ''
+      Gqrx is a software defined radio receiver powered by GNU Radio and the Qt
+      GUI toolkit. It can process I/Q data from many types of input devices,
+      including Funcube Dongle Pro/Pro+, rtl-sdr, HackRF, and Universal
+      Software Radio Peripheral (USRP) devices.
+    '';
+    homepage = "https://gqrx.dk/";
+    # Some of the code comes from the Cutesdr project, with a BSD license, but
+    # it's currently unknown which version of the BSD license that is.
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [
+      bjornfor
+      fpletz
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..9321f27159b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12222,12 +12222,11 @@ with pkgs;
 
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
-  gqrx = qt6Packages.callPackage ../applications/radio/gqrx { };
-  gqrx-portaudio = qt6Packages.callPackage ../applications/radio/gqrx {
+  gqrx-portaudio = gqrx.override {
     portaudioSupport = true;
     pulseaudioSupport = false;
   };
-  gqrx-gr-audio = qt6Packages.callPackage ../applications/radio/gqrx {
+  gqrx-gr-audio = gqrx.override {
     portaudioSupport = false;
     pulseaudioSupport = false;
   };
