From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dexed: Modernise, nixfmt
Date: Thu, 28 Nov 2024 11:07:40 +0000
Message-ID: <359815.patch.9abdb0d4b88a@nixpkgs.nixlore.dev>
In-Reply-To: <359815@nixpkgs.nixlore.dev>
References: <359815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359815/commits/9abdb0d4b88af61b97fae715ab5a0cd905851515
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ffa98835d06b9f52a405c6dc48c924a7ce34c04)
---
 pkgs/applications/audio/dexed/default.nix | 148 ++++++++++++----------
 1 file changed, 82 insertions(+), 66 deletions(-)

diff --git a/pkgs/applications/audio/dexed/default.nix b/pkgs/applications/audio/dexed/default.nix
index 81ee3e11e60e..0e2479517cfe 100644
--- a/pkgs/applications/audio/dexed/default.nix
+++ b/pkgs/applications/audio/dexed/default.nix
@@ -1,43 +1,46 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, gitUpdater
-, cmake
-, pkg-config
-, libX11
-, libXrandr
-, libXinerama
-, libXext
-, libXcursor
-, freetype
-, alsa-lib
-, libjack2
-, apple-sdk_11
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
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dexed";
   version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "asb2m10";
     repo = "dexed";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-mXr1KGzA+DF2dEgAJE4lpnefPqO8pqfnKa43vyjSJgU=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
+  postPatch =
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
 
-    substituteInPlace Source/CMakeLists.txt \
-      --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace Source/CMakeLists.txt \
+        --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
+    ''
     # LTO needs special setup on Linux
-    substituteInPlace Source/CMakeLists.txt \
-      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
-  '';
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace Source/CMakeLists.txt \
+        --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
+    '';
 
   strictDeps = true;
 
@@ -46,18 +49,18 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    libX11
-    libXext
-    libXcursor
-    libXinerama
-    libXrandr
-    freetype
-    alsa-lib
-    libjack2
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
-  ];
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
 
   # JUCE insists on only dlopen'ing these
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString [
@@ -69,40 +72,53 @@ stdenv.mkDerivation rec {
     "-ljack"
   ]);
 
-  installPhase = let
-    vst3Dir = if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/VST3" else "$out/lib/vst3";
-    # this one's a guess, don't know where ppl have agreed to put them yet
-    clapDir = if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/CLAP" else "$out/lib/clap";
-    auDir = "$out/Library/Audio/Plug-Ins/Components";
-  in ''
-    runHook preInstall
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
 
-  '' + (if stdenv.hostPlatform.isDarwin then ''
-    mkdir -p $out/{Applications,bin}
-    mv Source/Dexed_artefacts/Release/Standalone/Dexed.app $out/Applications/
-    ln -s $out/{Applications/Dexed.app/Contents/MacOS,bin}/Dexed
-  '' else ''
-    install -Dm755 {Source/Dexed_artefacts/Release/Standalone,$out/bin}/Dexed
-  '') + ''
-    mkdir -p ${vst3Dir} ${clapDir}
-    mv Source/Dexed_artefacts/Release/VST3/* ${vst3Dir}
-    mv Source/Dexed_artefacts/Release/CLAP/* ${clapDir}
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p ${auDir}
-    mv Source/Dexed_artefacts/Release/AU/* ${auDir}
-  '' + ''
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
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = with lib; {
+  meta = {
     description = "DX7 FM multi platform/multi format plugin";
     mainProgram = "Dexed";
     homepage = "https://asb2m10.github.io/dexed";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ OPNA2608 ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
   };
-}
+})
