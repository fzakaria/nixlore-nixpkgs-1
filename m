From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {mumble,mumble_overlay,murmur}: refactor
Date: Tue, 13 Aug 2024 17:25:47 +0000
Message-ID: <334442.patch.f4e8e749da5d@nixpkgs.nixlore.dev>
In-Reply-To: <334442@nixpkgs.nixlore.dev>
References: <334442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334442/commits/f4e8e749da5d067674592202535eb74aba67e2bc
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mumble/default.nix             | 114 -----------------
 .../networking/mumble/overlay.nix             |  30 -----
 pkgs/by-name/mu/mumble/package.nix            | 119 ++++++++++++++++++
 pkgs/by-name/mu/mumble_overlay/package.nix    |  38 ++++++
 pkgs/by-name/mu/murmur/package.nix            |  73 +++++++++++
 pkgs/top-level/all-packages.nix               |  11 +-
 6 files changed, 235 insertions(+), 150 deletions(-)
 delete mode 100644 pkgs/applications/networking/mumble/default.nix
 delete mode 100644 pkgs/applications/networking/mumble/overlay.nix
 create mode 100644 pkgs/by-name/mu/mumble/package.nix
 create mode 100644 pkgs/by-name/mu/mumble_overlay/package.nix
 create mode 100644 pkgs/by-name/mu/murmur/package.nix

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
deleted file mode 100644
index f33ef641abf2..000000000000
--- a/pkgs/applications/networking/mumble/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, pkg-config, qt5, cmake
-, avahi, boost, libopus, libsndfile, protobuf, speex, libcap
-, alsa-lib, python3
-, rnnoise
-, nixosTests
-, poco
-, flac
-, libogg
-, libvorbis
-, iceSupport ? true, zeroc-ice
-, jackSupport ? false, libjack2
-, pipewireSupport ? true, pipewire
-, pulseSupport ? true, libpulseaudio
-, speechdSupport ? false, speechd-minimal
-}:
-
-let
-  generic = overrides: source: stdenv.mkDerivation (source // overrides // {
-    pname = overrides.type;
-    version = source.version;
-
-    nativeBuildInputs = [ cmake pkg-config python3 qt5.wrapQtAppsHook qt5.qttools ]
-      ++ (overrides.nativeBuildInputs or [ ]);
-
-    buildInputs = [ avahi boost poco protobuf ]
-      ++ (overrides.buildInputs or [ ]);
-
-    cmakeFlags = [
-      "-D g15=OFF"
-      "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
-    ] ++ (overrides.configureFlags or [ ]);
-
-    preConfigure = ''
-       patchShebangs scripts
-    '';
-
-    passthru.tests.connectivity = nixosTests.mumble;
-
-    meta = with lib; {
-      description = "Low-latency, high quality voice chat software";
-      mainProgram = "mumble-server";
-      homepage = "https://mumble.info";
-      license = licenses.bsd3;
-      maintainers = with maintainers; [ felixsinger lilacious ];
-      platforms = platforms.linux;
-    };
-  });
-
-  client = source: generic {
-    type = "mumble";
-
-    nativeBuildInputs = [ qt5.qttools ];
-    buildInputs = [ flac libogg libopus libsndfile libvorbis qt5.qtsvg rnnoise speex ]
-      ++ lib.optional (!jackSupport) alsa-lib
-      ++ lib.optional jackSupport libjack2
-      ++ lib.optional speechdSupport speechd-minimal
-      ++ lib.optional pulseSupport libpulseaudio
-      ++ lib.optional pipewireSupport pipewire;
-
-    configureFlags = [
-      "-D server=OFF"
-      "-D bundled-celt=ON"
-      "-D bundled-opus=OFF"
-      "-D bundled-speex=OFF"
-      "-D bundle-qt-translations=OFF"
-      "-D update=OFF"
-      "-D overlay-xcompile=OFF"
-      "-D oss=OFF"
-      "-D warnings-as-errors=OFF" # conversion error workaround
-    ] ++ lib.optional (!speechdSupport) "-D speechd=OFF"
-      ++ lib.optional (!pulseSupport) "-D pulseaudio=OFF"
-      ++ lib.optional (!pipewireSupport) "-D pipewire=OFF"
-      ++ lib.optional jackSupport "-D alsa=OFF -D jackaudio=ON";
-
-    env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd-minimal}/include/speech-dispatcher";
-
-    postFixup = ''
-      wrapProgram $out/bin/mumble \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath (lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire)}"
-    '';
-  } source;
-
-  server = source: generic {
-    type = "murmur";
-
-    configureFlags = [
-      "-D client=OFF"
-    ] ++ lib.optional (!iceSupport) "-D ice=OFF"
-      ++ lib.optionals iceSupport [
-        "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
-        "-D CMAKE_PREFIX_PATH=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
-        "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
-      ];
-
-    buildInputs = [ libcap ]
-      ++ lib.optional iceSupport zeroc-ice;
-  } source;
-
-  source = rec {
-    version = "1.5.634";
-
-    # Needs submodules
-    src = fetchFromGitHub {
-      owner = "mumble-voip";
-      repo = "mumble";
-      rev = "v${version}";
-      hash = "sha256-d9XmXHq264rTT80zphYcKLxS+AyUhjb19D3DuBJvMI4=";
-      fetchSubmodules = true;
-    };
-  };
-in {
-  mumble  = client source;
-  murmur  = server source;
-}
diff --git a/pkgs/applications/networking/mumble/overlay.nix b/pkgs/applications/networking/mumble/overlay.nix
deleted file mode 100644
index 40c0d3e4c3ea..000000000000
--- a/pkgs/applications/networking/mumble/overlay.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, lib, which, file, mumble, mumble_i686
-}:
-
-let
-  binPath = lib.makeBinPath [ which file ];
-in stdenv.mkDerivation {
-  pname = "mumble-overlay";
-  version = mumble.version;
-
-  inherit (mumble) src;
-  patches = mumble.patches or [];
-
-  installPhase = ''
-    mkdir -p $out/lib
-    ln -s ${mumble}/lib/libmumble.so.1 $out/lib/
-
-    ${lib.optionalString (mumble_i686 != null) ''
-      mkdir -p $out/lib32
-      ln -s ${mumble_i686}/lib/libmumble.so.1 $out/lib32/
-    ''}
-
-    install -Dm755 auxiliary_files/run_scripts/mumble-overlay.in $out/bin/mumble-overlay
-    sed -i "s,/usr/lib,$out/lib,g" $out/bin/mumble-overlay
-    sed -i '2iPATH="${binPath}:$PATH"' $out/bin/mumble-overlay
-  '';
-
-  meta = {
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
new file mode 100644
index 000000000000..95e439d2e1b2
--- /dev/null
+++ b/pkgs/by-name/mu/mumble/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  alsa-lib,
+  avahi,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  flac,
+  libjack2,
+  libogg,
+  libopus,
+  libpulseaudio,
+  libsndfile,
+  libvorbis,
+  nixosTests,
+  pipewire,
+  pkg-config,
+  poco,
+  protobuf,
+  python3,
+  qt5,
+  rnnoise,
+  speechd,
+  speex,
+  stdenv,
+  jackSupport ? false,
+  pipewireSupport ? true,
+  pulseSupport ? true,
+  speechdSupport ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mumble";
+  version = "1.5.634";
+
+  src = fetchFromGitHub {
+    owner = "mumble-voip";
+    repo = "mumble";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-d9XmXHq264rTT80zphYcKLxS+AyUhjb19D3DuBJvMI4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    qt5.wrapQtAppsHook
+    qt5.qttools
+  ];
+
+  buildInputs =
+    [
+      avahi
+      boost
+      flac
+      libogg
+      libopus
+      libsndfile
+      libvorbis
+      poco
+      protobuf
+      qt5.qtsvg
+      rnnoise
+      speex
+    ]
+    ++ lib.optional (!jackSupport) alsa-lib
+    ++ lib.optional jackSupport libjack2
+    ++ lib.optional speechdSupport speechd
+    ++ lib.optional pulseSupport libpulseaudio
+    ++ lib.optional pipewireSupport pipewire;
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd}/include/speech-dispatcher";
+
+  cmakeFlags =
+    [
+      "-D g15=OFF"
+      "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+      "-D server=OFF"
+      "-D bundled-celt=ON"
+      "-D bundled-opus=OFF"
+      "-D bundled-speex=OFF"
+      "-D bundle-qt-translations=OFF"
+      "-D update=OFF"
+      "-D overlay-xcompile=OFF"
+      "-D oss=OFF"
+      "-D warnings-as-errors=OFF" # conversion error workaround
+    ]
+    ++ lib.optional (!speechdSupport) "-D speechd=OFF"
+    ++ lib.optional (!pulseSupport) "-D pulseaudio=OFF"
+    ++ lib.optional (!pipewireSupport) "-D pipewire=OFF"
+    ++ lib.optional jackSupport "-D alsa=OFF -D jackaudio=ON";
+
+  preConfigure = ''
+    patchShebangs scripts
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/mumble \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire
+        )
+      }"
+  '';
+
+  passthru.tests.connectivity = nixosTests.mumble;
+
+  meta = {
+    description = "Low-latency, high quality voice chat software";
+    homepage = "https://mumble.info";
+    license = lib.licenses.bsd3;
+    mainProgram = "mumble";
+    maintainers = with lib.maintainers; [
+      felixsinger
+      lilacious
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/mu/mumble_overlay/package.nix b/pkgs/by-name/mu/mumble_overlay/package.nix
new file mode 100644
index 000000000000..74c64c47602e
--- /dev/null
+++ b/pkgs/by-name/mu/mumble_overlay/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  file,
+  mumble,
+  mumble_i686,
+  stdenv,
+  which,
+}:
+
+let
+  binPath = lib.makeBinPath [
+    which
+    file
+  ];
+in
+stdenv.mkDerivation {
+  inherit (mumble) src version;
+  pname = "mumble-overlay";
+  patches = mumble.patches or [ ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    ln -s ${mumble}/lib/libmumble.so.1 $out/lib/
+
+    ${lib.optionalString (mumble_i686 != null) ''
+      mkdir -p $out/lib32
+      ln -s ${mumble_i686}/lib/libmumble.so.1 $out/lib32/
+    ''}
+
+    install -Dm755 auxiliary_files/run_scripts/mumble-overlay.in $out/bin/mumble-overlay
+    sed -i "s,/usr/lib,$out/lib,g" $out/bin/mumble-overlay
+    sed -i '2iPATH="${binPath}:$PATH"' $out/bin/mumble-overlay
+  '';
+
+  meta = {
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/mu/murmur/package.nix b/pkgs/by-name/mu/murmur/package.nix
new file mode 100644
index 000000000000..f3b553930b3a
--- /dev/null
+++ b/pkgs/by-name/mu/murmur/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  avahi,
+  boost,
+  cmake,
+  mumble,
+  libcap,
+  nixosTests,
+  pkg-config,
+  poco,
+  protobuf,
+  python3,
+  qt5,
+  stdenv,
+  zeroc-ice,
+  iceSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit (mumble) version src;
+  pname = "murmur";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    avahi
+    boost
+    libcap
+    poco
+    protobuf
+  ] ++ lib.optional iceSupport zeroc-ice;
+
+  cmakeFlags =
+    [
+      "-D g15=OFF"
+      "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+      "-D client=OFF"
+    ]
+    ++ (
+      if iceSupport then
+        [
+          "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
+          "-D CMAKE_PREFIX_PATH=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
+          "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
+        ]
+      else
+        [ "-D ice=OFF" ]
+    );
+
+  preConfigure = ''
+    patchShebangs scripts
+  '';
+
+  passthru.tests.connectivity = nixosTests.mumble;
+
+  meta = {
+    description = "Low-latency, high quality voice chat software";
+    homepage = "https://mumble.info";
+    license = lib.licenses.bsd3;
+    mainProgram = "mumble-server";
+    maintainers = with lib.maintainers; [
+      felixsinger
+      lilacious
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac8a7d3cce8b..038b24aa66f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32200,19 +32200,18 @@ with pkgs;
 
   multimon-ng = callPackage ../applications/radio/multimon-ng { };
 
-  murmur = (callPackages ../applications/networking/mumble {
+  murmur = callPackage ../by-name/mu/murmur/package.nix {
       avahi = avahi-compat;
-      pulseSupport = config.pulseaudio or false;
       iceSupport = config.murmur.iceSupport or true;
-    }).murmur;
+    };
 
-  mumble = (callPackages ../applications/networking/mumble {
+  mumble = callPackage ../by-name/mu/mumble/package.nix {
       avahi = avahi-compat;
       jackSupport = config.mumble.jackSupport or false;
       speechdSupport = config.mumble.speechdSupport or false;
-    }).mumble;
+    };
 
-  mumble_overlay = callPackage ../applications/networking/mumble/overlay.nix {
+  mumble_overlay = callPackage ../by-name/mu/mumble_overlay/package.nix {
     mumble_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
       then pkgsi686Linux.mumble
       else null;
