From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nzportable: refactor and use writableDirWrapper
Date: Tue, 19 Nov 2024 08:50:02 +0000
Message-ID: <357199.patch.c25dd0f3eefe@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/c25dd0f3eefe5d6be81f0149971b1b036d09e080
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable/fteqw.nix   | 176 ------------------
 pkgs/by-name/nz/nzportable/package.nix | 243 +++++++++++++++++++------
 pkgs/by-name/nz/nzportable/update.nix  |   2 +-
 3 files changed, 193 insertions(+), 228 deletions(-)
 delete mode 100644 pkgs/by-name/nz/nzportable/fteqw.nix

diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
deleted file mode 100644
index 459873c24b81..000000000000
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  ninja,
-  pkg-config,
-  makeWrapper,
-  zip,
-  gettext,
-
-  libpng,
-  zlib,
-  gnutls,
-  libGL,
-  xorg,
-  alsa-lib,
-  libjpeg,
-  libogg,
-  libvorbis,
-  libopus,
-  dbus,
-  fontconfig,
-  SDL2,
-  bullet,
-  openexr,
-  sqlite,
-  addDriverRunpath,
-
-  enableEGL ? true,
-  libglvnd,
-
-  enableVulkan ? true,
-  vulkan-headers,
-  vulkan-loader,
-
-  enableWayland ? true,
-  wayland,
-  libxkbcommon,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nzp-fteqw";
-  version = "0-unstable-2024-09-11-20-07-31";
-
-  src = fetchFromGitHub {
-    owner = "nzp-team";
-    repo = "fteqw";
-    rev = "593345a7f03245fc45580ac252857e5db5105033";
-    hash = "sha256-ANDHh4PKh8fAvbBiiW47l1XeGOCes0Sg595+65NFG6w=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    makeWrapper
-    pkg-config
-    zip
-    gettext
-  ];
-
-  buildInputs =
-    [
-      libGL
-      xorg.libX11
-      xorg.libXrandr
-      xorg.libXcursor
-      xorg.libXScrnSaver
-      dbus
-      fontconfig
-      libjpeg
-      libpng
-      alsa-lib
-      libogg
-      libvorbis
-      libopus
-      SDL2
-      gnutls
-      zlib
-      bullet
-    ]
-    ++ lib.optional enableEGL libglvnd
-    ++ lib.optionals enableWayland [
-      wayland
-      libxkbcommon
-    ]
-    ++ lib.optional enableVulkan vulkan-headers;
-
-  cmakeFlags = [
-    (lib.cmakeFeature "FTE_BUILD_CONFIG" "${finalAttrs.src}/engine/common/config_nzportable.h")
-    # Disable optional tools - only keep FTEQCC
-    (lib.cmakeBool "FTE_TOOL_IQM" false)
-    (lib.cmakeBool "FTE_TOOL_IMAGE" false)
-    (lib.cmakeBool "FTE_TOOL_QTV" false)
-    (lib.cmakeBool "FTE_TOOL_MASTER" false)
-  ];
-
-  postInstall = ''
-    mv $out/games $out/bin
-  '';
-
-  postFixup =
-    let
-      # grep for `Sys_LoadLibrary` for more.
-      # Some of the deps listed in the source code are actually not active
-      # due to being either disabled by the nzportable profile (e.g. lua, bz2),
-      # available in /run/opengl-driver,
-      # or statically linked (e.g. libpng, libjpeg, zlib, freetype)
-      # Some of them are also just deprecated by better backend options
-      # (SDL audio is preferred over ALSA, OpenAL and PulseAudio, for example)
-
-      libs = [
-        addDriverRunpath.driverLink
-
-        # gl/gl_vidlinuxglx.c
-        xorg.libX11
-        xorg.libXrandr
-        xorg.libXxf86vm
-        xorg.libXxf86dga
-        xorg.libXi
-        xorg.libXcursor
-        libGL
-
-        libvorbis
-
-        sqlite # server/sv_sql.c
-
-        SDL2 # a lot of different files
-        gnutls # common/net_ssl_gnutls.c
-        openexr # client/image.c
-
-        (placeholder "out")
-      ] ++ lib.optional enableWayland wayland ++ lib.optional enableVulkan vulkan-loader;
-    in
-    ''
-      wrapProgram $out/bin/fteqw \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libs}"
-    '';
-
-  meta = {
-    description = "Nazi Zombies: Portable's fork of Spike's FTEQW engine/client";
-    longDescription = ''
-      This package contains only the FTEQW engine, and none of the assets used in NZ:P.
-      Please use the `nzportable` package for an out-of-the-box NZ:P experience.
-
-      FTEQW supports several graphics options.
-      You can specify those graphics option by overriding the FTEQW package, like this:
-      ```nix
-        nzp-fteqw.override {
-          enableVulkan = true;
-        }
-      ```
-      And in the game, you need to run `setrenderer <renderer>` to change the current renderer.
-
-      Supported graphics options are as follows:
-      - `enableEGL`: Enable the OpenGL ES renderer (`egl`). Enabled by default.
-      - `enableVulkan`: Enable the Vulkan renderer (`xvk`). Enabled by default.
-      - `enableWayland`: Enable native Wayland support, instead of using X11.
-        Adds up to two renderers, based on whether EGL and Vulkan are installed: `wlgl` and `wlvk`.
-        Seems to be currently broken and currently not enabled by default.
-    '';
-    homepage = "https://github.com/nzp-team/fteqw";
-    license = lib.licenses.gpl2Plus;
-    # See README
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "armv7l-linux"
-      "aarch64-linux"
-      "x86_64-windows"
-      "i686-windows"
-    ];
-    maintainers = with lib.maintainers; [ pluiedev ];
-    mainProgram = "fteqw";
-  };
-})
diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index 046b184d5e4c..7d38d9837893 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -1,12 +1,50 @@
 {
   lib,
+  stdenv,
+  fetchFromGitHub,
   callPackage,
-  writeShellApplication,
+
+  cmake,
+  ninja,
+  pkg-config,
+  makeWrapper,
+  zip,
+  gettext,
+  writableDirWrapper,
+
+  libpng,
+  zlib,
+  gnutls,
+  libGL,
+  xorg,
+  alsa-lib,
+  libjpeg,
+  libogg,
+  libvorbis,
+  libopus,
+  dbus,
+  fontconfig,
+  SDL2,
+  openexr,
+  sqlite,
+  addDriverRunpath,
+
   nzportable-assets,
   nzportable-quakec,
+
+  enableEGL ? true,
+  libglvnd,
+
+  enableVulkan ? true,
+  vulkan-headers,
+  vulkan-loader,
+
+  enableWayland ? false,
+  wayland,
+  libxkbcommon,
 }:
 let
-  fteqw = callPackage ./fteqw.nix { };
+  fteqwVersion = "0-unstable-2024-09-11-20-07-31";
 
   # We use the youngest version of all of the dependencies as the version number.
   # This is similar to what upstream uses, except ours is a bit more accurate
@@ -14,71 +52,174 @@ let
   dateString =
     lib.pipe
       [
-        nzportable-assets
-        fteqw
-        nzportable-quakec
+        fteqwVersion
+        nzportable-assets.version
+        nzportable-quakec.version
       ]
       [
         # Find the youngest (most recently updated) version
-        (lib.foldl' (acc: p: if lib.versionOlder acc p.version then p.version else acc) "")
+        (lib.foldl' (acc: p: if lib.versionOlder acc p then p else acc) "0")
         (lib.splitString "-")
         (lib.sublist 2 6) # drop the first two segments (0 and unstable) and only keep the date
         lib.concatStrings
       ];
 
-  version = "2.0.0-indev+${dateString}";
+  description = "Call of Duty: Zombies demake, powered by various Quake sourceports (PC version)";
 in
-writeShellApplication {
-  name = "nzportable";
-
-  text = ''
-    runDir=''${XDG_DATA_HOME:-$HOME/.local/share}/nzportable
-    data=${nzportable-assets.pc}
-
-    relinkGameFiles() {
-      mkdir -p "$runDir"/nzp
-
-      # Remove existing links
-      find "$runDir" -type l -exec rm {} +
-
-      # Link game files
-      ln -s $data/default.fmf "$runDir"
-      ln -st "$runDir"/nzp $data/nzp/* ${nzportable-quakec.fte}/*
-
-      # Write current version
-      echo "${version}" > "$runDir"/nzp/version.txt
-    }
-
-    if [[ ! -d $runDir ]]; then
-      echo "Game directory $runDir not found. Assuming first launch"
-      echo "Linking game files"
-      relinkGameFiles
-    else
-      currentVersion=$(<"$runDir"/nzp/version.txt)
-      if [[ "${version}" != "$currentVersion" ]]; then
-        echo "Version mismatch! (saved version $currentVersion != current version ${version})"
-        echo "Relinking game files"
-        relinkGameFiles
-      fi
-    fi
-
-    exec ${lib.getExe fteqw} -basedir "$runDir" "$@"
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nzportable";
+  version = "2.0.0-indev+${dateString}";
+
+  src = fetchFromGitHub {
+    owner = "nzp-team";
+    repo = "fteqw";
+    rev = "593345a7f03245fc45580ac252857e5db5105033";
+    hash = "sha256-ANDHh4PKh8fAvbBiiW47l1XeGOCes0Sg595+65NFG6w=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    makeWrapper
+    pkg-config
+    zip
+    gettext
+    writableDirWrapper
+  ];
+
+  buildInputs =
+    [
+      libGL
+      xorg.libX11
+      xorg.libXrandr
+      xorg.libXcursor
+      xorg.libXScrnSaver
+      dbus
+      fontconfig
+      libjpeg
+      libpng
+      alsa-lib
+      libogg
+      libvorbis
+      libopus
+      SDL2
+      gnutls
+      zlib
+    ]
+    ++ lib.optional enableEGL libglvnd
+    ++ lib.optionals enableWayland [
+      wayland
+      libxkbcommon
+    ]
+    ++ lib.optional enableVulkan vulkan-headers;
+
+  cmakeFlags =
+    [
+      (lib.cmakeFeature "FTE_BUILD_CONFIG" "${finalAttrs.src}/engine/common/config_nzportable.h")
+      (lib.cmakeFeature "FTE_INSTALL_BINDIR" "bin")
+    ]
+    # Disable everything we don't use (it adds so much to the compile times)
+    ++ map (k: lib.cmakeBool k false) [
+      # Upstream only builds the client binary and so do we
+      "FTE_ENGINE_SERVER_ONLY"
+      "FTE_TOOL_IQM"
+      "FTE_TOOL_IMAGE"
+      "FTE_TOOL_QTV"
+      "FTE_TOOL_MASTER"
+    ];
+
+  postInstall = ''
+    # Remove original FTEQW desktop file
+    rm $out/share/applications/fteqw.desktop
   '';
 
-  derivationArgs = {
-    inherit version;
-    passthru = {
-      updateScript = callPackage ./update.nix { };
-      inherit fteqw;
-    };
+  postFixup =
+    let
+      # grep for `Sys_LoadLibrary` for more.
+      # Some of the deps listed in the source code are actually not active
+      # due to being either disabled by the nzportable profile (e.g. lua, bz2),
+      # available in /run/opengl-driver,
+      # or statically linked (e.g. libpng, libjpeg, zlib)
+      # Some of them are also just deprecated by better backend options
+      # (SDL audio is preferred over ALSA, OpenAL and PulseAudio, for example)
+      libs = [
+        addDriverRunpath.driverLink
+
+        # gl/gl_vidlinuxglx.c
+        xorg.libX11
+        xorg.libXrandr
+        xorg.libXxf86vm
+        xorg.libXxf86dga
+        xorg.libXi
+        xorg.libXcursor
+        libGL
+
+        libvorbis
+
+        sqlite # server/sv_sql.c
+
+        SDL2 # a lot of different files
+        gnutls # common/net_ssl_gnutls.c
+        openexr # client/image.c
+
+        (placeholder "out")
+      ] ++ lib.optional enableWayland wayland ++ lib.optional enableVulkan vulkan-loader;
+
+      dataDir = "\${XDG_DATA_HOME:-$HOME/.local/share}/nzportable";
+    in
+    ''
+      mv $out/bin/fteqw $out/bin/nzportable
+      wrapProgramInWritableDir $out/bin/nzportable '${dataDir}' \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libs}" \
+        --add-flags '-basedir "${dataDir}"' \
+        --link ${nzportable-assets.pc} . \
+        --link ${nzportable-quakec.fte} ./nzp \
+        --post-link-run 'cp ${dataDir}/.nzportable.version ./nzp/version.txt'
+    '';
+
+  passthru = {
+    inherit fteqwVersion;
+    updateScript = callPackage ./update.nix { };
   };
 
   meta = {
-    inherit (fteqw.meta) platforms;
-    description = "Call of Duty: Zombies demake, powered by various Quake sourceports (PC version)";
+    inherit description;
+    longDescription = ''
+      **NZ:P relies on linking game data to `$XDG_DATA_HOME/nzportable` in order to function.**
+      If you encounter any errors relating to missing game data, please run
+      `nzportable --relink-files` to relink and fix any game data. Files will also be
+      relinked after an update, which may cause extra loading times for the first launch.
+
+      ---
+
+       Nazi Zombies: Portable supports several graphics options.
+       You can specify those graphics option by overriding the `nzportable` package, like this:
+       ```nix
+         nzportable.override {
+           enableWayland = true;
+         }
+       ```
+       And in the game, you need to run `setrenderer <renderer>` to change the current renderer.
+
+       Supported graphics options are as follows:
+       - `enableEGL`: Enable the OpenGL ES renderer (`egl`). Enabled by default.
+       - `enableVulkan`: Enable the Vulkan renderer (`xvk`). Enabled by default.
+       - `enableWayland`: Enable native Wayland support, instead of using X11.
+         Adds up to two renderers, based on whether EGL and Vulkan are installed: `wlgl` and `wlvk`.
+         Seems to be currently broken and currently not enabled by default.
+    '';
     homepage = "https://docs.nzp.gay";
     license = lib.licenses.gpl2Plus;
+    # See README
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "armv7l-linux"
+      "aarch64-linux"
+      "x86_64-windows"
+      "i686-windows"
+    ];
     maintainers = with lib.maintainers; [ pluiedev ];
     mainProgram = "nzportable";
   };
-}
+})
diff --git a/pkgs/by-name/nz/nzportable/update.nix b/pkgs/by-name/nz/nzportable/update.nix
index 8348ba8e5604..a345168ac7cc 100644
--- a/pkgs/by-name/nz/nzportable/update.nix
+++ b/pkgs/by-name/nz/nzportable/update.nix
@@ -35,7 +35,7 @@ lib.getExe (writeShellApplication {
       update-source-version "$attr" "0-unstable-$timestamp" "$hash" --rev="$rev" "$@"
     }
 
-    update nzportable.fteqw fteqw bleeding-edge
+    update nzportable fteqw bleeding-edge --version-key=fteqwVersion
     update nzportable-assets assets newest
     update nzportable-quakec quakec bleeding-edge
   '';
