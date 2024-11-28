From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dexed: Move to pkgs/by-name
Date: Thu, 28 Nov 2024 11:07:41 +0000
Message-ID: <359815.patch.abd7b92c5759@nixpkgs.nixlore.dev>
In-Reply-To: <359815@nixpkgs.nixlore.dev>
References: <359815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359815/commits/abd7b92c5759a83216e76f6c43d791f1ed39df12
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbc630fc15b1efa9e78e0c77542efb45ae63eb88)
---
 pkgs/applications/audio/dexed/default.nix | 124 ----------------------
 pkgs/by-name/de/dexed/package.nix         | 124 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 124 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/applications/audio/dexed/default.nix
 create mode 100644 pkgs/by-name/de/dexed/package.nix

diff --git a/pkgs/applications/audio/dexed/default.nix b/pkgs/applications/audio/dexed/default.nix
deleted file mode 100644
index 0e2479517cfe..000000000000
--- a/pkgs/applications/audio/dexed/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  cmake,
-  pkg-config,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXext,
-  libXcursor,
-  freetype,
-  alsa-lib,
-  libjack2,
-  apple-sdk_11,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dexed";
-  version = "0.9.8";
-
-  src = fetchFromGitHub {
-    owner = "asb2m10";
-    repo = "dexed";
-    rev = "refs/tags/v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-mXr1KGzA+DF2dEgAJE4lpnefPqO8pqfnKa43vyjSJgU=";
-  };
-
-  postPatch =
-    ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
-
-      substituteInPlace Source/CMakeLists.txt \
-        --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
-    ''
-    # LTO needs special setup on Linux
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace Source/CMakeLists.txt \
-        --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
-    '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      libX11
-      libXext
-      libXcursor
-      libXinerama
-      libXrandr
-      freetype
-      alsa-lib
-      libjack2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
-
-  # JUCE insists on only dlopen'ing these
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString [
-    "-lX11"
-    "-lXext"
-    "-lXcursor"
-    "-lXinerama"
-    "-lXrandr"
-    "-ljack"
-  ]);
-
-  installPhase =
-    let
-      vst3Dir =
-        if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/VST3" else "$out/lib/vst3";
-      # this one's a guess, don't know where ppl have agreed to put them yet
-      clapDir =
-        if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/CLAP" else "$out/lib/clap";
-      auDir = "$out/Library/Audio/Plug-Ins/Components";
-    in
-    ''
-      runHook preInstall
-
-    ''
-    + (
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          mkdir -p $out/{Applications,bin}
-          mv Source/Dexed_artefacts/Release/Standalone/Dexed.app $out/Applications/
-          ln -s $out/{Applications/Dexed.app/Contents/MacOS,bin}/Dexed
-        ''
-      else
-        ''
-          install -Dm755 {Source/Dexed_artefacts/Release/Standalone,$out/bin}/Dexed
-        ''
-    )
-    + ''
-      mkdir -p ${vst3Dir} ${clapDir}
-      mv Source/Dexed_artefacts/Release/VST3/* ${vst3Dir}
-      mv Source/Dexed_artefacts/Release/CLAP/* ${clapDir}
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p ${auDir}
-      mv Source/Dexed_artefacts/Release/AU/* ${auDir}
-    ''
-    + ''
-
-      runHook postInstall
-    '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "DX7 FM multi platform/multi format plugin";
-    mainProgram = "Dexed";
-    homepage = "https://asb2m10.github.io/dexed";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-})
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
new file mode 100644
index 000000000000..0e2479517cfe
--- /dev/null
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -0,0 +1,124 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  pkg-config,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXext,
+  libXcursor,
+  freetype,
+  alsa-lib,
+  libjack2,
+  apple-sdk_11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dexed";
+  version = "0.9.8";
+
+  src = fetchFromGitHub {
+    owner = "asb2m10";
+    repo = "dexed";
+    rev = "refs/tags/v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-mXr1KGzA+DF2dEgAJE4lpnefPqO8pqfnKa43vyjSJgU=";
+  };
+
+  postPatch =
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
+
+      substituteInPlace Source/CMakeLists.txt \
+        --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
+    ''
+    # LTO needs special setup on Linux
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace Source/CMakeLists.txt \
+        --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libXext
+      libXcursor
+      libXinerama
+      libXrandr
+      freetype
+      alsa-lib
+      libjack2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+
+  # JUCE insists on only dlopen'ing these
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString [
+    "-lX11"
+    "-lXext"
+    "-lXcursor"
+    "-lXinerama"
+    "-lXrandr"
+    "-ljack"
+  ]);
+
+  installPhase =
+    let
+      vst3Dir =
+        if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/VST3" else "$out/lib/vst3";
+      # this one's a guess, don't know where ppl have agreed to put them yet
+      clapDir =
+        if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/CLAP" else "$out/lib/clap";
+      auDir = "$out/Library/Audio/Plug-Ins/Components";
+    in
+    ''
+      runHook preInstall
+
+    ''
+    + (
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir -p $out/{Applications,bin}
+          mv Source/Dexed_artefacts/Release/Standalone/Dexed.app $out/Applications/
+          ln -s $out/{Applications/Dexed.app/Contents/MacOS,bin}/Dexed
+        ''
+      else
+        ''
+          install -Dm755 {Source/Dexed_artefacts/Release/Standalone,$out/bin}/Dexed
+        ''
+    )
+    + ''
+      mkdir -p ${vst3Dir} ${clapDir}
+      mv Source/Dexed_artefacts/Release/VST3/* ${vst3Dir}
+      mv Source/Dexed_artefacts/Release/CLAP/* ${clapDir}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p ${auDir}
+      mv Source/Dexed_artefacts/Release/AU/* ${auDir}
+    ''
+    + ''
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "DX7 FM multi platform/multi format plugin";
+    mainProgram = "Dexed";
+    homepage = "https://asb2m10.github.io/dexed";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c99a0cb4293..cb3824c85cb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13762,8 +13762,6 @@ with pkgs;
 
   droopy = python3Packages.callPackage ../applications/networking/droopy { };
 
-  dexed = callPackage ../applications/audio/dexed { };
-
   dwl = callPackage ../by-name/dw/dwl/package.nix {
     wlroots = wlroots_0_18;
   };
