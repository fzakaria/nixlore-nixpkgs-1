From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-rp2a03: init at 1.1.0
Date: Fri, 24 Jan 2025 23:07:42 +0000
Message-ID: <376535.patch.717b6f327ae5@nixpkgs.nixlore.dev>
In-Reply-To: <376535@nixpkgs.nixlore.dev>
References: <376535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376535/commits/717b6f327ae5f6b04348dd003e9e38f966fb8a60
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-rp2a03/package.nix | 141 ++++++++++++++++++++
 1 file changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-rp2a03/package.nix

diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
new file mode 100644
index 000000000000..64b38d9c86f0
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -0,0 +1,141 @@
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
+  # Disable VST building by default, since its unfree
+  enableVST2 ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "socalabs-rp2a03";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "RP2A03";
+    rev = "dd90863aed05afe110a5302b5eff4b5144f28d4c";
+    hash = "sha256-arEM6mq2oJATj87pyPZ+ZNlLd3kL//BNO5y2SFf+nSo=";
+    fetchSubmodules = true;
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "socalabs-rp2a03";
+      desktopName = "Socalabs RP2A03";
+      comment = "Socalabs NES Ricoh 2A03 Emulation Plugin (Standalone)";
+      icon = "RP2A03";
+      exec = "RP2A03";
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
+      cp -r RP2A03_artefacts/Release/VST/libRP2A03.so $out/lib/vst
+    ''}
+
+    cp -r RP2A03_artefacts/Release/LV2/RP2A03.lv2 $out/lib/lv2
+    cp -r RP2A03_artefacts/Release/VST3/RP2A03.vst3 $out/lib/vst3
+
+    install -Dm555 RP2A03_artefacts/Release/Standalone/RP2A03 $out/bin
+
+    install -Dm444 $src/plugin/Resources/logo.png $out/share/pixmaps/RP2A03.png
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
+  meta = {
+    description = "Socalabs NES Ricoh 2A03 Emulation Plugin";
+    homepage = "https://socalabs.com/synths/rp2a03/";
+    mainProgram = "RP2A03";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.lgpl21 ] ++ lib.optional enableVST2 lib.licenses.unfree;
+    maintainers = [ lib.maintainers.l1npengtul ];
+  };
+})
