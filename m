From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Delete pkgs/by-name/po/pollymc/package.nix
Date: Sun, 07 Jul 2024 09:08:48 +0000
Message-ID: <325215.patch.756d2ffeac00@nixpkgs.nixlore.dev>
In-Reply-To: <325215@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215/commits/756d2ffeac00dd11c778cb01a6c035254683667a
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pollymc/package.nix | 151 ----------------------------
 1 file changed, 151 deletions(-)
 delete mode 100644 pkgs/by-name/po/pollymc/package.nix

diff --git a/pkgs/by-name/po/pollymc/package.nix b/pkgs/by-name/po/pollymc/package.nix
deleted file mode 100644
index 50f62598a602..000000000000
--- a/pkgs/by-name/po/pollymc/package.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  stdenv,
-  symlinkJoin,
-  pollymc-unwrapped,
-  addOpenGLRunpath,
-  flite,
-  gamemode,
-  glfw,
-  glfw-wayland-minecraft,
-  glxinfo,
-  jdk8,
-  jdk17,
-  jdk21,
-  kdePackages,
-  libGL,
-  libpulseaudio,
-  libusb1,
-  makeWrapper,
-  openal,
-  pciutils,
-  udev,
-  vulkan-loader,
-  xorg,
-
-  additionalLibs ? [ ],
-  additionalPrograms ? [ ],
-  controllerSupport ? stdenv.isLinux,
-  gamemodeSupport ? stdenv.isLinux,
-  jdks ? [
-    jdk21
-    jdk17
-    jdk8
-  ],
-  msaClientID ? null,
-  textToSpeechSupport ? stdenv.isLinux,
-
-  # Adds `glfw-wayland-minecraft` to `LD_LIBRARY_PATH`
-  # when launched on wayland, allowing for the game to be run natively.
-  # Make sure to enable "Use system installation of GLFW" in instance settings
-  # for this to take effect
-  #
-  # Warning: This build of glfw may be unstable, and the launcher
-  # itself can take slightly longer to start
-  withWaylandGLFW ? false,
-}:
-
-assert lib.assertMsg (
-  controllerSupport -> stdenv.isLinux
-) "controllerSupport only has an effect on Linux.";
-
-assert lib.assertMsg (
-  textToSpeechSupport -> stdenv.isLinux
-) "textToSpeechSupport only has an effect on Linux.";
-
-assert lib.assertMsg (
-  withWaylandGLFW -> stdenv.isLinux
-) "withWaylandGLFW is only available on Linux.";
-
-let
-  pollymc' = pollymc-unwrapped.override { inherit msaClientID gamemodeSupport; };
-in
-
-symlinkJoin {
-  name = "pollymc-${pollymc'.version}";
-
-  paths = [ pollymc' ];
-
-  nativeBuildInputs =
-    [ kdePackages.wrapQtAppsHook ]
-    # purposefully using a shell wrapper here for variable expansion
-    # see https://github.com/NixOS/nixpkgs/issues/172583
-    ++ lib.optional withWaylandGLFW makeWrapper;
-
-  buildInputs =
-    [
-      kdePackages.qtbase
-      kdePackages.qtsvg
-    ]
-    ++ lib.optional (
-      lib.versionAtLeast kdePackages.qtbase.version "6" && stdenv.isLinux
-    ) kdePackages.qtwayland;
-
-  env = {
-    waylandPreExec = lib.optionalString withWaylandGLFW ''
-      if [ -n "$WAYLAND_DISPLAY" ]; then
-        export LD_LIBRARY_PATH=${lib.getLib glfw-wayland-minecraft}/lib:"$LD_LIBRARY_PATH"
-      fi
-    '';
-  };
-
-  postBuild =
-    lib.optionalString withWaylandGLFW ''
-      qtWrapperArgs+=(--run "$waylandPreExec")
-    ''
-    + ''
-      wrapQtAppsHook
-    '';
-
-  qtWrapperArgs =
-    let
-      runtimeLibs =
-        [
-          # lwjgl
-          glfw
-          libpulseaudio
-          libGL
-          openal
-          stdenv.cc.cc.lib
-
-          vulkan-loader # VulkanMod's lwjgl
-
-          udev # oshi
-
-          xorg.libX11
-          xorg.libXext
-          xorg.libXcursor
-          xorg.libXrandr
-          xorg.libXxf86vm
-        ]
-        ++ lib.optional textToSpeechSupport flite
-        ++ lib.optional gamemodeSupport gamemode.lib
-        ++ lib.optional controllerSupport libusb1
-        ++ additionalLibs;
-
-      runtimePrograms = [
-        glxinfo
-        pciutils # need lspci
-        xorg.xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
-      ] ++ additionalPrograms;
-
-    in
-    [ "--prefix POLLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}" ]
-    ++ lib.optionals stdenv.isLinux [
-      "--set LD_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
-      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
-    ];
-
-  meta = {
-    inherit (pollymc'.meta)
-      description
-      longDescription
-      homepage
-      changelog
-      license
-      maintainers
-      mainProgram
-      platforms
-      ;
-  };
-}
