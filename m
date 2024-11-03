From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bottles: move to pkgs/by-name
Date: Sun, 03 Nov 2024 21:08:05 +0000
Message-ID: <353501.patch.b1a9ea361136@nixpkgs.nixlore.dev>
In-Reply-To: <353501@nixpkgs.nixlore.dev>
References: <353501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353501/commits/b1a9ea361136e9207ab31320cd43a4c039a13385
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix    | 120 ----------------
 pkgs/applications/misc/bottles/fhsenv.nix     | 135 ------------------
 .../misc/bottles/vulkan_icd.patch             |  15 --
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 120 ++++++++++++++++
 .../bo/bottles-unwrapped/vulkan_icd.patch     |  15 ++
 pkgs/by-name/bo/bottles/package.nix           | 135 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 270 insertions(+), 274 deletions(-)
 delete mode 100644 pkgs/applications/misc/bottles/default.nix
 delete mode 100644 pkgs/applications/misc/bottles/fhsenv.nix
 delete mode 100644 pkgs/applications/misc/bottles/vulkan_icd.patch
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/package.nix
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
 create mode 100644 pkgs/by-name/bo/bottles/package.nix

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
deleted file mode 100644
index c6aa927e1c02..000000000000
--- a/pkgs/applications/misc/bottles/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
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
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "bottles-unwrapped";
-  version = "51.15";
-
-  src = fetchFromGitHub {
-    owner = "bottlesdevs";
-    repo = "bottles";
-    rev = "refs/tags/${version}";
-    hash = "sha256-HjGAeIh9s7xWBy35Oj66tCtgKCd/DpHg1sMPsdjWKDs=";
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
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Easy-to-use wineprefix manager";
-    homepage = "https://usebottles.com/";
-    downloadPage = "https://github.com/bottlesdevs/Bottles/releases";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      psydvl
-      shamilton
-      Gliczy
-    ];
-    platforms = lib.platforms.linux;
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
diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
new file mode 100644
index 000000000000..c6aa927e1c02
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  fetchFromGitHub,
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
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bottles-unwrapped";
+  version = "51.15";
+
+  src = fetchFromGitHub {
+    owner = "bottlesdevs";
+    repo = "bottles";
+    rev = "refs/tags/${version}";
+    hash = "sha256-HjGAeIh9s7xWBy35Oj66tCtgKCd/DpHg1sMPsdjWKDs=";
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easy-to-use wineprefix manager";
+    homepage = "https://usebottles.com/";
+    downloadPage = "https://github.com/bottlesdevs/Bottles/releases";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      psydvl
+      shamilton
+      Gliczy
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "bottles";
+  };
+}
diff --git a/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch b/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
new file mode 100644
index 000000000000..e1c402727d89
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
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
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
new file mode 100644
index 000000000000..1bd476a136c6
--- /dev/null
+++ b/pkgs/by-name/bo/bottles/package.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 930d24a9eb82..23429d8e6dbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13603,10 +13603,6 @@ with pkgs;
 
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans { };
 
-  bottles = callPackage ../applications/misc/bottles/fhsenv.nix { };
-
-  bottles-unwrapped = callPackage ../applications/misc/bottles { };
-
   breezy = with python3Packages; toPythonApplication breezy;
 
   cage = callPackage ../applications/window-managers/cage {
