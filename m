From: "Carter Davis" <carterd1016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] polymc: init at 7.0
Date: Wed, 01 Jan 2025 10:01:16 +0000
Message-ID: <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915/commits/c057d91dd697b1152b512ba2a2adbb4daa5f9b0f
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymc/package.nix | 129 +++++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/po/polymc/package.nix

diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
new file mode 100644
index 000000000000..2e3584259b1f
--- /dev/null
+++ b/pkgs/by-name/po/polymc/package.nix
@@ -0,0 +1,129 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  flite,
+  gamemode,
+  glfw3-minecraft,
+  jdk17,
+  jdk21,
+  jdk8,
+  kdePackages,
+  lib,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXxf86vm,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  mangohud,
+  mesa-demos,
+  openal,
+  pciutils,
+  pipewire,
+  polymc-unwrapped,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  wayland,
+  xrandr,
+
+  jdks ? [
+    jdk21
+    jdk17
+    jdk8
+  ],
+  gamemodeSupport ? stdenv.hostPlatform.isLinux,
+  mangohudSupport ? stdenv.hostPlatform.isLinux,
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  msaClientID ? null,
+}:
+
+assert lib.assertMsg (
+  gamemodeSupport -> stdenv.hostPlatform.isLinux
+) "gamemodeSupport is only available on Linux.";
+
+assert lib.assertMsg (
+  mangohudSupport -> stdenv.hostPlatform.isLinux
+) "mangohudSupport is only available on Linux.";
+
+let
+  polymc' = polymc-unwrapped.override {
+    inherit gamemodeSupport msaClientID;
+  };
+  mangohud-lib = symlinkJoin {
+    name = "mangohud-lib";
+    paths = [ mangohud ];
+    postBuild = ''
+      mv $out/lib/mangohud/* $out/lib
+      rmdir $out/lib/mangohud
+    '';
+  };
+in
+
+symlinkJoin {
+  pname = "polymc";
+  inherit (polymc') version;
+
+  paths = [ polymc' ];
+
+  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
+
+  buildInputs =
+    [ kdePackages.qtbase ]
+    ++ lib.optional (
+      lib.versionAtLeast kdePackages.qtbase.version "6" && stdenv.hostPlatform.isLinux
+    ) kdePackages.qtwayland;
+
+  postBuild = "wrapQtAppsHook";
+
+  qtWrapperArgs =
+    let
+      runtimeLibs =
+        [
+          (lib.getLib stdenv.cc.cc)
+          glfw3-minecraft
+          openal
+          libpulseaudio
+          alsa-lib
+          libjack2
+          pipewire
+
+          # glfw
+          libGL
+          libX11
+          libXcursor
+          libXext
+          libXrandr
+          libXxf86vm
+
+          udev # oshi
+
+          vulkan-loader # VulkanMod's lwjgl
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          flite
+          libusb1
+        ]
+        ++ lib.optional gamemodeSupport gamemode.lib
+        ++ lib.optional mangohudSupport mangohud-lib
+        ++ additionalLibs;
+
+      runtimePrograms = [
+        xrandr
+        mesa-demos # glxinfo
+        pciutils # lspci
+      ] ++ additionalPrograms;
+    in
+    [
+      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
+      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+    ];
+
+  inherit (polymc') meta;
+}
