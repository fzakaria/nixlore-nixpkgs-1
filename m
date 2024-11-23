From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] retroarch-bare: move to pkgs/by-name
Date: Sat, 23 Nov 2024 11:44:54 +0000
Message-ID: <358405.patch.3c11d3ede137@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/3c11d3ede137f702d28424ff2460c7497fa0e9e6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/default.nix           | 190 ------------------
 .../emulators/retroarch/wrapper.nix           |  77 -------
 pkgs/by-name/re/retroarch-bare/package.nix    | 190 ++++++++++++++++++
 pkgs/by-name/re/retroarch-bare/wrapper.nix    |  77 +++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 267 insertions(+), 269 deletions(-)
 delete mode 100644 pkgs/applications/emulators/retroarch/default.nix
 delete mode 100644 pkgs/applications/emulators/retroarch/wrapper.nix
 create mode 100644 pkgs/by-name/re/retroarch-bare/package.nix
 create mode 100644 pkgs/by-name/re/retroarch-bare/wrapper.nix

diff --git a/pkgs/applications/emulators/retroarch/default.nix b/pkgs/applications/emulators/retroarch/default.nix
deleted file mode 100644
index 96696f8659d8..000000000000
--- a/pkgs/applications/emulators/retroarch/default.nix
+++ /dev/null
@@ -1,190 +0,0 @@
-{
-  lib,
-  stdenv,
-  # deps
-  alsa-lib,
-  dbus,
-  fetchFromGitHub,
-  ffmpeg,
-  flac,
-  freetype,
-  gamemode,
-  gitUpdater,
-  libdrm,
-  libGL,
-  libGLU,
-  libpulseaudio,
-  libv4l,
-  libX11,
-  libXdmcp,
-  libXext,
-  libxkbcommon,
-  libxml2,
-  libXxf86vm,
-  makeWrapper,
-  mbedtls_2,
-  mesa,
-  nixosTests,
-  nvidia_cg_toolkit,
-  pkg-config,
-  python3,
-  qt5,
-  SDL2,
-  spirv-tools,
-  udev,
-  vulkan-loader,
-  wayland,
-  wayland-scanner,
-  zlib,
-  # wrapper deps
-  libretro-core-info,
-  retroarch-assets,
-  retroarch-bare,
-  retroarch-joypad-autoconfig,
-  runCommand,
-  symlinkJoin,
-  # params
-  enableNvidiaCgToolkit ? false,
-  withGamemode ? stdenv.hostPlatform.isLinux,
-  withVulkan ? stdenv.hostPlatform.isLinux,
-  withWayland ? stdenv.hostPlatform.isLinux,
-}:
-
-let
-  runtimeLibs =
-    lib.optional withVulkan vulkan-loader
-    ++ lib.optional withGamemode (lib.getLib gamemode);
-in
-stdenv.mkDerivation rec {
-  pname = "retroarch-bare";
-  version = "1.19.1";
-
-  src = fetchFromGitHub {
-    owner = "libretro";
-    repo = "RetroArch";
-    hash = "sha256-NVe5dhH3w7RL1C7Z736L5fdi/+aO+Ah9Dpa4u4kn0JY=";
-    rev = "v${version}";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qt5.wrapQtAppsHook
-  ] ++ lib.optional withWayland wayland ++ lib.optional (runtimeLibs != [ ]) makeWrapper;
-
-  buildInputs =
-    [
-      ffmpeg
-      flac
-      freetype
-      libGL
-      libGLU
-      libxml2
-      mbedtls_2
-      python3
-      qt5.qtbase
-      SDL2
-      spirv-tools
-      zlib
-    ]
-    ++ lib.optional enableNvidiaCgToolkit nvidia_cg_toolkit
-    ++ lib.optional withVulkan vulkan-loader
-    ++ lib.optionals withWayland [
-      wayland
-      wayland-scanner
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      dbus
-      libX11
-      libXdmcp
-      libXext
-      libXxf86vm
-      libdrm
-      libpulseaudio
-      libv4l
-      libxkbcommon
-      mesa
-      udev
-    ];
-
-  enableParallelBuilding = true;
-
-  configureFlags =
-    [
-      "--disable-update_cores"
-      "--disable-builtinmbedtls"
-      "--enable-systemmbedtls"
-      "--disable-builtinzlib"
-      "--disable-builtinflac"
-      "--disable-update_assets"
-      "--disable-update_core_info"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "--enable-dbus"
-      "--enable-egl"
-      "--enable-kms"
-    ];
-
-  postInstall =
-    lib.optionalString (runtimeLibs != [ ]) ''
-      wrapProgram $out/bin/retroarch \
-        --prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath runtimeLibs}
-    ''
-    + lib.optionalString enableNvidiaCgToolkit ''
-      wrapProgram $out/bin/retroarch-cg2glsl \
-        --prefix PATH ':' ${lib.makeBinPath [ nvidia_cg_toolkit ]}
-    '';
-
-  preFixup = lib.optionalString (!enableNvidiaCgToolkit) ''
-    rm $out/bin/retroarch-cg2glsl
-    rm $out/share/man/man6/retroarch-cg2glsl.6*
-  '';
-
-  passthru = {
-    tests = nixosTests.retroarch;
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-    };
-    wrapper =
-      {
-        cores ? [ ],
-        settings ? { },
-      }:
-      import ./wrapper.nix {
-        inherit
-          lib
-          makeWrapper
-          retroarch-bare
-          runCommand
-          symlinkJoin
-          cores
-          ;
-        settings = {
-          assets_directory = "${retroarch-assets}/share/retroarch/assets";
-          joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
-          libretro_info_path = "${libretro-core-info}/share/retroarch/cores";
-        } // settings;
-      };
-  };
-
-  meta = with lib; {
-    homepage = "https://libretro.com";
-    description = "Multi-platform emulator frontend for libretro cores";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    changelog = "https://github.com/libretro/RetroArch/blob/v${version}/CHANGES.md";
-    maintainers =
-      with maintainers;
-      teams.libretro.members
-      ++ [
-        matthewbauer
-        kolbycrouch
-      ];
-    mainProgram = "retroarch";
-    # If you want to (re)-add support for macOS, see:
-    # https://docs.libretro.com/development/retroarch/compilation/osx/
-    # and
-    # https://github.com/libretro/RetroArch/blob/71eb74d256cb4dc5b8b43991aec74980547c5069/.gitlab-ci.yml#L330
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
deleted file mode 100644
index bdfaabcfbfc8..000000000000
--- a/pkgs/applications/emulators/retroarch/wrapper.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  retroarch-bare,
-  runCommand,
-  symlinkJoin,
-  cores ? [ ],
-  settings ? { },
-}:
-
-let
-  settingsPath =
-    runCommand "declarative-retroarch.cfg"
-      {
-        value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
-        passAsFile = [ "value" ];
-      }
-      ''
-        cp "$valuePath" "$out"
-      '';
-
-  # All cores should be located in the same path after symlinkJoin,
-  # but let's be safe here
-  coresPath = lib.lists.unique (map (c: c.libretroCore) cores);
-  wrapperArgs = lib.strings.escapeShellArgs (
-    (lib.lists.flatten (
-      map (p: [
-        "--add-flags"
-        "-L ${placeholder "out" + p}"
-      ]) coresPath
-    ))
-    ++ [
-      "--add-flags"
-      "--appendconfig=${settingsPath}"
-    ]
-  );
-in
-symlinkJoin {
-  name = "retroarch-with-cores-${lib.getVersion retroarch-bare}";
-
-  paths = [ retroarch-bare ] ++ cores;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  passthru = {
-    inherit cores;
-    unwrapped = retroarch-bare;
-  };
-
-  postBuild = ''
-    # remove core specific binaries
-    find $out/bin -name 'retroarch-*' -type l -delete
-
-    # wrap binary to load cores from the proper location(s)
-    wrapProgram $out/bin/retroarch ${wrapperArgs}
-  '';
-
-  meta = {
-    inherit (retroarch-bare.meta)
-      changelog
-      description
-      homepage
-      license
-      mainProgram
-      maintainers
-      platforms
-      ;
-
-    longDescription =
-      ''
-        RetroArch is the reference frontend for the libretro API.
-      ''
-      + lib.optionalString (cores != [ ]) ''
-        The following cores are included: ${lib.concatStringsSep ", " (map (c: c.core) cores)}
-      '';
-  };
-}
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
new file mode 100644
index 000000000000..96696f8659d8
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -0,0 +1,190 @@
+{
+  lib,
+  stdenv,
+  # deps
+  alsa-lib,
+  dbus,
+  fetchFromGitHub,
+  ffmpeg,
+  flac,
+  freetype,
+  gamemode,
+  gitUpdater,
+  libdrm,
+  libGL,
+  libGLU,
+  libpulseaudio,
+  libv4l,
+  libX11,
+  libXdmcp,
+  libXext,
+  libxkbcommon,
+  libxml2,
+  libXxf86vm,
+  makeWrapper,
+  mbedtls_2,
+  mesa,
+  nixosTests,
+  nvidia_cg_toolkit,
+  pkg-config,
+  python3,
+  qt5,
+  SDL2,
+  spirv-tools,
+  udev,
+  vulkan-loader,
+  wayland,
+  wayland-scanner,
+  zlib,
+  # wrapper deps
+  libretro-core-info,
+  retroarch-assets,
+  retroarch-bare,
+  retroarch-joypad-autoconfig,
+  runCommand,
+  symlinkJoin,
+  # params
+  enableNvidiaCgToolkit ? false,
+  withGamemode ? stdenv.hostPlatform.isLinux,
+  withVulkan ? stdenv.hostPlatform.isLinux,
+  withWayland ? stdenv.hostPlatform.isLinux,
+}:
+
+let
+  runtimeLibs =
+    lib.optional withVulkan vulkan-loader
+    ++ lib.optional withGamemode (lib.getLib gamemode);
+in
+stdenv.mkDerivation rec {
+  pname = "retroarch-bare";
+  version = "1.19.1";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "RetroArch";
+    hash = "sha256-NVe5dhH3w7RL1C7Z736L5fdi/+aO+Ah9Dpa4u4kn0JY=";
+    rev = "v${version}";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt5.wrapQtAppsHook
+  ] ++ lib.optional withWayland wayland ++ lib.optional (runtimeLibs != [ ]) makeWrapper;
+
+  buildInputs =
+    [
+      ffmpeg
+      flac
+      freetype
+      libGL
+      libGLU
+      libxml2
+      mbedtls_2
+      python3
+      qt5.qtbase
+      SDL2
+      spirv-tools
+      zlib
+    ]
+    ++ lib.optional enableNvidiaCgToolkit nvidia_cg_toolkit
+    ++ lib.optional withVulkan vulkan-loader
+    ++ lib.optionals withWayland [
+      wayland
+      wayland-scanner
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      dbus
+      libX11
+      libXdmcp
+      libXext
+      libXxf86vm
+      libdrm
+      libpulseaudio
+      libv4l
+      libxkbcommon
+      mesa
+      udev
+    ];
+
+  enableParallelBuilding = true;
+
+  configureFlags =
+    [
+      "--disable-update_cores"
+      "--disable-builtinmbedtls"
+      "--enable-systemmbedtls"
+      "--disable-builtinzlib"
+      "--disable-builtinflac"
+      "--disable-update_assets"
+      "--disable-update_core_info"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--enable-dbus"
+      "--enable-egl"
+      "--enable-kms"
+    ];
+
+  postInstall =
+    lib.optionalString (runtimeLibs != [ ]) ''
+      wrapProgram $out/bin/retroarch \
+        --prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath runtimeLibs}
+    ''
+    + lib.optionalString enableNvidiaCgToolkit ''
+      wrapProgram $out/bin/retroarch-cg2glsl \
+        --prefix PATH ':' ${lib.makeBinPath [ nvidia_cg_toolkit ]}
+    '';
+
+  preFixup = lib.optionalString (!enableNvidiaCgToolkit) ''
+    rm $out/bin/retroarch-cg2glsl
+    rm $out/share/man/man6/retroarch-cg2glsl.6*
+  '';
+
+  passthru = {
+    tests = nixosTests.retroarch;
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+    wrapper =
+      {
+        cores ? [ ],
+        settings ? { },
+      }:
+      import ./wrapper.nix {
+        inherit
+          lib
+          makeWrapper
+          retroarch-bare
+          runCommand
+          symlinkJoin
+          cores
+          ;
+        settings = {
+          assets_directory = "${retroarch-assets}/share/retroarch/assets";
+          joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
+          libretro_info_path = "${libretro-core-info}/share/retroarch/cores";
+        } // settings;
+      };
+  };
+
+  meta = with lib; {
+    homepage = "https://libretro.com";
+    description = "Multi-platform emulator frontend for libretro cores";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    changelog = "https://github.com/libretro/RetroArch/blob/v${version}/CHANGES.md";
+    maintainers =
+      with maintainers;
+      teams.libretro.members
+      ++ [
+        matthewbauer
+        kolbycrouch
+      ];
+    mainProgram = "retroarch";
+    # If you want to (re)-add support for macOS, see:
+    # https://docs.libretro.com/development/retroarch/compilation/osx/
+    # and
+    # https://github.com/libretro/RetroArch/blob/71eb74d256cb4dc5b8b43991aec74980547c5069/.gitlab-ci.yml#L330
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
new file mode 100644
index 000000000000..bdfaabcfbfc8
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  makeWrapper,
+  retroarch-bare,
+  runCommand,
+  symlinkJoin,
+  cores ? [ ],
+  settings ? { },
+}:
+
+let
+  settingsPath =
+    runCommand "declarative-retroarch.cfg"
+      {
+        value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
+        passAsFile = [ "value" ];
+      }
+      ''
+        cp "$valuePath" "$out"
+      '';
+
+  # All cores should be located in the same path after symlinkJoin,
+  # but let's be safe here
+  coresPath = lib.lists.unique (map (c: c.libretroCore) cores);
+  wrapperArgs = lib.strings.escapeShellArgs (
+    (lib.lists.flatten (
+      map (p: [
+        "--add-flags"
+        "-L ${placeholder "out" + p}"
+      ]) coresPath
+    ))
+    ++ [
+      "--add-flags"
+      "--appendconfig=${settingsPath}"
+    ]
+  );
+in
+symlinkJoin {
+  name = "retroarch-with-cores-${lib.getVersion retroarch-bare}";
+
+  paths = [ retroarch-bare ] ++ cores;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  passthru = {
+    inherit cores;
+    unwrapped = retroarch-bare;
+  };
+
+  postBuild = ''
+    # remove core specific binaries
+    find $out/bin -name 'retroarch-*' -type l -delete
+
+    # wrap binary to load cores from the proper location(s)
+    wrapProgram $out/bin/retroarch ${wrapperArgs}
+  '';
+
+  meta = {
+    inherit (retroarch-bare.meta)
+      changelog
+      description
+      homepage
+      license
+      mainProgram
+      maintainers
+      platforms
+      ;
+
+    longDescription =
+      ''
+        RetroArch is the reference frontend for the libretro API.
+      ''
+      + lib.optionalString (cores != [ ]) ''
+        The following cores are included: ${lib.concatStringsSep ", " (map (c: c.core) cores)}
+      '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339703815acc..f7235f3752c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1454,8 +1454,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
-  retroarch-bare = qt5.callPackage ../applications/emulators/retroarch { };
-
   retroarch-full = wrapRetroArch {
     cores = builtins.filter
       # Remove cores not supported on platform
