From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gpu-screen-recorder{,-gtk}: move to pkgs/by-name
Date: Sun, 11 May 2025 13:12:53 +0000
Message-ID: <406168.patch.652b37ba0034@nixpkgs.nixlore.dev>
In-Reply-To: <406168@nixpkgs.nixlore.dev>
References: <406168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406168/commits/652b37ba0034ee952af19fc095bb3118ba5307e5
X-GitHub-Login: rezarajan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gpu-screen-recorder/default.nix     | 93 -------------------
 .../gpu-screen-recorder-gtk.nix               | 80 ----------------
 .../gp/gpu-screen-recorder-gtk/package.nix    | 80 ++++++++++++++++
 .../gp/gpu-screen-recorder/package.nix        | 93 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 5 files changed, 173 insertions(+), 179 deletions(-)
 delete mode 100644 pkgs/applications/video/gpu-screen-recorder/default.nix
 delete mode 100644 pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder/package.nix

diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
deleted file mode 100644
index a508f27f8c48..000000000000
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  meson,
-  ninja,
-  addDriverRunpath,
-  pkg-config,
-  libXcomposite,
-  libpulseaudio,
-  dbus,
-  ffmpeg,
-  wayland,
-  vulkan-headers,
-  pipewire,
-  libdrm,
-  libva,
-  libglvnd,
-  libXdamage,
-  libXi,
-  libXrandr,
-  libXfixes,
-  wrapperDir ? "/run/wrappers/bin",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gpu-screen-recorder";
-  version = "5.2.0";
-
-  src = fetchurl {
-    url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-7aUW0WhoTpkJhj9WjjI2lnq+vOCG53vl/4DckHmLPBo=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-    meson
-    ninja
-  ];
-
-  buildInputs = [
-    libXcomposite
-    libpulseaudio
-    dbus
-    ffmpeg
-    pipewire
-    wayland
-    vulkan-headers
-    libdrm
-    libva
-    libXdamage
-    libXi
-    libXrandr
-    libXfixes
-  ];
-
-  mesonFlags = [
-    # Install the upstream systemd unit
-    (lib.mesonBool "systemd" true)
-    # Enable Wayland support
-    (lib.mesonBool "portal" true)
-    # Handle by the module
-    (lib.mesonBool "capabilities" false)
-    (lib.mesonBool "nvidia_suspend_fix" false)
-  ];
-
-  postInstall = ''
-    mkdir $out/bin/.wrapped
-    mv $out/bin/gpu-screen-recorder $out/bin/.wrapped/
-    makeWrapper "$out/bin/.wrapped/gpu-screen-recorder" "$out/bin/gpu-screen-recorder" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libglvnd
-          addDriverRunpath.driverLink
-        ]
-      }" \
-      --prefix PATH : "${wrapperDir}" \
-      --suffix PATH : "$out/bin"
-  '';
-
-  meta = {
-    description = "Screen recorder that has minimal impact on system performance by recording a window using the GPU only";
-    homepage = "https://git.dec05eba.com/gpu-screen-recorder/about/";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "gpu-screen-recorder";
-    maintainers = [ lib.maintainers.babbaj ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
deleted file mode 100644
index fe4b4a391135..000000000000
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  addDriverRunpath,
-  desktop-file-utils,
-  makeWrapper,
-  meson,
-  ninja,
-  gtk3,
-  libayatana-appindicator,
-  libpulseaudio,
-  libdrm,
-  gpu-screen-recorder,
-  libglvnd,
-  libX11,
-  libXrandr,
-  wayland,
-  wrapGAppsHook3,
-  wrapperDir ? "/run/wrappers/bin",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gpu-screen-recorder-gtk";
-  version = "5.1.6";
-
-  src = fetchurl {
-    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-op5cDILQglVAW/oajc0rdrMC02JZZ8bdER1B1qWPkSk=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    pkg-config
-    makeWrapper
-    meson
-    ninja
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libayatana-appindicator
-    libpulseaudio
-    libdrm
-    libX11
-    libXrandr
-    wayland
-  ];
-
-  preFixup =
-    let
-      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
-        inherit wrapperDir;
-      };
-    in
-    ''
-      gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
-      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
-      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libglvnd
-          addDriverRunpath.driverLink
-        ]
-      })
-    '';
-
-  meta = {
-    changelog = "https://git.dec05eba.com/gpu-screen-recorder-gtk/tree/com.dec05eba.gpu_screen_recorder.appdata.xml#n82";
-    description = "GTK frontend for gpu-screen-recorder.";
-    homepage = "https://git.dec05eba.com/gpu-screen-recorder-gtk/about/";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "gpu-screen-recorder-gtk";
-    maintainers = with lib.maintainers; [ babbaj ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
new file mode 100644
index 000000000000..fe4b4a391135
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  addDriverRunpath,
+  desktop-file-utils,
+  makeWrapper,
+  meson,
+  ninja,
+  gtk3,
+  libayatana-appindicator,
+  libpulseaudio,
+  libdrm,
+  gpu-screen-recorder,
+  libglvnd,
+  libX11,
+  libXrandr,
+  wayland,
+  wrapGAppsHook3,
+  wrapperDir ? "/run/wrappers/bin",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-screen-recorder-gtk";
+  version = "5.1.6";
+
+  src = fetchurl {
+    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
+    hash = "sha256-op5cDILQglVAW/oajc0rdrMC02JZZ8bdER1B1qWPkSk=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    pkg-config
+    makeWrapper
+    meson
+    ninja
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libayatana-appindicator
+    libpulseaudio
+    libdrm
+    libX11
+    libXrandr
+    wayland
+  ];
+
+  preFixup =
+    let
+      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
+        inherit wrapperDir;
+      };
+    in
+    ''
+      gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
+      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
+      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libglvnd
+          addDriverRunpath.driverLink
+        ]
+      })
+    '';
+
+  meta = {
+    changelog = "https://git.dec05eba.com/gpu-screen-recorder-gtk/tree/com.dec05eba.gpu_screen_recorder.appdata.xml#n82";
+    description = "GTK frontend for gpu-screen-recorder.";
+    homepage = "https://git.dec05eba.com/gpu-screen-recorder-gtk/about/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gpu-screen-recorder-gtk";
+    maintainers = with lib.maintainers; [ babbaj ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
new file mode 100644
index 000000000000..a508f27f8c48
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  meson,
+  ninja,
+  addDriverRunpath,
+  pkg-config,
+  libXcomposite,
+  libpulseaudio,
+  dbus,
+  ffmpeg,
+  wayland,
+  vulkan-headers,
+  pipewire,
+  libdrm,
+  libva,
+  libglvnd,
+  libXdamage,
+  libXi,
+  libXrandr,
+  libXfixes,
+  wrapperDir ? "/run/wrappers/bin",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-screen-recorder";
+  version = "5.2.0";
+
+  src = fetchurl {
+    url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
+    hash = "sha256-7aUW0WhoTpkJhj9WjjI2lnq+vOCG53vl/4DckHmLPBo=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    libXcomposite
+    libpulseaudio
+    dbus
+    ffmpeg
+    pipewire
+    wayland
+    vulkan-headers
+    libdrm
+    libva
+    libXdamage
+    libXi
+    libXrandr
+    libXfixes
+  ];
+
+  mesonFlags = [
+    # Install the upstream systemd unit
+    (lib.mesonBool "systemd" true)
+    # Enable Wayland support
+    (lib.mesonBool "portal" true)
+    # Handle by the module
+    (lib.mesonBool "capabilities" false)
+    (lib.mesonBool "nvidia_suspend_fix" false)
+  ];
+
+  postInstall = ''
+    mkdir $out/bin/.wrapped
+    mv $out/bin/gpu-screen-recorder $out/bin/.wrapped/
+    makeWrapper "$out/bin/.wrapped/gpu-screen-recorder" "$out/bin/gpu-screen-recorder" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libglvnd
+          addDriverRunpath.driverLink
+        ]
+      }" \
+      --prefix PATH : "${wrapperDir}" \
+      --suffix PATH : "$out/bin"
+  '';
+
+  meta = {
+    description = "Screen recorder that has minimal impact on system performance by recording a window using the GPU only";
+    homepage = "https://git.dec05eba.com/gpu-screen-recorder/about/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gpu-screen-recorder";
+    maintainers = [ lib.maintainers.babbaj ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5ba1e0e5305..d6f4ef3e193b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13336,12 +13336,6 @@ with pkgs;
     withDoc = true;
   };
 
-  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder { };
-
-  gpu-screen-recorder-gtk =
-    callPackage ../applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
-      { };
-
   gpxsee-qt5 = libsForQt5.callPackage ../applications/misc/gpxsee { };
 
   gpxsee-qt6 = qt6Packages.callPackage ../applications/misc/gpxsee { };
