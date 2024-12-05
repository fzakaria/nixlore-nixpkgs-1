From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] famistudio: migrate to by-name
Date: Thu, 05 Dec 2024 22:29:10 +0000
Message-ID: <362223.patch.cc29c6b74ca5@nixpkgs.nixlore.dev>
In-Reply-To: <362223@nixpkgs.nixlore.dev>
References: <362223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362223/commits/cc29c6b74ca50a82273189e3bd66dc4eca78f18b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b44f29245d180d7133cc45c510e566b6f89a27b4)
---
 .../audio/famistudio/build-native-wrapper.nix |  84 ---------
 .../applications/audio/famistudio/default.nix | 168 ------------------
 pkgs/applications/audio/famistudio/deps.nix   |   5 -
 pkgs/applications/audio/famistudio/update.sh  |  23 ---
 .../fa/famistudio/build-native-wrapper.nix    |  84 +++++++++
 pkgs/by-name/fa/famistudio/deps.nix           |   5 +
 pkgs/by-name/fa/famistudio/package.nix        | 168 ++++++++++++++++++
 pkgs/by-name/fa/famistudio/update.sh          |  23 +++
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 280 insertions(+), 282 deletions(-)
 delete mode 100644 pkgs/applications/audio/famistudio/build-native-wrapper.nix
 delete mode 100644 pkgs/applications/audio/famistudio/default.nix
 delete mode 100644 pkgs/applications/audio/famistudio/deps.nix
 delete mode 100755 pkgs/applications/audio/famistudio/update.sh
 create mode 100644 pkgs/by-name/fa/famistudio/build-native-wrapper.nix
 create mode 100644 pkgs/by-name/fa/famistudio/deps.nix
 create mode 100644 pkgs/by-name/fa/famistudio/package.nix
 create mode 100755 pkgs/by-name/fa/famistudio/update.sh

diff --git a/pkgs/applications/audio/famistudio/build-native-wrapper.nix b/pkgs/applications/audio/famistudio/build-native-wrapper.nix
deleted file mode 100644
index 6d986ff520d9..000000000000
--- a/pkgs/applications/audio/famistudio/build-native-wrapper.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  depname,
-  version,
-  src,
-  sourceRoot,
-  stdenv,
-  lib,
-  patches ? [ ],
-  extraPostPatch ? "",
-  buildInputs ? [ ],
-}:
-
-let
-  rebuildscriptName =
-    if stdenv.hostPlatform.isLinux then
-      "build_linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "build_macos"
-    else
-      throw "Don't know how to rebuild FamiStudio's vendored ${depname} for ${stdenv.hostPlatform.system}";
-in
-stdenv.mkDerivation {
-  pname = "famistudio-nativedep-${depname}";
-  inherit
-    version
-    src
-    sourceRoot
-    patches
-    buildInputs
-    ;
-
-  postPatch =
-    let
-      libnameBase = lib.optionalString stdenv.hostPlatform.isLinux "lib" + depname;
-    in
-    ''
-      # Use one name for build script, eases with patching
-      mv ${rebuildscriptName}.sh build.sh
-
-      # Scripts use hardcoded compilers and try to copy built libraries into FamiStudio's build tree
-      # Not all scripts use the same compiler, so don't fail on replacing that
-      substituteInPlace build.sh \
-        --replace-fail '../../FamiStudio/' "$out/lib/" \
-        --replace-quiet 'g++' "$CXX"
-
-      # Replacing gcc via sed, would break -static-libgcc otherwise
-      sed -i -e "s/^gcc/$CC/g" build.sh
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Darwin rebuild scripts try to make a universal2 dylib
-      # - build dylib for non-hostPlatform
-      # - copy built library into special directory for later packaging script
-      # - join two dylibs together into a universal2 dylib
-      # Remove everything we don't need
-      sed -ri \
-        -e '/-target ${if stdenv.hostPlatform.isx86_64 then "arm64" else "x86_64"}/d' \
-        -e '/..\/..\/Setup/d' \
-        build.sh
-
-      # Replace joining multi-arch dylibs with copying dylib for target arch
-      substituteInPlace build.sh \
-        --replace-fail 'lipo -create -output ${libnameBase}.dylib' 'cp ${libnameBase}_${
-          if stdenv.hostPlatform.isx86_64 then "x86_64" else "arm64"
-        }.dylib ${libnameBase}.dylib #'
-    ''
-    + extraPostPatch;
-
-  dontConfigure = true;
-  dontInstall = true; # rebuild script automatically installs
-
-  buildPhase = ''
-    runHook preBuild
-
-    mkdir -p $out/lib
-
-    # Delete all prebuilt libraries, make sure everything is rebuilt
-    find . -name '*.so' -or -name '*.dylib' -or -name '*.a' -delete
-
-    # When calling normally, an error won't cause derivation to fail
-    source ./build.sh
-
-    runHook postBuild
-  '';
-}
diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
deleted file mode 100644
index 3cc85abfa054..000000000000
--- a/pkgs/applications/audio/famistudio/default.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildDotnetModule,
-  dotnetCorePackages,
-  callPackage,
-  fetchFromGitHub,
-  ffmpeg,
-  glfw,
-  libglvnd,
-  libogg,
-  libvorbis,
-  openal,
-  portaudio,
-  rtmidi,
-}:
-
-let
-  csprojName =
-    if stdenv.hostPlatform.isLinux then
-      "FamiStudio.Linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "FamiStudio.Mac"
-    else
-      throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
-in
-buildDotnetModule rec {
-  pname = "famistudio";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "BleuBleu";
-    repo = "FamiStudio";
-    rev = "refs/tags/${version}";
-    hash = "sha256-WYy/6cWQg3Ayok/eAdnvlWAvdcuhy/sdlWOVvaYcPkc=";
-  };
-
-  postPatch =
-    let
-      libname = library: "${library}${stdenv.hostPlatform.extensions.sharedLibrary}";
-      buildNativeWrapper =
-        args:
-        callPackage ./build-native-wrapper.nix (
-          args
-          // {
-            inherit version src;
-            sourceRoot = "${src.name}/ThirdParty/${args.depname}";
-          }
-        );
-      nativeWrapperToReplaceFormat =
-        args:
-        let
-          libPrefix = lib.optionalString stdenv.hostPlatform.isLinux "lib";
-        in
-        {
-          package = buildNativeWrapper args;
-          expectedName = "${libPrefix}${args.depname}";
-          ourName = "${libPrefix}${args.depname}";
-        };
-      librariesToReplace =
-        [
-          # Unmodified native libraries that we can fully substitute
-          {
-            package = glfw;
-            expectedName = "libglfw";
-            ourName = "libglfw";
-          }
-          {
-            package = rtmidi;
-            expectedName = "librtmidi";
-            ourName = "librtmidi";
-          }
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
-          {
-            package = openal;
-            expectedName = "libopenal32";
-            ourName = "libopenal";
-          }
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          {
-            package = portaudio;
-            expectedName = "libportaudio.2";
-            ourName = "libportaudio.2";
-          }
-        ]
-        ++ [
-          # Native libraries, with extra code for the C# wrapping
-          (nativeWrapperToReplaceFormat { depname = "GifDec"; })
-          (nativeWrapperToReplaceFormat { depname = "NesSndEmu"; })
-          (nativeWrapperToReplaceFormat {
-            depname = "NotSoFatso";
-            extraPostPatch = ''
-              # C++17 does not allow register storage class specifier
-              substituteInPlace build.sh \
-                --replace-fail "$CXX" "$CXX -std=c++14"
-            '';
-          })
-          (nativeWrapperToReplaceFormat { depname = "ShineMp3"; })
-          (nativeWrapperToReplaceFormat { depname = "Stb"; })
-          (nativeWrapperToReplaceFormat {
-            depname = "Vorbis";
-            buildInputs = [
-              libogg
-              libvorbis
-            ];
-          })
-        ];
-      libraryReplaceArgs = lib.strings.concatMapStringsSep " " (
-        library:
-        "--replace-fail '${libname library.expectedName}' '${lib.getLib library.package}/lib/${libname library.ourName}'"
-      ) librariesToReplace;
-    in
-    ''
-      # Don't use any prebuilt libraries
-      rm FamiStudio/*.{dll,dylib,so*}
-
-      # Replace copying of vendored prebuilt native libraries with copying of our native libraries
-      substituteInPlace ${projectFile} ${libraryReplaceArgs}
-
-      # Un-hardcode target platform if set
-      sed -i -e '/PlatformTarget/d' ${projectFile}
-
-      # Don't require a special name to be preserved, our OpenAL isn't 32-bit
-      substituteInPlace FamiStudio/Source/AudioStreams/OpenALStream.cs \
-        --replace-fail 'libopenal32' 'libopenal'
-    '';
-
-  projectFile = "FamiStudio/${csprojName}.csproj";
-  nugetDeps = ./deps.nix;
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
-
-  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
-    libglvnd
-  ];
-
-  executables = [ "FamiStudio" ];
-
-  postInstall = ''
-    mkdir -p $out/share/famistudio
-    for datdir in Setup/Demo\ {Instruments,Songs}; do
-      cp -R "$datdir" $out/share/famistudio/
-    done
-  '';
-
-  postFixup = ''
-    # FFMpeg looked up from PATH
-    wrapProgram $out/bin/FamiStudio \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    homepage = "https://famistudio.org/";
-    description = "NES Music Editor";
-    longDescription = ''
-      FamiStudio is very simple music editor for the Nintendo Entertainment System
-      or Famicom. It is targeted at both chiptune artists and NES homebrewers.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.unix;
-    mainProgram = "FamiStudio";
-  };
-}
diff --git a/pkgs/applications/audio/famistudio/deps.nix b/pkgs/applications/audio/famistudio/deps.nix
deleted file mode 100644
index f3a17967e25c..000000000000
--- a/pkgs/applications/audio/famistudio/deps.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-# This file was automatically generated by passthru.fetch-deps.
-# Please dont edit it manually, your changes might get overwritten!
-
-{ fetchNuGet }: [
-]
diff --git a/pkgs/applications/audio/famistudio/update.sh b/pkgs/applications/audio/famistudio/update.sh
deleted file mode 100755
index 15657955c025..000000000000
--- a/pkgs/applications/audio/famistudio/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-set -eo pipefail
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-deps_file="$(realpath "./deps.nix")"
-
-new_version="$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    -s "https://api.github.com/repos/BleuBleu/FamiStudio/releases?per_page=1" | jq -r '.[0].tag_name')"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
-if [[ "$new_version" == "$old_version" ]]; then
-    echo "Up to date"
-    exit 0
-fi
-
-cd ../../../..
-
-if [[ "$1" != "--deps-only" ]]; then
-    update-source-version famistudio "$new_version"
-fi
-
-$(nix-build . -A famistudio.fetch-deps --no-out-link) "$deps_file"
diff --git a/pkgs/by-name/fa/famistudio/build-native-wrapper.nix b/pkgs/by-name/fa/famistudio/build-native-wrapper.nix
new file mode 100644
index 000000000000..6d986ff520d9
--- /dev/null
+++ b/pkgs/by-name/fa/famistudio/build-native-wrapper.nix
@@ -0,0 +1,84 @@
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
+}:
+
+let
+  rebuildscriptName =
+    if stdenv.hostPlatform.isLinux then
+      "build_linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "build_macos"
+    else
+      throw "Don't know how to rebuild FamiStudio's vendored ${depname} for ${stdenv.hostPlatform.system}";
+in
+stdenv.mkDerivation {
+  pname = "famistudio-nativedep-${depname}";
+  inherit
+    version
+    src
+    sourceRoot
+    patches
+    buildInputs
+    ;
+
+  postPatch =
+    let
+      libnameBase = lib.optionalString stdenv.hostPlatform.isLinux "lib" + depname;
+    in
+    ''
+      # Use one name for build script, eases with patching
+      mv ${rebuildscriptName}.sh build.sh
+
+      # Scripts use hardcoded compilers and try to copy built libraries into FamiStudio's build tree
+      # Not all scripts use the same compiler, so don't fail on replacing that
+      substituteInPlace build.sh \
+        --replace-fail '../../FamiStudio/' "$out/lib/" \
+        --replace-quiet 'g++' "$CXX"
+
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
+
+      # Replace joining multi-arch dylibs with copying dylib for target arch
+      substituteInPlace build.sh \
+        --replace-fail 'lipo -create -output ${libnameBase}.dylib' 'cp ${libnameBase}_${
+          if stdenv.hostPlatform.isx86_64 then "x86_64" else "arm64"
+        }.dylib ${libnameBase}.dylib #'
+    ''
+    + extraPostPatch;
+
+  dontConfigure = true;
+  dontInstall = true; # rebuild script automatically installs
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/lib
+
+    # Delete all prebuilt libraries, make sure everything is rebuilt
+    find . -name '*.so' -or -name '*.dylib' -or -name '*.a' -delete
+
+    # When calling normally, an error won't cause derivation to fail
+    source ./build.sh
+
+    runHook postBuild
+  '';
+}
diff --git a/pkgs/by-name/fa/famistudio/deps.nix b/pkgs/by-name/fa/famistudio/deps.nix
new file mode 100644
index 000000000000..f3a17967e25c
--- /dev/null
+++ b/pkgs/by-name/fa/famistudio/deps.nix
@@ -0,0 +1,5 @@
+# This file was automatically generated by passthru.fetch-deps.
+# Please dont edit it manually, your changes might get overwritten!
+
+{ fetchNuGet }: [
+]
diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
new file mode 100644
index 000000000000..3cc85abfa054
--- /dev/null
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -0,0 +1,168 @@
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
+}:
+
+let
+  csprojName =
+    if stdenv.hostPlatform.isLinux then
+      "FamiStudio.Linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "FamiStudio.Mac"
+    else
+      throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
+in
+buildDotnetModule rec {
+  pname = "famistudio";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "BleuBleu";
+    repo = "FamiStudio";
+    rev = "refs/tags/${version}";
+    hash = "sha256-WYy/6cWQg3Ayok/eAdnvlWAvdcuhy/sdlWOVvaYcPkc=";
+  };
+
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
+
+      # Replace copying of vendored prebuilt native libraries with copying of our native libraries
+      substituteInPlace ${projectFile} ${libraryReplaceArgs}
+
+      # Un-hardcode target platform if set
+      sed -i -e '/PlatformTarget/d' ${projectFile}
+
+      # Don't require a special name to be preserved, our OpenAL isn't 32-bit
+      substituteInPlace FamiStudio/Source/AudioStreams/OpenALStream.cs \
+        --replace-fail 'libopenal32' 'libopenal'
+    '';
+
+  projectFile = "FamiStudio/${csprojName}.csproj";
+  nugetDeps = ./deps.nix;
+  dotnet-sdk = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime = dotnetCorePackages.runtime_7_0;
+
+  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    libglvnd
+  ];
+
+  executables = [ "FamiStudio" ];
+
+  postInstall = ''
+    mkdir -p $out/share/famistudio
+    for datdir in Setup/Demo\ {Instruments,Songs}; do
+      cp -R "$datdir" $out/share/famistudio/
+    done
+  '';
+
+  postFixup = ''
+    # FFMpeg looked up from PATH
+    wrapProgram $out/bin/FamiStudio \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://famistudio.org/";
+    description = "NES Music Editor";
+    longDescription = ''
+      FamiStudio is very simple music editor for the Nintendo Entertainment System
+      or Famicom. It is targeted at both chiptune artists and NES homebrewers.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.unix;
+    mainProgram = "FamiStudio";
+  };
+}
diff --git a/pkgs/by-name/fa/famistudio/update.sh b/pkgs/by-name/fa/famistudio/update.sh
new file mode 100755
index 000000000000..15657955c025
--- /dev/null
+++ b/pkgs/by-name/fa/famistudio/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+set -eo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+deps_file="$(realpath "./deps.nix")"
+
+new_version="$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    -s "https://api.github.com/repos/BleuBleu/FamiStudio/releases?per_page=1" | jq -r '.[0].tag_name')"
+old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Up to date"
+    exit 0
+fi
+
+cd ../../../..
+
+if [[ "$1" != "--deps-only" ]]; then
+    update-source-version famistudio "$new_version"
+fi
+
+$(nix-build . -A famistudio.fetch-deps --no-out-link) "$deps_file"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58e9abc4eac..0a4baa033b54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13839,8 +13839,6 @@ with pkgs;
   evolution = callPackage ../applications/networking/mailreaders/evolution/evolution { };
   evolutionWithPlugins = callPackage ../applications/networking/mailreaders/evolution/evolution/wrapper.nix { plugins = [ evolution evolution-ews ]; };
 
-  famistudio = darwin.apple_sdk_11_0.callPackage ../applications/audio/famistudio { };
-
   fdr = libsForQt5.callPackage ../applications/science/programming/fdr { };
 
   fetchmail = callPackage ../applications/misc/fetchmail { };
