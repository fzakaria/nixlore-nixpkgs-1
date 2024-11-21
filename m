From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] lutris: move to by-name
Date: Thu, 21 Nov 2024 07:28:31 +0000
Message-ID: <357786.patch.3fbecedae3d0@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/3fbecedae3d0222dcf29537447b337e1c19b7713
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 152 --------------------
 pkgs/applications/misc/lutris/fhsenv.nix  | 165 ----------------------
 pkgs/by-name/lu/lutris/fhsenv.nix         | 165 ++++++++++++++++++++++
 pkgs/by-name/lu/lutris/package.nix        | 152 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   1 -
 5 files changed, 317 insertions(+), 318 deletions(-)
 delete mode 100644 pkgs/applications/misc/lutris/default.nix
 delete mode 100644 pkgs/applications/misc/lutris/fhsenv.nix
 create mode 100644 pkgs/by-name/lu/lutris/fhsenv.nix
 create mode 100644 pkgs/by-name/lu/lutris/package.nix

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
deleted file mode 100644
index f01be485ae05..000000000000
--- a/pkgs/applications/misc/lutris/default.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{ buildPythonApplication
-, lib
-, fetchFromGitHub
-
-  # build inputs
-, atk
-, file
-, gdk-pixbuf
-, glib-networking
-, gnome-desktop
-, gobject-introspection
-, gst_all_1
-, gtk3
-, libnotify
-, pango
-, webkitgtk_4_0
-, wrapGAppsHook3
-
-  # check inputs
-, xvfb-run
-, nose2
-, flake8
-
-  # python dependencies
-, certifi
-, dbus-python
-, distro
-, evdev
-, lxml
-, pillow
-, pygobject3
-, pypresence
-, pyyaml
-, requests
-, protobuf
-, moddb
-
-  # commands that lutris needs
-, xrandr
-, pciutils
-, psmisc
-, mesa-demos
-, vulkan-tools
-, xboxdrv
-, pulseaudio
-, p7zip
-, xgamma
-, libstrangle
-, fluidsynth
-, xorgserver
-, xorg
-, util-linux
-}:
-
-let
-  # See lutris/util/linux.py
-  requiredTools = [
-    xrandr
-    pciutils
-    psmisc
-    mesa-demos
-    vulkan-tools
-    xboxdrv
-    pulseaudio
-    p7zip
-    xgamma
-    libstrangle
-    fluidsynth
-    xorgserver
-    xorg.setxkbmap
-    xorg.xkbcomp
-    # bypass mount suid wrapper which does not work in fhsenv
-    util-linux
-  ];
-in
-buildPythonApplication rec {
-  pname = "lutris-unwrapped";
-  version = "0.5.17";
-
-  src = fetchFromGitHub {
-    owner = "lutris";
-    repo = "lutris";
-    rev = "v${version}";
-    hash = "sha256-Tr5k5LU0s75+1B17oK8tlgA6SlS1SHyyLS6UBKadUmw=";
-  };
-
-  nativeBuildInputs = [ wrapGAppsHook3 gobject-introspection ];
-  buildInputs = [
-    atk
-    gdk-pixbuf
-    glib-networking
-    gnome-desktop
-    gtk3
-    libnotify
-    pango
-    webkitgtk_4_0
-  ] ++ (with gst_all_1; [
-    gst-libav
-    gst-plugins-bad
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gstreamer
-  ]);
-
-  # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
-  propagatedBuildInputs = [
-    certifi
-    dbus-python
-    distro
-    evdev
-    lxml
-    pillow
-    pygobject3
-    pypresence
-    pyyaml
-    requests
-    protobuf
-    moddb
-  ];
-
-  postPatch = ''
-    substituteInPlace lutris/util/magic.py \
-      --replace '"libmagic.so.1"' "'${lib.getLib file}/lib/libmagic.so.1'"
-  '';
-
-  nativeCheckInputs = [ xvfb-run nose2 flake8 ] ++ requiredTools;
-  checkPhase = ''
-    runHook preCheck
-
-    export HOME=$PWD
-    xvfb-run -s '-screen 0 800x600x24' make test
-
-    runHook postCheck
-  '';
-
-  # avoid double wrapping
-  dontWrapGApps = true;
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath requiredTools}"
-    "\${gappsWrapperArgs[@]}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://lutris.net";
-    description = "Open Source gaming platform for GNU/Linux";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ Madouura ];
-    platforms = platforms.linux;
-    mainProgram = "lutris";
-  };
-}
diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
deleted file mode 100644
index 4d894c6eb52c..000000000000
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{ lib, buildFHSEnv, lutris-unwrapped
-, extraPkgs ? pkgs: [ ]
-, extraLibraries ? pkgs: [ ]
-, steamSupport ? true
-}:
-
-let
-
-  qt5Deps = pkgs: with pkgs.qt5; [ qtbase qtmultimedia ];
-  gnomeDeps = pkgs: with pkgs; [ zenity gtksourceview gnome-desktop libgnome-keyring webkitgtk_4_0 ];
-  xorgDeps = pkgs: with pkgs.xorg; [
-    libX11 libXrender libXrandr libxcb libXmu libpthreadstubs libXext libXdmcp
-    libXxf86vm libXinerama libSM libXv libXaw libXi libXcursor libXcomposite
-    libXfixes libXtst libXScrnSaver libICE libXt
-  ];
-  gstreamerDeps = pkgs: with pkgs.gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-plugins-bad
-    gst-libav
-  ];
-
-in buildFHSEnv {
-  name = "lutris";
-
-  runScript = "lutris";
-
-  # Many native and WINE games need 32bit
-  multiArch = true;
-
-  targetPkgs = pkgs: with pkgs; [
-    lutris-unwrapped
-
-    # Adventure Game Studio
-    allegro dumb
-
-    # Battle.net
-    jansson
-
-    # Curl
-    libnghttp2
-
-    # Desmume
-    lua agg soundtouch openal desktop-file-utils atk
-
-    # DGen // TODO: libarchive is broken
-
-    # Dolphin
-    bluez ffmpeg gettext portaudio miniupnpc mbedtls_2 lzo sfml gsm
-    wavpack orc nettle gmp pcre vulkan-loader
-
-    # DOSBox
-    SDL_net SDL_sound
-
-    # GOG
-    glib-networking
-
-    # Higan // TODO: "higan is not available for the x86_64 architecture"
-
-    # Libretro
-    fluidsynth hidapi mesa libdrm
-
-    # MAME
-    fontconfig SDL2_ttf
-
-    # Mednafen
-    libglut mesa_glu
-
-    # MESS
-    expat
-
-    # Minecraft
-    nss
-
-    # Mupen64Plus
-    boost dash
-
-    # Overwatch 2
-    libunwind
-
-    # PPSSPP
-    glew snappy
-
-    # Redream // "redream is not available for the x86_64 architecture"
-
-
-    # rpcs3 // TODO: "error while loading shared libraries: libz.so.1..."
-    llvm
-
-    # ScummVM
-    nasm sndio
-
-    # ResidualVM is now merged with ScummVM and therefore does not exist anymore
-    flac
-
-    # Snes9x
-    libepoxy minizip
-
-    # Vice
-    bison flex
-
-    # WINE
-    xorg.xrandr perl which p7zip gnused gnugrep psmisc opencl-headers
-
-    # ZDOOM
-    soundfont-fluid bzip2 game-music-emu
-  ] ++ qt5Deps pkgs
-    ++ gnomeDeps pkgs
-    ++ lib.optional steamSupport pkgs.steam
-    ++ extraPkgs pkgs;
-
-  multiPkgs = pkgs: with pkgs; [
-    # Common
-    libsndfile libtheora libogg libvorbis libopus libGLU libpcap libpulseaudio
-    libao libevdev udev libgcrypt libxml2 libusb-compat-0_1 libpng libmpeg2 libv4l
-    libjpeg libxkbcommon libass libcdio libjack2 libsamplerate libzip libmad libaio
-    libcap libtiff libva libgphoto2 libxslt libsndfile giflib zlib glib
-    alsa-lib zziplib bash dbus keyutils zip cabextract freetype unzip coreutils
-    readline gcc SDL SDL2 curl graphite2 gtk2 gtk3 udev ncurses wayland libglvnd
-    vulkan-loader xdg-utils sqlite gnutls p11-kit libbsd harfbuzz
-
-    # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
-
-    # WINE
-    cups lcms2 mpg123 cairo unixODBC samba4 sane-backends openldap
-    ocl-icd util-linux libkrb5
-
-    # Proton
-    libselinux
-
-    # Winetricks
-    fribidi pango
-  ] ++ xorgDeps pkgs
-    ++ gstreamerDeps pkgs
-    ++ extraLibraries pkgs;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    ln -sf ${lutris-unwrapped}/share/applications $out/share
-    ln -sf ${lutris-unwrapped}/share/icons $out/share
-  '';
-
-  # allows for some gui applications to share IPC
-  # this fixes certain issues where they don't render correctly
-  unshareIpc = false;
-
-  # Some applications such as Natron need access to MIT-SHM or other
-  # shared memory mechanisms. Unsharing the pid namespace
-  # breaks the ability for application to reference shared memory.
-  unsharePid = false;
-
-  meta = {
-    inherit (lutris-unwrapped.meta)
-      homepage
-      description
-      platforms
-      license
-      maintainers
-      broken;
-
-    mainProgram = "lutris";
-  };
-}
diff --git a/pkgs/by-name/lu/lutris/fhsenv.nix b/pkgs/by-name/lu/lutris/fhsenv.nix
new file mode 100644
index 000000000000..4d894c6eb52c
--- /dev/null
+++ b/pkgs/by-name/lu/lutris/fhsenv.nix
@@ -0,0 +1,165 @@
+{ lib, buildFHSEnv, lutris-unwrapped
+, extraPkgs ? pkgs: [ ]
+, extraLibraries ? pkgs: [ ]
+, steamSupport ? true
+}:
+
+let
+
+  qt5Deps = pkgs: with pkgs.qt5; [ qtbase qtmultimedia ];
+  gnomeDeps = pkgs: with pkgs; [ zenity gtksourceview gnome-desktop libgnome-keyring webkitgtk_4_0 ];
+  xorgDeps = pkgs: with pkgs.xorg; [
+    libX11 libXrender libXrandr libxcb libXmu libpthreadstubs libXext libXdmcp
+    libXxf86vm libXinerama libSM libXv libXaw libXi libXcursor libXcomposite
+    libXfixes libXtst libXScrnSaver libICE libXt
+  ];
+  gstreamerDeps = pkgs: with pkgs.gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-bad
+    gst-libav
+  ];
+
+in buildFHSEnv {
+  name = "lutris";
+
+  runScript = "lutris";
+
+  # Many native and WINE games need 32bit
+  multiArch = true;
+
+  targetPkgs = pkgs: with pkgs; [
+    lutris-unwrapped
+
+    # Adventure Game Studio
+    allegro dumb
+
+    # Battle.net
+    jansson
+
+    # Curl
+    libnghttp2
+
+    # Desmume
+    lua agg soundtouch openal desktop-file-utils atk
+
+    # DGen // TODO: libarchive is broken
+
+    # Dolphin
+    bluez ffmpeg gettext portaudio miniupnpc mbedtls_2 lzo sfml gsm
+    wavpack orc nettle gmp pcre vulkan-loader
+
+    # DOSBox
+    SDL_net SDL_sound
+
+    # GOG
+    glib-networking
+
+    # Higan // TODO: "higan is not available for the x86_64 architecture"
+
+    # Libretro
+    fluidsynth hidapi mesa libdrm
+
+    # MAME
+    fontconfig SDL2_ttf
+
+    # Mednafen
+    libglut mesa_glu
+
+    # MESS
+    expat
+
+    # Minecraft
+    nss
+
+    # Mupen64Plus
+    boost dash
+
+    # Overwatch 2
+    libunwind
+
+    # PPSSPP
+    glew snappy
+
+    # Redream // "redream is not available for the x86_64 architecture"
+
+
+    # rpcs3 // TODO: "error while loading shared libraries: libz.so.1..."
+    llvm
+
+    # ScummVM
+    nasm sndio
+
+    # ResidualVM is now merged with ScummVM and therefore does not exist anymore
+    flac
+
+    # Snes9x
+    libepoxy minizip
+
+    # Vice
+    bison flex
+
+    # WINE
+    xorg.xrandr perl which p7zip gnused gnugrep psmisc opencl-headers
+
+    # ZDOOM
+    soundfont-fluid bzip2 game-music-emu
+  ] ++ qt5Deps pkgs
+    ++ gnomeDeps pkgs
+    ++ lib.optional steamSupport pkgs.steam
+    ++ extraPkgs pkgs;
+
+  multiPkgs = pkgs: with pkgs; [
+    # Common
+    libsndfile libtheora libogg libvorbis libopus libGLU libpcap libpulseaudio
+    libao libevdev udev libgcrypt libxml2 libusb-compat-0_1 libpng libmpeg2 libv4l
+    libjpeg libxkbcommon libass libcdio libjack2 libsamplerate libzip libmad libaio
+    libcap libtiff libva libgphoto2 libxslt libsndfile giflib zlib glib
+    alsa-lib zziplib bash dbus keyutils zip cabextract freetype unzip coreutils
+    readline gcc SDL SDL2 curl graphite2 gtk2 gtk3 udev ncurses wayland libglvnd
+    vulkan-loader xdg-utils sqlite gnutls p11-kit libbsd harfbuzz
+
+    # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
+
+    # WINE
+    cups lcms2 mpg123 cairo unixODBC samba4 sane-backends openldap
+    ocl-icd util-linux libkrb5
+
+    # Proton
+    libselinux
+
+    # Winetricks
+    fribidi pango
+  ] ++ xorgDeps pkgs
+    ++ gstreamerDeps pkgs
+    ++ extraLibraries pkgs;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -sf ${lutris-unwrapped}/share/applications $out/share
+    ln -sf ${lutris-unwrapped}/share/icons $out/share
+  '';
+
+  # allows for some gui applications to share IPC
+  # this fixes certain issues where they don't render correctly
+  unshareIpc = false;
+
+  # Some applications such as Natron need access to MIT-SHM or other
+  # shared memory mechanisms. Unsharing the pid namespace
+  # breaks the ability for application to reference shared memory.
+  unsharePid = false;
+
+  meta = {
+    inherit (lutris-unwrapped.meta)
+      homepage
+      description
+      platforms
+      license
+      maintainers
+      broken;
+
+    mainProgram = "lutris";
+  };
+}
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
new file mode 100644
index 000000000000..f01be485ae05
--- /dev/null
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -0,0 +1,152 @@
+{ buildPythonApplication
+, lib
+, fetchFromGitHub
+
+  # build inputs
+, atk
+, file
+, gdk-pixbuf
+, glib-networking
+, gnome-desktop
+, gobject-introspection
+, gst_all_1
+, gtk3
+, libnotify
+, pango
+, webkitgtk_4_0
+, wrapGAppsHook3
+
+  # check inputs
+, xvfb-run
+, nose2
+, flake8
+
+  # python dependencies
+, certifi
+, dbus-python
+, distro
+, evdev
+, lxml
+, pillow
+, pygobject3
+, pypresence
+, pyyaml
+, requests
+, protobuf
+, moddb
+
+  # commands that lutris needs
+, xrandr
+, pciutils
+, psmisc
+, mesa-demos
+, vulkan-tools
+, xboxdrv
+, pulseaudio
+, p7zip
+, xgamma
+, libstrangle
+, fluidsynth
+, xorgserver
+, xorg
+, util-linux
+}:
+
+let
+  # See lutris/util/linux.py
+  requiredTools = [
+    xrandr
+    pciutils
+    psmisc
+    mesa-demos
+    vulkan-tools
+    xboxdrv
+    pulseaudio
+    p7zip
+    xgamma
+    libstrangle
+    fluidsynth
+    xorgserver
+    xorg.setxkbmap
+    xorg.xkbcomp
+    # bypass mount suid wrapper which does not work in fhsenv
+    util-linux
+  ];
+in
+buildPythonApplication rec {
+  pname = "lutris-unwrapped";
+  version = "0.5.17";
+
+  src = fetchFromGitHub {
+    owner = "lutris";
+    repo = "lutris";
+    rev = "v${version}";
+    hash = "sha256-Tr5k5LU0s75+1B17oK8tlgA6SlS1SHyyLS6UBKadUmw=";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook3 gobject-introspection ];
+  buildInputs = [
+    atk
+    gdk-pixbuf
+    glib-networking
+    gnome-desktop
+    gtk3
+    libnotify
+    pango
+    webkitgtk_4_0
+  ] ++ (with gst_all_1; [
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
+  ]);
+
+  # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
+  propagatedBuildInputs = [
+    certifi
+    dbus-python
+    distro
+    evdev
+    lxml
+    pillow
+    pygobject3
+    pypresence
+    pyyaml
+    requests
+    protobuf
+    moddb
+  ];
+
+  postPatch = ''
+    substituteInPlace lutris/util/magic.py \
+      --replace '"libmagic.so.1"' "'${lib.getLib file}/lib/libmagic.so.1'"
+  '';
+
+  nativeCheckInputs = [ xvfb-run nose2 flake8 ] ++ requiredTools;
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME=$PWD
+    xvfb-run -s '-screen 0 800x600x24' make test
+
+    runHook postCheck
+  '';
+
+  # avoid double wrapping
+  dontWrapGApps = true;
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath requiredTools}"
+    "\${gappsWrapperArgs[@]}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://lutris.net";
+    description = "Open Source gaming platform for GNU/Linux";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ Madouura ];
+    platforms = platforms.linux;
+    mainProgram = "lutris";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 845eb470b14a..21f4903f166b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14887,7 +14887,6 @@ with pkgs;
   };
 
   lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris { };
-  lutris = callPackage ../applications/misc/lutris/fhsenv.nix { };
   lutris-free = lutris.override {
     steamSupport = false;
   };
