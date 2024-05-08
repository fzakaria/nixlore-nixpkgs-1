From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ultraleap-hand-tracking-control-panel: init at 3.4.1
Date: Wed, 08 May 2024 15:23:27 +0000
Message-ID: <310138.patch.1a720b362b17@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/1a720b362b176857de364b817f48e95068c8c5fe
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../package.nix                               | 101 ++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix

diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
new file mode 100644
index 000000000000..2262612b7efc
--- /dev/null
+++ b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
@@ -0,0 +1,101 @@
+{
+  addDriverRunpath,
+  autoPatchelfHook,
+  dbus,
+  dpkg,
+  fetchurl,
+  lib,
+  libGL,
+  libxkbcommon,
+  makeBinaryWrapper,
+  stdenv,
+  udev,
+  ultraleap-hand-tracking-service,
+  vulkan-loader,
+  wayland,
+  xorg,
+  zlib,
+}:
+stdenv.mkDerivation {
+  pname = "ultraleap-hand-tracking-control-panel";
+  version = "3.4.1";
+
+  src = fetchurl {
+    url = "https://repo.ultraleap.com/apt/pool/main/u/ultraleap-hand-tracking-control-panel/ultraleap-hand-tracking-control-panel_1125862.deb";
+    hash = "sha256-Pli0ENEtzBQGvfo2nIf09b62Xt3gzML/QYXMwtrD+7Y=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    dbus
+    libGL
+    libxkbcommon
+    stdenv.cc.cc
+    udev
+    ultraleap-hand-tracking-service
+    vulkan-loader
+    wayland
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXi
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXxf86vm
+    zlib
+  ];
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  runtimeDependencies = [
+    "libGL.so.1"
+    "libLeapC.so"
+    "libX11.so.6"
+    "libXcursor.so.1"
+    "libXext.so.6"
+    "libXi.so.6"
+    "libXinerama.so.1"
+    "libXrandr.so.2"
+    "libXss.so.1"
+    "libXxf86vm.so.1"
+    "libdbus-1.so.3"
+    "libudev.so.1"
+    "libvulkan.so.1"
+    "libwayland-client.so.0"
+    "libwayland-cursor.so.0"
+    "libwayland-egl.so.1"
+    "libxkbcommon.so.0"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share $out/opt
+    cp -Tr usr/share $out/share
+    cp -Tr opt $out/opt
+
+    makeWrapper $out/opt/ultraleap-hand-tracking-control-panel/ultraleap-hand-tracking-control-panel $out/bin/ultraleap-hand-tracking-control-panel \
+      --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ultraleap Hand Tracking control panel";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      pandapip1
+    ];
+    mainProgram = "ultraleap-hand-tracking-control-panel";
+  };
+}
