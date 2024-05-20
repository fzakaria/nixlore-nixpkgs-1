From: "Evan Goode" <mail@evangoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fjordlauncher: init at 8.3.1
Date: Mon, 20 May 2024 00:00:07 +0000
Message-ID: <313011.patch.d5c1b0da9654@nixpkgs.nixlore.dev>
In-Reply-To: <313011@nixpkgs.nixlore.dev>
References: <313011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313011/commits/d5c1b0da9654856e184aaed9e521e8dc74534213
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fjordlauncher/default.nix |  85 ++++++++++++++++++
 pkgs/games/fjordlauncher/wrapper.nix | 130 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |   6 ++
 3 files changed, 221 insertions(+)
 create mode 100644 pkgs/games/fjordlauncher/default.nix
 create mode 100644 pkgs/games/fjordlauncher/wrapper.nix

diff --git a/pkgs/games/fjordlauncher/default.nix b/pkgs/games/fjordlauncher/default.nix
new file mode 100644
index 000000000000..815d9f548738
--- /dev/null
+++ b/pkgs/games/fjordlauncher/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, stripJavaArchivesHook
+, cmake
+, cmark
+, Cocoa
+, ninja
+, jdk17
+, zlib
+, qtbase
+, quazip
+, extra-cmake-modules
+, tomlplusplus
+, ghc_filesystem
+, gamemode
+, msaClientID ? null
+, gamemodeSupport ? stdenv.isLinux
+,
+}:
+let
+  libnbtplusplus = fetchFromGitHub {
+    owner = "PrismLauncher";
+    repo = "libnbtplusplus";
+    rev = "a5e8fd52b8bf4ab5d5bcc042b2a247867589985f";
+    hash = "sha256-A5kTgICnx+Qdq3Fir/bKTfdTt/T1NQP2SC+nhN1ENug=";
+  };
+in
+
+assert lib.assertMsg (stdenv.isLinux || !gamemodeSupport) "gamemodeSupport is only available on Linux";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fjordlauncher-unwrapped";
+  version = "8.3.1";
+
+  src = fetchFromGitHub {
+    owner = "unmojang";
+    repo = "FjordLauncher";
+    rev = finalAttrs.version;
+    hash = "sha256-YP2U2Eqyty8uPTEoNdsz9JtF8qLtb98D+Majz8pu2ZI=";
+  };
+
+  nativeBuildInputs = [ extra-cmake-modules cmake jdk17 ninja stripJavaArchivesHook ];
+  buildInputs =
+    [
+      qtbase
+      zlib
+      quazip
+      ghc_filesystem
+      tomlplusplus
+      cmark
+    ]
+    ++ lib.optional gamemodeSupport gamemode
+    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
+
+  hardeningEnable = lib.optionals stdenv.isLinux [ "pie" ];
+
+  cmakeFlags = [
+    # downstream branding
+    "-DLauncher_BUILD_PLATFORM=nixpkgs"
+  ] ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
+  ++ lib.optionals (lib.versionOlder qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=5" ]
+  ++ lib.optionals stdenv.isDarwin [
+    "-DINSTALL_BUNDLE=nodeps"
+    "-DMACOSX_SPARKLE_UPDATE_FEED_URL=''"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/Applications/"
+  ];
+
+  postUnpack = ''
+    rm -rf source/libraries/libnbtplusplus
+    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = {
+    mainProgram = "fjordlauncher";
+    homepage = "https://github.com/unmojang/FjordLauncher";
+    description = "Prism Launcher fork with support for alternative auth servers";
+    platforms = with lib.platforms; linux ++ darwin;
+    changelog = "https://github.com/unmojang/FjordLauncher/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ evan-goode ];
+  };
+})
diff --git a/pkgs/games/fjordlauncher/wrapper.nix b/pkgs/games/fjordlauncher/wrapper.nix
new file mode 100644
index 000000000000..d6024f54da40
--- /dev/null
+++ b/pkgs/games/fjordlauncher/wrapper.nix
@@ -0,0 +1,130 @@
+{ lib
+, stdenv
+, symlinkJoin
+, makeWrapper
+, wrapQtAppsHook
+, addOpenGLRunpath
+
+, fjordlauncher-unwrapped
+
+, qtbase  # needed for wrapQtAppsHook
+, qtsvg
+, qtwayland
+, xorg
+, libpulseaudio
+, libGL
+, glfw
+, glfw-wayland-minecraft
+, openal
+, jdk8
+, jdk17
+, jdk21
+, gamemode
+, flite
+, mesa-demos
+, pciutils
+, udev
+, vulkan-loader
+, libusb1
+
+, msaClientID ? null
+, gamemodeSupport ? stdenv.isLinux
+, textToSpeechSupport ? stdenv.isLinux
+, controllerSupport ? stdenv.isLinux
+
+  # Adds `glfw-wayland-minecraft` to `LD_LIBRARY_PATH`
+  # when launched on wayland, allowing for the game to be run natively.
+  # Make sure to enable "Use system installation of GLFW" in instance settings
+  # for this to take effect
+  #
+  # Warning: This build of glfw may be unstable, and the launcher
+  # itself can take slightly longer to start
+, withWaylandGLFW ? false
+
+, jdks ? [ jdk21 jdk17 jdk8 ]
+, additionalLibs ? [ ]
+, additionalPrograms ? [ ]
+}:
+
+assert lib.assertMsg (withWaylandGLFW -> stdenv.isLinux) "withWaylandGLFW is only available on Linux";
+
+let
+  fjordlauncher' = fjordlauncher-unwrapped.override {
+    inherit msaClientID gamemodeSupport;
+  };
+in
+
+symlinkJoin {
+  name = "fjordlauncher-${fjordlauncher'.version}";
+
+  paths = [ fjordlauncher' ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ]
+  # purposefully using a shell wrapper here for variable expansion
+  # see https://github.com/NixOS/nixpkgs/issues/172583
+  ++ lib.optional withWaylandGLFW makeWrapper;
+
+  buildInputs = [
+    qtbase
+    qtsvg
+  ]
+  ++ lib.optional (lib.versionAtLeast qtbase.version "6" && stdenv.isLinux) qtwayland;
+
+  waylandPreExec = lib.optionalString withWaylandGLFW ''
+    if [ -n "$WAYLAND_DISPLAY" ]; then
+      export LD_LIBRARY_PATH=${lib.getLib glfw-wayland-minecraft}/lib:"$LD_LIBRARY_PATH"
+    fi
+  '';
+
+  postBuild = ''
+    ${lib.optionalString withWaylandGLFW ''
+      qtWrapperArgs+=(--run "$waylandPreExec")
+    ''}
+
+    wrapQtAppsHook
+  '';
+
+  qtWrapperArgs =
+    let
+      runtimeLibs = [
+        xorg.libX11
+        xorg.libXext
+        xorg.libXcursor
+        xorg.libXrandr
+        xorg.libXxf86vm
+
+        # lwjgl
+        libpulseaudio
+        libGL
+        glfw
+        openal
+        stdenv.cc.cc.lib
+        vulkan-loader # VulkanMod's lwjgl
+
+        # oshi
+        udev
+      ]
+      ++ lib.optional gamemodeSupport gamemode.lib
+      ++ lib.optional textToSpeechSupport flite
+      ++ lib.optional controllerSupport libusb1
+      ++ additionalLibs;
+
+      runtimePrograms = [
+        xorg.xrandr
+        mesa-demos # need glxinfo
+        pciutils # need lspci
+      ]
+      ++ additionalPrograms;
+
+    in
+    [ "--prefix FJORDLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}" ]
+    ++ lib.optionals stdenv.isLinux [
+      "--set LD_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+    ];
+
+  inherit (fjordlauncher') meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160b65391fea..d542a93f6e4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36692,6 +36692,12 @@ with pkgs;
 
   fish-fillets-ng = callPackage ../games/fish-fillets-ng { };
 
+  fjordlauncher-unwrapped = kdePackages.callPackage ../games/fjordlauncher {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
+
+  fjordlauncher = kdePackages.callPackage ../games/fjordlauncher/wrapper.nix { };
+
   jumpy = callPackage ../games/jumpy { };
 
   flightgear = libsForQt5.callPackage ../games/flightgear { };
