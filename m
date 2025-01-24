From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-voc: init at 1.1.0
Date: Fri, 24 Jan 2025 23:32:42 +0000
Message-ID: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
In-Reply-To: <376541@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541/commits/fb69658726484bdf8848cbf3155001204cd3c17c
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-voc/package.nix | 156 +++++++++++++++++++++++
 1 file changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-voc/package.nix

diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
new file mode 100644
index 000000000000..575db6c8b834
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -0,0 +1,156 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  copyDesktopItems,
+  makeDesktopItem,
+  libX11,
+  libXcomposite,
+  libXcursor,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  libXdmcp,
+  libXext,
+  xvfb,
+  freetype,
+  fontconfig,
+  expat,
+  libGL,
+  libjack2,
+  curl,
+  ninja,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  # Disable VST building by default, since its unfree
+  enableVST2 ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "socalabs-voc";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "Voc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aGlazHjZrO5r8OhL7wkMEIDnOW4gXcSZgqzNS+iZ12M=";
+    fetchSubmodules = true;
+    preFetch = ''
+      # can't clone using ssh
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "socalabs-voc";
+      desktopName = "Socalabs Voc";
+      comment = "Socalabs Wacky Vocal Synth Plugin (Standalone)";
+      icon = "Voc";
+      exec = "Voc";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    cmake
+    pkg-config
+    copyDesktopItems
+    ninja
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libX11
+    libXcomposite
+    libXcursor
+    libXinerama
+    libXrandr
+    libXtst
+    libXdmcp
+    libXext
+    xvfb
+    libGL
+    libjack2
+    freetype
+    fontconfig
+    expat
+    curl
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
+    "--preset ninja-gcc"
+  ];
+
+  # This is needed because otherwise g++ will complain about
+  # "FORTIFY_SOURCE" needing to be ran with optimizations
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-O2"
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+    --replace-fail 'FORMATS Standalone VST VST3 AU LV2' 'FORMATS Standalone ${lib.optionalString enableVST2 "VST"} VST3 LV2'
+  '';
+
+  strictDeps = true;
+
+  preBuild = ''
+    cd ../Builds/ninja-gcc
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3 $out/lib/lv2 $out/bin
+
+    ${lib.optionalString enableVST2 ''
+      mkdir -p $out/lib/vst
+      cp -r Voc_artefacts/Release/VST/libVoc.so $out/lib/vst
+    ''}
+
+    cp -r Voc_artefacts/Release/LV2/Voc.lv2 $out/lib/lv2
+    cp -r Voc_artefacts/Release/VST3/Voc.vst3 $out/lib/vst3
+
+    install -Dm555 Voc_artefacts/Release/Standalone/Voc $out/bin
+
+    install -Dm444 $src/plugin/Resources/logo.png $out/share/pixmaps/Voc.png
+
+    runHook postInstall
+  '';
+
+  NIX_LDFLAGS = (
+    toString [
+      "-lX11"
+      "-lXext"
+      "-lXcomposite"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+      "-lXtst"
+      "-lXdmcp"
+    ]
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Socalabs Wacky Vocal Synthesizer Plugin";
+    homepage = "https://socalabs.com/synths/voc-vocal-synth/";
+    mainProgram = "Voc";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.lgpl21 ] ++ lib.optional enableVST2 lib.licenses.unfree;
+    maintainers = [ lib.maintainers.l1npengtul ];
+  };
+})
