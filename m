From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] bespokesynth: Move to by-name
Date: Mon, 23 Dec 2024 23:04:33 +0000
Message-ID: <367767.patch.ebdf35c4363d@nixpkgs.nixlore.dev>
In-Reply-To: <367767@nixpkgs.nixlore.dev>
References: <367767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367767/commits/ebdf35c4363d50703b134d859ccf327b3dc7d031
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bespokesynth/default.nix            | 214 ------------------
 pkgs/by-name/be/bespokesynth/package.nix      | 197 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 197 insertions(+), 218 deletions(-)
 delete mode 100644 pkgs/applications/audio/bespokesynth/default.nix
 create mode 100644 pkgs/by-name/be/bespokesynth/package.nix

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
deleted file mode 100644
index 3bf68d11bd88..000000000000
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ /dev/null
@@ -1,214 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchzip,
-  gitUpdater,
-  cmake,
-  pkg-config,
-  ninja,
-  makeWrapper,
-  libjack2,
-  alsa-lib,
-  alsa-tools,
-  freetype,
-  jsoncpp,
-  libusb1,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXext,
-  libXcursor,
-  libXScrnSaver,
-  libGL,
-  libxcb,
-  xcbutil,
-  libxkbcommon,
-  xcbutilkeysyms,
-  xcb-util-cursor,
-  gtk3,
-  webkitgtk_4_0,
-  python3,
-  curl,
-  pcre,
-  mount,
-  zenity,
-  Accelerate,
-  Cocoa,
-  WebKit,
-  CoreServices,
-  CoreAudioKit,
-  IOBluetooth,
-  MetalKit,
-  # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
-  # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
-  # Read more in https://github.com/NixOS/nixpkgs/issues/145607
-  enableVST2 ? false,
-}:
-
-let
-  # equal to vst-sdk in ../oxefmsynth/default.nix
-  vst-sdk = stdenv.mkDerivation rec {
-    name = "vstsdk3610_11_06_2018_build_37";
-    src = fetchzip {
-      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
-      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
-    };
-    installPhase = ''
-      cp -r . $out
-    '';
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bespokesynth";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "BespokeSynth";
-    repo = "bespokesynth";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ad8wdLos3jM0gRMpcfRKeaiUxJsPGqWd/7XeDz87ToQ=";
-    fetchSubmodules = true;
-  };
-
-  # Linux builds are sandboxed properly, this always returns "localhost" there.
-  # Darwin builds doesn't have the same amount of sandboxing by default, and the builder's hostname is returned.
-  # In case this ever gets embedded into VersionInfoBld.cpp, hardcode it to the Linux value
-  postPatch = ''
-    substituteInPlace Source/cmake/versiontools.cmake \
-      --replace-fail 'cmake_host_system_information(RESULT BESPOKE_BUILD_FQDN QUERY FQDN)' 'set(BESPOKE_BUILD_FQDN "localhost")'
-  '';
-
-  cmakeBuildType = "Release";
-
-  cmakeFlags =
-    [
-      (lib.cmakeBool "BESPOKE_SYSTEM_PYBIND11" true)
-      (lib.cmakeBool "BESPOKE_SYSTEM_JSONCPP" true)
-    ]
-    ++ lib.optionals enableVST2 [
-      (lib.cmakeFeature "BESPOKE_VST2_SDK_LOCATION" "${vst-sdk}/VST2_SDK")
-    ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    python3 # interpreter
-    makeWrapper
-    cmake
-    pkg-config
-    ninja
-  ];
-
-  buildInputs =
-    [
-      jsoncpp
-      # library & headers
-      (python3.withPackages (
-        ps: with ps; [
-          pybind11
-        ]
-      ))
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
-      libX11
-      libXrandr
-      libXinerama
-      libXext
-      libXcursor
-      libXScrnSaver
-      curl
-      gtk3
-      webkitgtk_4_0
-      freetype
-      libGL
-      libusb1
-      alsa-lib
-      libjack2
-      zenity
-      alsa-tools
-      libxcb
-      xcbutil
-      libxkbcommon
-      xcbutilkeysyms
-      xcb-util-cursor
-      pcre
-      mount
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Accelerate
-      Cocoa
-      WebKit
-      CoreServices
-      CoreAudioKit
-      IOBluetooth
-      MetalKit
-    ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-    # Fails to find fp.h on its own
-    "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/"
-  ]);
-
-  postInstall =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/{Applications,bin}
-        mv Source/BespokeSynth_artefacts/${finalAttrs.cmakeBuildType}/BespokeSynth.app $out/Applications/
-        # Symlinking confuses the resource finding about the actual location of the binary
-        # Resources are looked up relative to the executed file's location
-        makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
-      ''
-    else
-      ''
-        # Ensure zenity is available, or it won't be able to open new files.
-        # Ensure the python used for compilation is the same as the python used at run-time.
-        # jedi is also required for auto-completion.
-        # These X11 libs get dlopen'd, they cause visual bugs when unavailable.
-        wrapProgram $out/bin/BespokeSynth \
-          --prefix PATH : '${
-            lib.makeBinPath [
-              zenity
-              (python3.withPackages (ps: with ps; [ jedi ]))
-            ]
-          }'
-      '';
-
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${
-    lib.makeLibraryPath ([
-      libX11
-      libXrandr
-      libXinerama
-      libXext
-      libXcursor
-      libXScrnSaver
-    ])
-  }";
-
-  dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Software modular synth with controllers support, scripting and VST";
-    homepage = "https://www.bespokesynth.com/";
-    license =
-      with lib.licenses;
-      [
-        gpl3Plus
-      ]
-      ++ lib.optional enableVST2 unfree;
-    maintainers = with lib.maintainers; [
-      astro
-      tobiasBora
-      OPNA2608
-      PowerUser64
-    ];
-    mainProgram = "BespokeSynth";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
new file mode 100644
index 000000000000..f2bf3a98d339
--- /dev/null
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -0,0 +1,197 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchzip,
+  gitUpdater,
+  apple-sdk_11,
+  cmake,
+  pkg-config,
+  ninja,
+  makeWrapper,
+  libjack2,
+  alsa-lib,
+  alsa-tools,
+  freetype,
+  jsoncpp,
+  libusb1,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXext,
+  libXcursor,
+  libXScrnSaver,
+  libGL,
+  libxcb,
+  xcbutil,
+  libxkbcommon,
+  xcbutilkeysyms,
+  xcb-util-cursor,
+  gtk3,
+  webkitgtk_4_0,
+  python3,
+  curl,
+  pcre,
+  mount,
+  zenity,
+  # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
+  # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
+  # Read more in https://github.com/NixOS/nixpkgs/issues/145607
+  enableVST2 ? false,
+}:
+
+let
+  # equal to vst-sdk in ../oxefmsynth/default.nix
+  vst-sdk = stdenv.mkDerivation rec {
+    name = "vstsdk3610_11_06_2018_build_37";
+    src = fetchzip {
+      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
+      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
+    };
+    installPhase = ''
+      cp -r . $out
+    '';
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bespokesynth";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "BespokeSynth";
+    repo = "bespokesynth";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ad8wdLos3jM0gRMpcfRKeaiUxJsPGqWd/7XeDz87ToQ=";
+    fetchSubmodules = true;
+  };
+
+  # Linux builds are sandboxed properly, this always returns "localhost" there.
+  # Darwin builds doesn't have the same amount of sandboxing by default, and the builder's hostname is returned.
+  # In case this ever gets embedded into VersionInfoBld.cpp, hardcode it to the Linux value
+  postPatch = ''
+    substituteInPlace Source/cmake/versiontools.cmake \
+      --replace-fail 'cmake_host_system_information(RESULT BESPOKE_BUILD_FQDN QUERY FQDN)' 'set(BESPOKE_BUILD_FQDN "localhost")'
+  '';
+
+  cmakeBuildType = "Release";
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BESPOKE_SYSTEM_PYBIND11" true)
+      (lib.cmakeBool "BESPOKE_SYSTEM_JSONCPP" true)
+    ]
+    ++ lib.optionals enableVST2 [
+      (lib.cmakeFeature "BESPOKE_VST2_SDK_LOCATION" "${vst-sdk}/VST2_SDK")
+    ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    python3 # interpreter
+    makeWrapper
+    cmake
+    pkg-config
+    ninja
+  ];
+
+  buildInputs =
+    [
+      jsoncpp
+      # library & headers
+      (python3.withPackages (
+        ps: with ps; [
+          pybind11
+        ]
+      ))
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
+      libX11
+      libXrandr
+      libXinerama
+      libXext
+      libXcursor
+      libXScrnSaver
+      curl
+      gtk3
+      webkitgtk_4_0
+      freetype
+      libGL
+      libusb1
+      alsa-lib
+      libjack2
+      zenity
+      alsa-tools
+      libxcb
+      xcbutil
+      libxkbcommon
+      xcbutilkeysyms
+      xcb-util-cursor
+      pcre
+      mount
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+    ];
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/{Applications,bin}
+        mv Source/BespokeSynth_artefacts/${finalAttrs.cmakeBuildType}/BespokeSynth.app $out/Applications/
+        # Symlinking confuses the resource finding about the actual location of the binary
+        # Resources are looked up relative to the executed file's location
+        makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
+      ''
+    else
+      ''
+        # Ensure zenity is available, or it won't be able to open new files.
+        # Ensure the python used for compilation is the same as the python used at run-time.
+        # jedi is also required for auto-completion.
+        # These X11 libs get dlopen'd, they cause visual bugs when unavailable.
+        wrapProgram $out/bin/BespokeSynth \
+          --prefix PATH : '${
+            lib.makeBinPath [
+              zenity
+              (python3.withPackages (ps: with ps; [ jedi ]))
+            ]
+          }'
+      '';
+
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${
+    lib.makeLibraryPath ([
+      libX11
+      libXrandr
+      libXinerama
+      libXext
+      libXcursor
+      libXScrnSaver
+    ])
+  }";
+
+  dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Software modular synth with controllers support, scripting and VST";
+    homepage = "https://www.bespokesynth.com/";
+    license =
+      with lib.licenses;
+      [
+        gpl3Plus
+      ]
+      ++ lib.optional enableVST2 unfree;
+    maintainers = with lib.maintainers; [
+      astro
+      tobiasBora
+      OPNA2608
+      PowerUser64
+    ];
+    mainProgram = "BespokeSynth";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7057e2550531..106e18c484cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13213,10 +13213,6 @@ with pkgs;
 
   barrier = libsForQt5.callPackage ../applications/misc/barrier { };
 
-  bespokesynth = darwin.apple_sdk_11_0.callPackage ../applications/audio/bespokesynth {
-    inherit (darwin.apple_sdk_11_0.frameworks) Accelerate Cocoa WebKit CoreServices CoreAudioKit IOBluetooth MetalKit;
-  };
-
   bespokesynth-with-vst2 = bespokesynth.override {
     enableVST2 = true;
   };
