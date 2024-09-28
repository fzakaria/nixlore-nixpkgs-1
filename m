From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] entangle: move to by-name; nixfmt
Date: Sat, 28 Sep 2024 01:54:47 +0000
Message-ID: <344986.patch.062aaf4d907d@nixpkgs.nixlore.dev>
In-Reply-To: <344986@nixpkgs.nixlore.dev>
References: <344986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344986/commits/062aaf4d907d6348e0f15c97e308b5fd909f9650
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/entangle/default.nix | 138 ------------------
 pkgs/by-name/en/entangle/package.nix         | 140 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   4 -
 3 files changed, 140 insertions(+), 142 deletions(-)
 delete mode 100644 pkgs/applications/video/entangle/default.nix
 create mode 100644 pkgs/by-name/en/entangle/package.nix

diff --git a/pkgs/applications/video/entangle/default.nix b/pkgs/applications/video/entangle/default.nix
deleted file mode 100644
index c06513a0fc0c..000000000000
--- a/pkgs/applications/video/entangle/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, fetchpatch
-, itstool
-, libxml2
-, meson
-, ninja
-, perl
-, python3
-, pkgconf
-, wrapGAppsHook3
-, at-spi2-core
-, dbus
-, elfutils
-, libepoxy
-, gexiv2
-, glib
-, gobject-introspection
-, gst-plugins-base
-, gstreamer
-, gtk3
-, lcms2
-, libdatrie
-, libgphoto2
-, libgudev
-, libpeas
-, libraw
-, libselinux
-, libsepol
-, libthai
-, libunwind
-, libxkbcommon
-, orc
-, pcre
-, pcre2
-, udev
-, util-linux
-, xorg
-, zstd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "entangle";
-  version = "3.0";
-
-  src = fetchFromGitLab {
-    owner = "entangle";
-    repo = "entangle";
-    rev = "v${version}";
-    sha256 = "hz2WSDOjriQSavFlDT+35x1X5MeInq80ZrSP1WR/td0=";
-  };
-
-  patches = [
-    # Fix build with meson 0.61, can be removed on next update
-    # https://gitlab.com/entangle/entangle/-/issues/67
-    (fetchpatch {
-      url = "https://gitlab.com/entangle/entangle/-/commit/54795d275a93e94331a614c8712740fcedbdd4f0.patch";
-      sha256 = "iEgqGjKa0xwSdctwvNdEV361l9nx+bz53xn3fuDgtzY=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    itstool
-    glib
-    libxml2 # for xmllint
-    meson
-    ninja
-    perl # for pod2man and build scripts
-    python3 # for build scripts
-    pkgconf
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    at-spi2-core
-    dbus
-    libepoxy
-    elfutils
-    gexiv2
-    glib
-    gst-plugins-base
-    gstreamer
-    gtk3
-    lcms2
-    libdatrie
-    libgphoto2
-    libgudev
-    libpeas
-    libraw
-    libselinux
-    libsepol
-    libthai
-    libunwind
-    libxkbcommon
-    orc
-    pcre # required by libselinux before we USE_PCRE2
-    pcre2 # required by glib-2.0
-    udev
-    util-linux
-    zstd
-  ] ++ (with xorg; [
-    libXdmcp
-    libXtst
-  ]);
-
-  # Disable building of doc/reference since it requires network connection to render XML to HTML
-  # Patch build script shebangs
-  postPatch = ''
-    sed -i "/subdir('reference')/d" "docs/meson.build"
-    patchShebangs --build build-aux meson_post_install.py
-    sed -i meson_post_install.py \
-      -e "/print('Update icon cache...')/d" \
-      -e "/gtk-update-icon-cache/d"
-  '';
-
-  postInstall = ''
-    substituteInPlace "$out/share/applications/org.entangle_photo.Manager.desktop" \
-      --replace "Exec=entangle" "Exec=$out/bin/entangle"
-  '';
-
-  meta = with lib; {
-    description = "Tethered camera control and capture";
-    longDescription = ''
-      Entangle uses GTK and libgphoto2 to provide a graphical interface
-      for tethered photography with digital cameras.
-      It includes control over camera shooting and configuration settings
-      and 'hands off' shooting directly from the controlling computer.
-      This app can also serve as a camera app for mobile devices.
-    '';
-    homepage = "https://gitlab.com/entangle/entangle";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ShamrockLee ];
-    mainProgram = "entangle";
-  };
-}
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
new file mode 100644
index 000000000000..1a606e7a5fe1
--- /dev/null
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  itstool,
+  libxml2,
+  meson,
+  ninja,
+  perl,
+  python3,
+  pkgconf,
+  wrapGAppsHook3,
+  at-spi2-core,
+  dbus,
+  elfutils,
+  libepoxy,
+  gexiv2,
+  glib,
+  gobject-introspection,
+  gst_all_1,
+  gtk3,
+  lcms2,
+  libdatrie,
+  libgphoto2,
+  libgudev,
+  libpeas,
+  libraw,
+  libselinux,
+  libsepol,
+  libthai,
+  libunwind,
+  libxkbcommon,
+  orc,
+  pcre,
+  pcre2,
+  udev,
+  util-linux,
+  xorg,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "entangle";
+  version = "3.0";
+
+  src = fetchFromGitLab {
+    owner = "entangle";
+    repo = "entangle";
+    rev = "v${finalAttrs.version}";
+    sha256 = "hz2WSDOjriQSavFlDT+35x1X5MeInq80ZrSP1WR/td0=";
+  };
+
+  patches = [
+    # Fix build with meson 0.61, can be removed on next update
+    # https://gitlab.com/entangle/entangle/-/issues/67
+    (fetchpatch {
+      url = "https://gitlab.com/entangle/entangle/-/commit/54795d275a93e94331a614c8712740fcedbdd4f0.patch";
+      sha256 = "iEgqGjKa0xwSdctwvNdEV361l9nx+bz53xn3fuDgtzY=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    itstool
+    glib
+    libxml2 # for xmllint
+    meson
+    ninja
+    perl # for pod2man and build scripts
+    python3 # for build scripts
+    pkgconf
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs =
+    [
+      at-spi2-core
+      dbus
+      libepoxy
+      elfutils
+      gexiv2
+      glib
+      gst_all_1.gst-plugins-base
+      gst_all_1.gstreamer
+      gtk3
+      lcms2
+      libdatrie
+      libgphoto2
+      libgudev
+      libpeas
+      libraw
+      libselinux
+      libsepol
+      libthai
+      libunwind
+      libxkbcommon
+      orc
+      pcre # required by libselinux before we USE_PCRE2
+      pcre2 # required by glib-2.0
+      udev
+      util-linux
+      zstd
+    ]
+    ++ (with xorg; [
+      libXdmcp
+      libXtst
+    ]);
+
+  # Disable building of doc/reference since it requires network connection to render XML to HTML
+  # Patch build script shebangs
+  postPatch = ''
+    sed -i "/subdir('reference')/d" "docs/meson.build"
+    patchShebangs --build build-aux meson_post_install.py
+    sed -i meson_post_install.py \
+      -e "/print('Update icon cache...')/d" \
+      -e "/gtk-update-icon-cache/d"
+  '';
+
+  postInstall = ''
+    substituteInPlace "$out/share/applications/org.entangle_photo.Manager.desktop" \
+      --replace "Exec=entangle" "Exec=$out/bin/entangle"
+  '';
+
+  meta = {
+    description = "Tethered camera control and capture";
+    longDescription = ''
+      Entangle uses GTK and libgphoto2 to provide a graphical interface
+      for tethered photography with digital cameras.
+      It includes control over camera shooting and configuration settings
+      and 'hands off' shooting directly from the controlling computer.
+      This app can also serve as a camera app for mobile devices.
+    '';
+    homepage = "https://gitlab.com/entangle/entangle";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "entangle";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05c5985bd5c9..a54dc6632e5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29193,10 +29193,6 @@ with pkgs;
 
   enhanced-ctorrent = callPackage ../applications/networking/p2p/enhanced-ctorrent { };
 
-  entangle = callPackage ../applications/video/entangle {
-    inherit (gst_all_1) gstreamer gst-plugins-base;
-  };
-
   eolie = callPackage ../applications/networking/browsers/eolie { };
 
   eos-installer = callPackage ../applications/misc/eos-installer { };
