From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] xapp: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:54 +0000
Message-ID: <327144.patch.508637b0e317@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/508637b0e31764d720e1deca193ce30578257751
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The timeshift changes are used to make by-name check happy.
* More by-name changes in the next commit.
---
 .../x11/desktop-managers/cinnamon.nix         |  2 +-
 .../lightdm-slick-greeter/default.nix         |  4 +-
 pkgs/applications/misc/sticky/default.nix     |  4 +-
 pkgs/applications/video/hypnotix/default.nix  |  4 +-
 pkgs/by-name/pi/pix/package.nix               |  4 +-
 pkgs/by-name/wa/warpinator/package.nix        |  4 +-
 pkgs/by-name/xa/xapp/package.nix              | 94 +++++++++++++++++++
 pkgs/by-name/xr/xreader/package.nix           |  4 +-
 pkgs/by-name/xv/xviewer/package.nix           |  5 +-
 pkgs/desktops/cinnamon/default.nix            |  4 +-
 pkgs/desktops/cinnamon/xapp/default.nix       | 94 -------------------
 pkgs/tools/bluetooth/blueberry/default.nix    |  4 +-
 pkgs/top-level/all-packages.nix               | 20 ++--
 pkgs/top-level/python-packages.nix            |  3 +-
 14 files changed, 126 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/xa/xapp/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/xapp/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index ae9d096721a1..62922ec8cd03 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -105,7 +105,7 @@ in
         cinnamon-common
         cinnamon-screensaver
         nemo-with-extensions
-        xapp
+        pkgs.xapp
       ];
       services.cinnamon.apps.enable = mkDefault true;
       services.gnome.evolution-data-server.enable = true;
diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
index d7054e6f4080..3718686494fe 100644
--- a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
+++ b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
@@ -7,7 +7,7 @@
 , python3
 , vala
 , wrapGAppsHook3
-, cinnamon
+, xapp
 , lightdm
 , gtk3
 , pixman
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cinnamon.xapp
+    xapp
     lightdm
     gtk3
     pixman
diff --git a/pkgs/applications/misc/sticky/default.nix b/pkgs/applications/misc/sticky/default.nix
index ce97e13b3f65..62b3b40f03b0 100644
--- a/pkgs/applications/misc/sticky/default.nix
+++ b/pkgs/applications/misc/sticky/default.nix
@@ -6,7 +6,7 @@
 , ninja
 , python3
 , wrapGAppsHook3
-, cinnamon
+, xapp
 , glib
 , gspell
 , gtk3
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cinnamon.xapp
+    xapp
     glib
     gspell
     gtk3
diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
index f9c5c2557f5c..4cf2af804fef 100644
--- a/pkgs/applications/video/hypnotix/default.nix
+++ b/pkgs/applications/video/hypnotix/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , substituteAll
-, cinnamon
+, xapp
 , circle-flags
 , gettext
 , gobject-introspection
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   dontWrapGApps = true;
 
   buildInputs = [
-    cinnamon.xapp
+    xapp
     python3 # for patchShebangs
   ];
 
diff --git a/pkgs/by-name/pi/pix/package.nix b/pkgs/by-name/pi/pix/package.nix
index 3060544e8471..ca16fe960dca 100644
--- a/pkgs/by-name/pi/pix/package.nix
+++ b/pkgs/by-name/pi/pix/package.nix
@@ -28,7 +28,7 @@
 , python3
 , desktop-file-utils
 , itstool
-, cinnamon
+, xapp
 }:
 
 stdenv.mkDerivation rec {
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libtiff
     libwebp
     libX11
-    cinnamon.xapp
+    xapp
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index 848db3aca897..0544858d66b7 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -7,7 +7,7 @@
 , python3
 , gtk3
 , gdk-pixbuf
-, cinnamon
+, xapp
 , wrapGAppsHook3
 , gettext
 , polkit
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     gtk3
     gdk-pixbuf
     pythonEnv
-    cinnamon.xapp
+    xapp
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/xa/xapp/package.nix b/pkgs/by-name/xa/xapp/package.nix
new file mode 100644
index 000000000000..d6f4536eef8b
--- /dev/null
+++ b/pkgs/by-name/xa/xapp/package.nix
@@ -0,0 +1,94 @@
+{ fetchFromGitHub
+, glib
+, gobject-introspection
+, gtk3
+, libgnomekbd
+, gdk-pixbuf
+, cairo
+, xorg
+, meson
+, ninja
+, pkg-config
+, python3
+, lib
+, stdenv
+, vala
+, wrapGAppsHook3
+, inxi
+, mate
+, dbus
+, libdbusmenu-gtk3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xapp";
+  version = "2.8.4";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-Q82UI2GEv2g01pcrvn8JBOf9FgjbG0c1qfSINx0CouQ=";
+  };
+
+  # Recommended by upstream, which enables the build of xapp-debug.
+  # https://github.com/linuxmint/xapp/issues/169#issuecomment-1574962071
+  mesonBuildType = "debugoptimized";
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    (python3.withPackages (ps: with ps; [
+      pygobject3
+      setproctitle # mate applet
+    ]))
+    libgnomekbd
+    gdk-pixbuf
+    xorg.libxkbfile
+    python3.pkgs.pygobject3 # for .pc file
+    mate.mate-panel # for gobject-introspection
+    dbus
+    libdbusmenu-gtk3
+  ];
+
+  # Requires in xapp.pc
+  propagatedBuildInputs = [
+    gtk3
+    cairo
+    glib
+  ];
+
+  mesonFlags = [
+    "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
+  ];
+
+  postPatch = ''
+    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
+    patchShebangs schemas/meson_install_schemas.py
+
+    # Patch pastebin & inxi location
+    sed "s|/usr/bin/pastebin|$out/bin/pastebin|" -i scripts/upload-system-info
+    sed "s|'inxi'|'${inxi}/bin/inxi'|" -i scripts/upload-system-info
+  '';
+
+  # Fix gtk3 module target dir. Proper upstream solution should be using define_variable.
+  PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/xapp";
+    description = "Cross-desktop libraries and common resources";
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index b7b966a3b069..94386d42815f 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -9,7 +9,7 @@
 , wrapGAppsHook3
 , libarchive
 , libxml2
-, cinnamon
+, xapp
 , meson
 , pkg-config
 , cairo
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     gtk3
-    cinnamon.xapp
+    xapp
     cairo
     libarchive
     libxml2
diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 5185934eb5eb..a00ef0bf6efe 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -22,6 +22,7 @@
 , wrapGAppsHook3
 , cinnamon
 , yelp-tools
+, xapp
 }:
 
 stdenv.mkDerivation rec {
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    cinnamon.cinnamon-desktop
     exempi
     gdk-pixbuf
     glib
@@ -59,8 +61,7 @@ stdenv.mkDerivation rec {
     libpeas
     librsvg
     libxml2
-    cinnamon.cinnamon-desktop
-    cinnamon.xapp
+    xapp
   ];
 
   meta = with lib; {
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index c5b52392da90..4fded020ef99 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -27,7 +27,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   nemo-python = callPackage ./nemo-extensions/nemo-python { };
   nemo-with-extensions = callPackage ./nemo/wrapper.nix { };
   muffin = callPackage ./muffin { };
-  xapp = callPackage ./xapp { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
@@ -43,7 +42,8 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-y-icons = lib.warn "cinnamon.mint-y-icons was moved to top-level. Please use pkgs.mint-y-icons directly." pkgs.mint-y-icons; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
-  xapps = pkgs.cinnamon.xapp; # added 2022-07-27
+  xapp = lib.warn "cinnamon.xapp was moved to top-level. Please use pkgs.xapp directly." pkgs.xapp; # Added on 2024-07-14
+  xapps = lib.warn "cinnamon.xapps was moved to top-level and renamed to pkgs.xapp." pkgs.xapp; # Added 2022-07-27
   xreader = lib.warn "cinnamon.xreader was moved to top-level. Please use pkgs.xreader directly." pkgs.xreader; # Added on 2024-07-14
   xviewer = lib.warn "cinnamon.xviewer was moved to top-level. Please use pkgs.xviewer directly." pkgs.xviewer; # Added on 2024-07-14
 }
diff --git a/pkgs/desktops/cinnamon/xapp/default.nix b/pkgs/desktops/cinnamon/xapp/default.nix
deleted file mode 100644
index d6f4536eef8b..000000000000
--- a/pkgs/desktops/cinnamon/xapp/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ fetchFromGitHub
-, glib
-, gobject-introspection
-, gtk3
-, libgnomekbd
-, gdk-pixbuf
-, cairo
-, xorg
-, meson
-, ninja
-, pkg-config
-, python3
-, lib
-, stdenv
-, vala
-, wrapGAppsHook3
-, inxi
-, mate
-, dbus
-, libdbusmenu-gtk3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xapp";
-  version = "2.8.4";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-Q82UI2GEv2g01pcrvn8JBOf9FgjbG0c1qfSINx0CouQ=";
-  };
-
-  # Recommended by upstream, which enables the build of xapp-debug.
-  # https://github.com/linuxmint/xapp/issues/169#issuecomment-1574962071
-  mesonBuildType = "debugoptimized";
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    (python3.withPackages (ps: with ps; [
-      pygobject3
-      setproctitle # mate applet
-    ]))
-    libgnomekbd
-    gdk-pixbuf
-    xorg.libxkbfile
-    python3.pkgs.pygobject3 # for .pc file
-    mate.mate-panel # for gobject-introspection
-    dbus
-    libdbusmenu-gtk3
-  ];
-
-  # Requires in xapp.pc
-  propagatedBuildInputs = [
-    gtk3
-    cairo
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
-  ];
-
-  postPatch = ''
-    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
-    patchShebangs schemas/meson_install_schemas.py
-
-    # Patch pastebin & inxi location
-    sed "s|/usr/bin/pastebin|$out/bin/pastebin|" -i scripts/upload-system-info
-    sed "s|'inxi'|'${inxi}/bin/inxi'|" -i scripts/upload-system-info
-  '';
-
-  # Fix gtk3 module target dir. Proper upstream solution should be using define_variable.
-  PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/xapp";
-    description = "Cross-desktop libraries and common resources";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/tools/bluetooth/blueberry/default.nix b/pkgs/tools/bluetooth/blueberry/default.nix
index 91305ec880d9..4b4786ac9a0d 100644
--- a/pkgs/tools/bluetooth/blueberry/default.nix
+++ b/pkgs/tools/bluetooth/blueberry/default.nix
@@ -2,7 +2,6 @@
 , lib
 , fetchFromGitHub
 , bluez-tools
-, cinnamon
 , gnome
 , gobject-introspection
 , libnotify
@@ -10,6 +9,7 @@
 , python3Packages
 , util-linux
 , wrapGAppsHook3
+, xapp
 }:
 
 stdenv.mkDerivation rec {
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     bluez-tools
-    cinnamon.xapp
     gnome.gnome-bluetooth_1_0
     libnotify
     python3Packages.python
     util-linux
+    xapp
   ];
 
   pythonPath = with python3Packages; [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a76e18645de1..ccae64164e1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34348,11 +34348,16 @@ with pkgs;
 
   timelimit = callPackage ../tools/misc/timelimit { };
 
-  timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { inherit (cinnamon) xapp; };
-
-  timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
-
-  timeshift-minimal = callPackage ../applications/backup/timeshift/minimal.nix { };
+  inherit
+    ({
+      timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { };
+      timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
+      timeshift-minimal = callPackage ../applications/backup/timeshift/minimal.nix { };
+    })
+    timeshift-unwrapped
+    timeshift
+    timeshift-minimal
+    ;
 
   timewarrior = callPackage ../applications/misc/timewarrior { };
 
@@ -35156,9 +35161,7 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xed-editor = callPackage ../applications/editors/xed-editor {
-    xapp = cinnamon.xapp;
-  };
+  xed-editor = callPackage ../applications/editors/xed-editor { };
 
   xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
 
@@ -35259,7 +35262,6 @@ with pkgs;
 
   xplayer = callPackage ../applications/video/xplayer {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad;
-    inherit (cinnamon) xapp;
   };
   libxplayer-plparser = callPackage ../applications/video/xplayer/plparser.nix { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 436a7e9bf3a5..b34b973628b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10398,8 +10398,7 @@ self: super: with self; {
 
   python-xapp = callPackage ../development/python-modules/python-xapp {
     inherit (pkgs.buildPackages) meson;
-    inherit (pkgs) gtk3 gobject-introspection polkit;
-    inherit (pkgs.cinnamon) xapp;
+    inherit (pkgs) gtk3 gobject-introspection polkit xapp;
   };
 
   python-tado = callPackage ../development/python-modules/python-tado { };
