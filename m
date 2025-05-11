From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adlplug: move to by-name
Date: Sun, 11 May 2025 00:28:30 +0000
Message-ID: <406015.patch.bd44edb8f3d8@nixpkgs.nixlore.dev>
In-Reply-To: <406015@nixpkgs.nixlore.dev>
References: <406015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406015/commits/bd44edb8f3d806fb792140b2040d647448257bec
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/adlplug/default.nix | 111 --------------------
 pkgs/by-name/ad/adlplug/package.nix         | 111 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   1 -
 3 files changed, 111 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/audio/adlplug/default.nix
 create mode 100644 pkgs/by-name/ad/adlplug/package.nix

diff --git a/pkgs/applications/audio/adlplug/default.nix b/pkgs/applications/audio/adlplug/default.nix
deleted file mode 100644
index 16fb9beb6825..000000000000
--- a/pkgs/applications/audio/adlplug/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  fmt,
-  liblo,
-  alsa-lib,
-  freetype,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXext,
-  libXcursor,
-
-  # Enabling JACK requires a JACK server at runtime, no fallback mechanism
-  withJack ? false,
-  libjack2,
-
-  type ? "ADL",
-}:
-
-assert lib.assertOneOf "type" type [
-  "ADL"
-  "OPN"
-];
-let
-  chip =
-    {
-      ADL = "OPL3";
-      OPN = "OPN2";
-    }
-    .${type};
-  mainProgram = "${type}plug";
-in
-stdenv.mkDerivation {
-  pname = "${lib.strings.toLower type}plug";
-  version = "unstable-2021-12-17";
-
-  src = fetchFromGitHub {
-    owner = "jpcima";
-    repo = "ADLplug";
-    rev = "a488abedf1783c61cb4f0caa689f1b01bf9aa17d";
-    fetchSubmodules = true;
-    sha256 = "1a5zw0rglqgc5wq1n0s5bxx7y59dsg6qy02236fakl34bvbk60yz";
-  };
-
-  cmakeFlags = [
-    (lib.cmakeFeature "ADLplug_CHIP" chip)
-    (lib.cmakeBool "ADLplug_USE_SYSTEM_FMT" true)
-    (lib.cmakeBool "ADLplug_Jack" withJack)
-  ];
-
-  NIX_LDFLAGS = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      # Framework that JUCE needs which don't get linked properly
-      "-framework CoreAudioKit"
-      "-framework QuartzCore"
-      "-framework AudioToolbox"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # JUCE dlopen's these at runtime
-      "-lX11"
-      "-lXext"
-      "-lXcursor"
-      "-lXinerama"
-      "-lXrandr"
-    ]
-  );
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      fmt
-      liblo
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      freetype
-      libX11
-      libXrandr
-      libXinerama
-      libXext
-      libXcursor
-    ]
-    ++ lib.optionals withJack [ libjack2 ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/{Applications,Library/Audio/Plug-Ins/{VST,Components}}
-
-    mv $out/bin/${mainProgram}.app $out/Applications/
-    ln -s $out/{Applications/${mainProgram}.app/Contents/MacOS,bin}/${mainProgram}
-
-    mv vst2/${mainProgram}.vst $out/Library/Audio/Plug-Ins/VST/
-    mv au/${mainProgram}.component $out/Library/Audio/Plug-Ins/Components/
-  '';
-
-  meta = {
-    inherit mainProgram;
-    description = "${chip} FM Chip Synthesizer";
-    homepage = "https://github.com/jpcima/ADLplug";
-    license = lib.licenses.boost;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-}
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
new file mode 100644
index 000000000000..16fb9beb6825
--- /dev/null
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fmt,
+  liblo,
+  alsa-lib,
+  freetype,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXext,
+  libXcursor,
+
+  # Enabling JACK requires a JACK server at runtime, no fallback mechanism
+  withJack ? false,
+  libjack2,
+
+  type ? "ADL",
+}:
+
+assert lib.assertOneOf "type" type [
+  "ADL"
+  "OPN"
+];
+let
+  chip =
+    {
+      ADL = "OPL3";
+      OPN = "OPN2";
+    }
+    .${type};
+  mainProgram = "${type}plug";
+in
+stdenv.mkDerivation {
+  pname = "${lib.strings.toLower type}plug";
+  version = "unstable-2021-12-17";
+
+  src = fetchFromGitHub {
+    owner = "jpcima";
+    repo = "ADLplug";
+    rev = "a488abedf1783c61cb4f0caa689f1b01bf9aa17d";
+    fetchSubmodules = true;
+    sha256 = "1a5zw0rglqgc5wq1n0s5bxx7y59dsg6qy02236fakl34bvbk60yz";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ADLplug_CHIP" chip)
+    (lib.cmakeBool "ADLplug_USE_SYSTEM_FMT" true)
+    (lib.cmakeBool "ADLplug_Jack" withJack)
+  ];
+
+  NIX_LDFLAGS = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # Framework that JUCE needs which don't get linked properly
+      "-framework CoreAudioKit"
+      "-framework QuartzCore"
+      "-framework AudioToolbox"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # JUCE dlopen's these at runtime
+      "-lX11"
+      "-lXext"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+    ]
+  );
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      fmt
+      liblo
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      freetype
+      libX11
+      libXrandr
+      libXinerama
+      libXext
+      libXcursor
+    ]
+    ++ lib.optionals withJack [ libjack2 ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,Library/Audio/Plug-Ins/{VST,Components}}
+
+    mv $out/bin/${mainProgram}.app $out/Applications/
+    ln -s $out/{Applications/${mainProgram}.app/Contents/MacOS,bin}/${mainProgram}
+
+    mv vst2/${mainProgram}.vst $out/Library/Audio/Plug-Ins/VST/
+    mv au/${mainProgram}.component $out/Library/Audio/Plug-Ins/Components/
+  '';
+
+  meta = {
+    inherit mainProgram;
+    description = "${chip} FM Chip Synthesizer";
+    homepage = "https://github.com/jpcima/ADLplug";
+    license = lib.licenses.boost;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 848da322ddbe..889d36b819e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1011,7 +1011,6 @@ with pkgs;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
-  adlplug = callPackage ../applications/audio/adlplug {};
   opnplug = adlplug.override { type = "OPN"; };
 
   akkoma = callPackage ../by-name/ak/akkoma/package.nix {
