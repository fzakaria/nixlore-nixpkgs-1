From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] bottles: move to by-name
Date: Thu, 21 Nov 2024 07:28:24 +0000
Message-ID: <357786.patch.df2d3800c5b5@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/df2d3800c5b5675929cccf0b222669e76a6988bb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix    | 119 ---------------
 pkgs/applications/misc/bottles/fhsenv.nix     | 135 ------------------
 .../misc/bottles/vulkan_icd.patch             |  15 --
 pkgs/by-name/bo/bottles/fhsenv.nix            | 135 ++++++++++++++++++
 pkgs/by-name/bo/bottles/package.nix           | 119 +++++++++++++++
 pkgs/by-name/bo/bottles/vulkan_icd.patch      |  15 ++
 pkgs/top-level/all-packages.nix               |   1 -
 7 files changed, 269 insertions(+), 270 deletions(-)
 delete mode 100644 pkgs/applications/misc/bottles/default.nix
 delete mode 100644 pkgs/applications/misc/bottles/fhsenv.nix
 delete mode 100644 pkgs/applications/misc/bottles/vulkan_icd.patch
 create mode 100644 pkgs/by-name/bo/bottles/fhsenv.nix
 create mode 100644 pkgs/by-name/bo/bottles/package.nix
 create mode 100644 pkgs/by-name/bo/bottles/vulkan_icd.patch

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
deleted file mode 100644
index bc9d3cb2e444..000000000000
--- a/pkgs/applications/misc/bottles/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  python3Packages,
-  blueprint-compiler,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  appstream-glib,
-  desktop-file-utils,
-  librsvg,
-  gtk4,
-  gtksourceview5,
-  libadwaita,
-  cabextract,
-  p7zip,
-  xdpyinfo,
-  imagemagick,
-  lsb-release,
-  pciutils,
-  procps,
-  gamescope,
-  mangohud,
-  vkbasalt-cli,
-  vmtouch,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "bottles-unwrapped";
-  version = "51.13";
-
-  src = fetchFromGitHub {
-    owner = "bottlesdevs";
-    repo = "bottles";
-    rev = version;
-    hash = "sha256-ZcUevGY81H3ATTk390ojBp/4zBE2Lui7Qa+Qe8B0XL4=";
-  };
-
-  patches = [ ./vulkan_icd.patch ];
-
-  # https://github.com/bottlesdevs/Bottles/wiki/Packaging
-  nativeBuildInputs = [
-    blueprint-compiler
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gtk4 # gtk4-update-icon-cache
-    appstream-glib
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    librsvg
-    gtk4
-    gtksourceview5
-    libadwaita
-  ];
-
-  propagatedBuildInputs =
-    with python3Packages;
-    [
-      pathvalidate
-      pycurl
-      pyyaml
-      requests
-      pygobject3
-      patool
-      markdown
-      fvs
-      pefile
-      urllib3
-      chardet
-      certifi
-      idna
-      orjson
-      icoextract
-    ]
-    ++ [
-      cabextract
-      p7zip
-      xdpyinfo
-      imagemagick
-      vkbasalt-cli
-
-      gamescope
-      mangohud
-      vmtouch
-
-      # Undocumented (subprocess.Popen())
-      lsb-release
-      pciutils
-      procps
-    ];
-
-  format = "other";
-  dontWrapGApps = true; # prevent double wrapping
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Easy-to-use wineprefix manager";
-    homepage = "https://usebottles.com/";
-    downloadPage = "https://github.com/bottlesdevs/Bottles/releases";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
-      psydvl
-      shamilton
-    ];
-    platforms = platforms.linux;
-    mainProgram = "bottles";
-  };
-}
diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
deleted file mode 100644
index 1bd476a136c6..000000000000
--- a/pkgs/applications/misc/bottles/fhsenv.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  buildFHSEnv,
-  symlinkJoin,
-  bottles-unwrapped,
-  extraPkgs ? pkgs: [ ],
-  extraLibraries ? pkgs: [ ],
-}:
-
-let
-  fhsEnv = {
-    # Many WINE games need 32bit
-    multiArch = true;
-
-    targetPkgs =
-      pkgs:
-      with pkgs;
-      [
-        bottles-unwrapped
-        # This only allows to enable the toggle, vkBasalt won't work if not installed with environment.systemPackages (or nix-env)
-        # See https://github.com/bottlesdevs/Bottles/issues/2401
-        vkbasalt
-      ]
-      ++ extraPkgs pkgs;
-
-    multiPkgs =
-      let
-        xorgDeps =
-          pkgs: with pkgs.xorg; [
-            libpthreadstubs
-            libSM
-            libX11
-            libXaw
-            libxcb
-            libXcomposite
-            libXcursor
-            libXdmcp
-            libXext
-            libXi
-            libXinerama
-            libXmu
-            libXrandr
-            libXrender
-            libXv
-            libXxf86vm
-          ];
-        gstreamerDeps =
-          pkgs: with pkgs.gst_all_1; [
-            gstreamer
-            gst-plugins-base
-            gst-plugins-good
-            gst-plugins-ugly
-            gst-plugins-bad
-            gst-libav
-          ];
-      in
-      pkgs:
-      with pkgs;
-      [
-        # https://wiki.winehq.org/Building_Wine
-        alsa-lib
-        cups
-        dbus
-        fontconfig
-        freetype
-        glib
-        gnutls
-        libglvnd
-        gsm
-        libgphoto2
-        libjpeg_turbo
-        libkrb5
-        libpcap
-        libpng
-        libpulseaudio
-        libtiff
-        libunwind
-        libusb1
-        libv4l
-        libxml2
-        mpg123
-        ocl-icd
-        openldap
-        samba4
-        sane-backends
-        SDL2
-        udev
-        vulkan-loader
-
-        # https://www.gloriouseggroll.tv/how-to-get-out-of-wine-dependency-hell/
-        alsa-plugins
-        dosbox
-        giflib
-        gtk3
-        libva
-        libxslt
-        ncurses
-        openal
-
-        # Steam runtime
-        libgcrypt
-        libgpg-error
-        p11-kit
-        zlib # Freetype
-      ]
-      ++ xorgDeps pkgs
-      ++ gstreamerDeps pkgs
-      ++ extraLibraries pkgs;
-  };
-in
-symlinkJoin {
-  name = "bottles";
-  paths = [
-    (buildFHSEnv (
-      fhsEnv
-      // {
-        name = "bottles";
-        runScript = "bottles";
-      }
-    ))
-    (buildFHSEnv (
-      fhsEnv
-      // {
-        name = "bottles-cli";
-        runScript = "bottles-cli";
-      }
-    ))
-  ];
-  postBuild = ''
-    mkdir -p $out/share
-    ln -s ${bottles-unwrapped}/share/applications $out/share
-    ln -s ${bottles-unwrapped}/share/icons $out/share
-  '';
-
-  inherit (bottles-unwrapped) meta;
-}
diff --git a/pkgs/applications/misc/bottles/vulkan_icd.patch b/pkgs/applications/misc/bottles/vulkan_icd.patch
deleted file mode 100644
index e1c402727d89..000000000000
--- a/pkgs/applications/misc/bottles/vulkan_icd.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/bottles/backend/utils/vulkan.py b/bottles/backend/utils/vulkan.py
-index 6673493..9191004 100644
---- a/bottles/backend/utils/vulkan.py
-+++ b/bottles/backend/utils/vulkan.py
-@@ -28,7 +28,9 @@ class VulkanUtils:
-         "/usr/share/vulkan",
-         "/etc/vulkan",
-         "/usr/local/share/vulkan",
--        "/usr/local/etc/vulkan",
-+        "/usr/local/etc/vulkan",
-+        "/run/opengl-driver/share/vulkan",
-+        "/run/opengl-driver-32/share/vulkan",
-     ]
-     if "FLATPAK_ID" in os.environ:
-         __vk_icd_dirs += [
diff --git a/pkgs/by-name/bo/bottles/fhsenv.nix b/pkgs/by-name/bo/bottles/fhsenv.nix
new file mode 100644
index 000000000000..1bd476a136c6
--- /dev/null
+++ b/pkgs/by-name/bo/bottles/fhsenv.nix
@@ -0,0 +1,135 @@
+{
+  buildFHSEnv,
+  symlinkJoin,
+  bottles-unwrapped,
+  extraPkgs ? pkgs: [ ],
+  extraLibraries ? pkgs: [ ],
+}:
+
+let
+  fhsEnv = {
+    # Many WINE games need 32bit
+    multiArch = true;
+
+    targetPkgs =
+      pkgs:
+      with pkgs;
+      [
+        bottles-unwrapped
+        # This only allows to enable the toggle, vkBasalt won't work if not installed with environment.systemPackages (or nix-env)
+        # See https://github.com/bottlesdevs/Bottles/issues/2401
+        vkbasalt
+      ]
+      ++ extraPkgs pkgs;
+
+    multiPkgs =
+      let
+        xorgDeps =
+          pkgs: with pkgs.xorg; [
+            libpthreadstubs
+            libSM
+            libX11
+            libXaw
+            libxcb
+            libXcomposite
+            libXcursor
+            libXdmcp
+            libXext
+            libXi
+            libXinerama
+            libXmu
+            libXrandr
+            libXrender
+            libXv
+            libXxf86vm
+          ];
+        gstreamerDeps =
+          pkgs: with pkgs.gst_all_1; [
+            gstreamer
+            gst-plugins-base
+            gst-plugins-good
+            gst-plugins-ugly
+            gst-plugins-bad
+            gst-libav
+          ];
+      in
+      pkgs:
+      with pkgs;
+      [
+        # https://wiki.winehq.org/Building_Wine
+        alsa-lib
+        cups
+        dbus
+        fontconfig
+        freetype
+        glib
+        gnutls
+        libglvnd
+        gsm
+        libgphoto2
+        libjpeg_turbo
+        libkrb5
+        libpcap
+        libpng
+        libpulseaudio
+        libtiff
+        libunwind
+        libusb1
+        libv4l
+        libxml2
+        mpg123
+        ocl-icd
+        openldap
+        samba4
+        sane-backends
+        SDL2
+        udev
+        vulkan-loader
+
+        # https://www.gloriouseggroll.tv/how-to-get-out-of-wine-dependency-hell/
+        alsa-plugins
+        dosbox
+        giflib
+        gtk3
+        libva
+        libxslt
+        ncurses
+        openal
+
+        # Steam runtime
+        libgcrypt
+        libgpg-error
+        p11-kit
+        zlib # Freetype
+      ]
+      ++ xorgDeps pkgs
+      ++ gstreamerDeps pkgs
+      ++ extraLibraries pkgs;
+  };
+in
+symlinkJoin {
+  name = "bottles";
+  paths = [
+    (buildFHSEnv (
+      fhsEnv
+      // {
+        name = "bottles";
+        runScript = "bottles";
+      }
+    ))
+    (buildFHSEnv (
+      fhsEnv
+      // {
+        name = "bottles-cli";
+        runScript = "bottles-cli";
+      }
+    ))
+  ];
+  postBuild = ''
+    mkdir -p $out/share
+    ln -s ${bottles-unwrapped}/share/applications $out/share
+    ln -s ${bottles-unwrapped}/share/icons $out/share
+  '';
+
+  inherit (bottles-unwrapped) meta;
+}
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
new file mode 100644
index 000000000000..bc9d3cb2e444
--- /dev/null
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  python3Packages,
+  blueprint-compiler,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  appstream-glib,
+  desktop-file-utils,
+  librsvg,
+  gtk4,
+  gtksourceview5,
+  libadwaita,
+  cabextract,
+  p7zip,
+  xdpyinfo,
+  imagemagick,
+  lsb-release,
+  pciutils,
+  procps,
+  gamescope,
+  mangohud,
+  vkbasalt-cli,
+  vmtouch,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bottles-unwrapped";
+  version = "51.13";
+
+  src = fetchFromGitHub {
+    owner = "bottlesdevs";
+    repo = "bottles";
+    rev = version;
+    hash = "sha256-ZcUevGY81H3ATTk390ojBp/4zBE2Lui7Qa+Qe8B0XL4=";
+  };
+
+  patches = [ ./vulkan_icd.patch ];
+
+  # https://github.com/bottlesdevs/Bottles/wiki/Packaging
+  nativeBuildInputs = [
+    blueprint-compiler
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gtk4 # gtk4-update-icon-cache
+    appstream-glib
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    librsvg
+    gtk4
+    gtksourceview5
+    libadwaita
+  ];
+
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      pathvalidate
+      pycurl
+      pyyaml
+      requests
+      pygobject3
+      patool
+      markdown
+      fvs
+      pefile
+      urllib3
+      chardet
+      certifi
+      idna
+      orjson
+      icoextract
+    ]
+    ++ [
+      cabextract
+      p7zip
+      xdpyinfo
+      imagemagick
+      vkbasalt-cli
+
+      gamescope
+      mangohud
+      vmtouch
+
+      # Undocumented (subprocess.Popen())
+      lsb-release
+      pciutils
+      procps
+    ];
+
+  format = "other";
+  dontWrapGApps = true; # prevent double wrapping
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "Easy-to-use wineprefix manager";
+    homepage = "https://usebottles.com/";
+    downloadPage = "https://github.com/bottlesdevs/Bottles/releases";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      psydvl
+      shamilton
+    ];
+    platforms = platforms.linux;
+    mainProgram = "bottles";
+  };
+}
diff --git a/pkgs/by-name/bo/bottles/vulkan_icd.patch b/pkgs/by-name/bo/bottles/vulkan_icd.patch
new file mode 100644
index 000000000000..e1c402727d89
--- /dev/null
+++ b/pkgs/by-name/bo/bottles/vulkan_icd.patch
@@ -0,0 +1,15 @@
+diff --git a/bottles/backend/utils/vulkan.py b/bottles/backend/utils/vulkan.py
+index 6673493..9191004 100644
+--- a/bottles/backend/utils/vulkan.py
++++ b/bottles/backend/utils/vulkan.py
+@@ -28,7 +28,9 @@ class VulkanUtils:
+         "/usr/share/vulkan",
+         "/etc/vulkan",
+         "/usr/local/share/vulkan",
+-        "/usr/local/etc/vulkan",
++        "/usr/local/etc/vulkan",
++        "/run/opengl-driver/share/vulkan",
++        "/run/opengl-driver-32/share/vulkan",
+     ]
+     if "FLATPAK_ID" in os.environ:
+         __vk_icd_dirs += [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a1b226147f4..3b5e37858fb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13561,7 +13561,6 @@ with pkgs;
 
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans { };
 
-  bottles = callPackage ../applications/misc/bottles/fhsenv.nix { };
 
   bottles-unwrapped = callPackage ../applications/misc/bottles { };
 
