From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] famistudio: nixfmt
Date: Thu, 05 Dec 2024 22:29:09 +0000
Message-ID: <362223.patch.4cd763a2560c@nixpkgs.nixlore.dev>
In-Reply-To: <362223@nixpkgs.nixlore.dev>
References: <362223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362223/commits/4cd763a2560c71d0322cfc7f393ae781b471e117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a67591e4a88d9974aa384f57a290a6dbc395d7ec)
---
 .../audio/famistudio/build-native-wrapper.nix |  97 ++++++----
 .../applications/audio/famistudio/default.nix | 177 +++++++++++-------
 2 files changed, 166 insertions(+), 108 deletions(-)

diff --git a/pkgs/applications/audio/famistudio/build-native-wrapper.nix b/pkgs/applications/audio/famistudio/build-native-wrapper.nix
index ddee5bf5712d..6d986ff520d9 100644
--- a/pkgs/applications/audio/famistudio/build-native-wrapper.nix
+++ b/pkgs/applications/audio/famistudio/build-native-wrapper.nix
@@ -1,54 +1,69 @@
-{ depname
-, version
-, src
-, sourceRoot
-, stdenv
-, lib
-, patches ? []
-, extraPostPatch ? ""
-, buildInputs ? []
+{
+  depname,
+  version,
+  src,
+  sourceRoot,
+  stdenv,
+  lib,
+  patches ? [ ],
+  extraPostPatch ? "",
+  buildInputs ? [ ],
 }:
 
 let
-  rebuildscriptName = if stdenv.hostPlatform.isLinux then
-    "build_linux"
-  else if stdenv.hostPlatform.isDarwin then
-    "build_macos"
-  else throw "Don't know how to rebuild FamiStudio's vendored ${depname} for ${stdenv.hostPlatform.system}";
+  rebuildscriptName =
+    if stdenv.hostPlatform.isLinux then
+      "build_linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "build_macos"
+    else
+      throw "Don't know how to rebuild FamiStudio's vendored ${depname} for ${stdenv.hostPlatform.system}";
 in
 stdenv.mkDerivation {
   pname = "famistudio-nativedep-${depname}";
-  inherit version src sourceRoot patches buildInputs;
+  inherit
+    version
+    src
+    sourceRoot
+    patches
+    buildInputs
+    ;
 
-  postPatch = let
-    libnameBase = lib.optionalString stdenv.hostPlatform.isLinux "lib" + depname;
-  in ''
-    # Use one name for build script, eases with patching
-    mv ${rebuildscriptName}.sh build.sh
+  postPatch =
+    let
+      libnameBase = lib.optionalString stdenv.hostPlatform.isLinux "lib" + depname;
+    in
+    ''
+      # Use one name for build script, eases with patching
+      mv ${rebuildscriptName}.sh build.sh
 
-    # Scripts use hardcoded compilers and try to copy built libraries into FamiStudio's build tree
-    # Not all scripts use the same compiler, so don't fail on replacing that
-    substituteInPlace build.sh \
-      --replace-fail '../../FamiStudio/' "$out/lib/" \
-      --replace-quiet 'g++' "$CXX"
+      # Scripts use hardcoded compilers and try to copy built libraries into FamiStudio's build tree
+      # Not all scripts use the same compiler, so don't fail on replacing that
+      substituteInPlace build.sh \
+        --replace-fail '../../FamiStudio/' "$out/lib/" \
+        --replace-quiet 'g++' "$CXX"
 
-    # Replacing gcc via sed, would break -static-libgcc otherwise
-    sed -i -e "s/^gcc/$CC/g" build.sh
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Darwin rebuild scripts try to make a universal2 dylib
-    # - build dylib for non-hostPlatform
-    # - copy built library into special directory for later packaging script
-    # - join two dylibs together into a universal2 dylib
-    # Remove everything we don't need
-    sed -ri \
-      -e '/-target ${if stdenv.hostPlatform.isx86_64 then "arm64" else "x86_64"}/d' \
-      -e '/..\/..\/Setup/d' \
-      build.sh
+      # Replacing gcc via sed, would break -static-libgcc otherwise
+      sed -i -e "s/^gcc/$CC/g" build.sh
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Darwin rebuild scripts try to make a universal2 dylib
+      # - build dylib for non-hostPlatform
+      # - copy built library into special directory for later packaging script
+      # - join two dylibs together into a universal2 dylib
+      # Remove everything we don't need
+      sed -ri \
+        -e '/-target ${if stdenv.hostPlatform.isx86_64 then "arm64" else "x86_64"}/d' \
+        -e '/..\/..\/Setup/d' \
+        build.sh
 
-    # Replace joining multi-arch dylibs with copying dylib for target arch
-    substituteInPlace build.sh \
-      --replace-fail 'lipo -create -output ${libnameBase}.dylib' 'cp ${libnameBase}_${if stdenv.hostPlatform.isx86_64 then "x86_64" else "arm64"}.dylib ${libnameBase}.dylib #'
-  '' + extraPostPatch;
+      # Replace joining multi-arch dylibs with copying dylib for target arch
+      substituteInPlace build.sh \
+        --replace-fail 'lipo -create -output ${libnameBase}.dylib' 'cp ${libnameBase}_${
+          if stdenv.hostPlatform.isx86_64 then "x86_64" else "arm64"
+        }.dylib ${libnameBase}.dylib #'
+    ''
+    + extraPostPatch;
 
   dontConfigure = true;
   dontInstall = true; # rebuild script automatically installs
diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
index 4e13d1aa0a5f..3cc85abfa054 100644
--- a/pkgs/applications/audio/famistudio/default.nix
+++ b/pkgs/applications/audio/famistudio/default.nix
@@ -1,25 +1,28 @@
-{ stdenv
-, lib
-, buildDotnetModule
-, dotnetCorePackages
-, callPackage
-, fetchFromGitHub
-, ffmpeg
-, glfw
-, libglvnd
-, libogg
-, libvorbis
-, openal
-, portaudio
-, rtmidi
+{
+  stdenv,
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  callPackage,
+  fetchFromGitHub,
+  ffmpeg,
+  glfw,
+  libglvnd,
+  libogg,
+  libvorbis,
+  openal,
+  portaudio,
+  rtmidi,
 }:
 
 let
-  csprojName = if stdenv.hostPlatform.isLinux then
-    "FamiStudio.Linux"
-  else if stdenv.hostPlatform.isDarwin then
-    "FamiStudio.Mac"
-  else throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
+  csprojName =
+    if stdenv.hostPlatform.isLinux then
+      "FamiStudio.Linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "FamiStudio.Mac"
+    else
+      throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
 in
 buildDotnetModule rec {
   pname = "famistudio";
@@ -32,57 +35,97 @@ buildDotnetModule rec {
     hash = "sha256-WYy/6cWQg3Ayok/eAdnvlWAvdcuhy/sdlWOVvaYcPkc=";
   };
 
-  postPatch = let
-    libname = library: "${library}${stdenv.hostPlatform.extensions.sharedLibrary}";
-    buildNativeWrapper = args: callPackage ./build-native-wrapper.nix (args // {
-      inherit version src;
-      sourceRoot = "${src.name}/ThirdParty/${args.depname}";
-    });
-    nativeWrapperToReplaceFormat = args: let
-      libPrefix = lib.optionalString stdenv.hostPlatform.isLinux "lib";
-    in {
-      package = buildNativeWrapper args;
-      expectedName = "${libPrefix}${args.depname}";
-      ourName = "${libPrefix}${args.depname}";
-    };
-    librariesToReplace = [
-      # Unmodified native libraries that we can fully substitute
-      { package = glfw; expectedName = "libglfw"; ourName = "libglfw"; }
-      { package = rtmidi; expectedName = "librtmidi"; ourName = "librtmidi"; }
-    ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-      { package = openal; expectedName = "libopenal32"; ourName = "libopenal"; }
-    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      { package = portaudio; expectedName = "libportaudio.2"; ourName = "libportaudio.2"; }
-    ] ++ [
-      # Native libraries, with extra code for the C# wrapping
-      (nativeWrapperToReplaceFormat { depname = "GifDec"; })
-      (nativeWrapperToReplaceFormat { depname = "NesSndEmu"; })
-      (nativeWrapperToReplaceFormat { depname = "NotSoFatso"; extraPostPatch = ''
-        # C++17 does not allow register storage class specifier
-        substituteInPlace build.sh \
-          --replace-fail "$CXX" "$CXX -std=c++14"
-      ''; })
-      (nativeWrapperToReplaceFormat { depname = "ShineMp3"; })
-      (nativeWrapperToReplaceFormat { depname = "Stb"; })
-      (nativeWrapperToReplaceFormat { depname = "Vorbis"; buildInputs = [ libogg libvorbis ]; })
-    ];
-    libraryReplaceArgs = lib.strings.concatMapStringsSep " "
-      (library: "--replace-fail '${libname library.expectedName}' '${lib.getLib library.package}/lib/${libname library.ourName}'")
-      librariesToReplace;
-  in ''
-    # Don't use any prebuilt libraries
-    rm FamiStudio/*.{dll,dylib,so*}
+  postPatch =
+    let
+      libname = library: "${library}${stdenv.hostPlatform.extensions.sharedLibrary}";
+      buildNativeWrapper =
+        args:
+        callPackage ./build-native-wrapper.nix (
+          args
+          // {
+            inherit version src;
+            sourceRoot = "${src.name}/ThirdParty/${args.depname}";
+          }
+        );
+      nativeWrapperToReplaceFormat =
+        args:
+        let
+          libPrefix = lib.optionalString stdenv.hostPlatform.isLinux "lib";
+        in
+        {
+          package = buildNativeWrapper args;
+          expectedName = "${libPrefix}${args.depname}";
+          ourName = "${libPrefix}${args.depname}";
+        };
+      librariesToReplace =
+        [
+          # Unmodified native libraries that we can fully substitute
+          {
+            package = glfw;
+            expectedName = "libglfw";
+            ourName = "libglfw";
+          }
+          {
+            package = rtmidi;
+            expectedName = "librtmidi";
+            ourName = "librtmidi";
+          }
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          {
+            package = openal;
+            expectedName = "libopenal32";
+            ourName = "libopenal";
+          }
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          {
+            package = portaudio;
+            expectedName = "libportaudio.2";
+            ourName = "libportaudio.2";
+          }
+        ]
+        ++ [
+          # Native libraries, with extra code for the C# wrapping
+          (nativeWrapperToReplaceFormat { depname = "GifDec"; })
+          (nativeWrapperToReplaceFormat { depname = "NesSndEmu"; })
+          (nativeWrapperToReplaceFormat {
+            depname = "NotSoFatso";
+            extraPostPatch = ''
+              # C++17 does not allow register storage class specifier
+              substituteInPlace build.sh \
+                --replace-fail "$CXX" "$CXX -std=c++14"
+            '';
+          })
+          (nativeWrapperToReplaceFormat { depname = "ShineMp3"; })
+          (nativeWrapperToReplaceFormat { depname = "Stb"; })
+          (nativeWrapperToReplaceFormat {
+            depname = "Vorbis";
+            buildInputs = [
+              libogg
+              libvorbis
+            ];
+          })
+        ];
+      libraryReplaceArgs = lib.strings.concatMapStringsSep " " (
+        library:
+        "--replace-fail '${libname library.expectedName}' '${lib.getLib library.package}/lib/${libname library.ourName}'"
+      ) librariesToReplace;
+    in
+    ''
+      # Don't use any prebuilt libraries
+      rm FamiStudio/*.{dll,dylib,so*}
 
-    # Replace copying of vendored prebuilt native libraries with copying of our native libraries
-    substituteInPlace ${projectFile} ${libraryReplaceArgs}
+      # Replace copying of vendored prebuilt native libraries with copying of our native libraries
+      substituteInPlace ${projectFile} ${libraryReplaceArgs}
 
-    # Un-hardcode target platform if set
-    sed -i -e '/PlatformTarget/d' ${projectFile}
+      # Un-hardcode target platform if set
+      sed -i -e '/PlatformTarget/d' ${projectFile}
 
-    # Don't require a special name to be preserved, our OpenAL isn't 32-bit
-    substituteInPlace FamiStudio/Source/AudioStreams/OpenALStream.cs \
-      --replace-fail 'libopenal32' 'libopenal'
-  '';
+      # Don't require a special name to be preserved, our OpenAL isn't 32-bit
+      substituteInPlace FamiStudio/Source/AudioStreams/OpenALStream.cs \
+        --replace-fail 'libopenal32' 'libopenal'
+    '';
 
   projectFile = "FamiStudio/${csprojName}.csproj";
   nugetDeps = ./deps.nix;
