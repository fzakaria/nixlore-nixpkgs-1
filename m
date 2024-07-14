From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] pix: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:38 +0000
Message-ID: <327144.patch.00258aaa8573@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/00258aaa85731e201aaf93f00f12a5de8d8ca753
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pix/package.nix        | 108 +++++++++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix     |   2 +-
 pkgs/desktops/cinnamon/pix/default.nix | 108 -------------------------
 3 files changed, 109 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/pi/pix/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/pix/default.nix

diff --git a/pkgs/by-name/pi/pix/package.nix b/pkgs/by-name/pi/pix/package.nix
new file mode 100644
index 000000000000..3060544e8471
--- /dev/null
+++ b/pkgs/by-name/pi/pix/package.nix
@@ -0,0 +1,108 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, meson
+, ninja
+, brasero
+, colord
+, exiv2
+, libheif
+, libjpeg
+, libjxl
+, libtiff
+, gst_all_1
+, libraw
+, libsecret
+, glib
+, gtk3
+, gsettings-desktop-schemas
+, librsvg
+, libwebp
+, libX11
+, lcms2
+, bison
+, flex
+, wrapGAppsHook3
+, shared-mime-info
+, python3
+, desktop-file-utils
+, itstool
+, cinnamon
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pix";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Ra+5hXSNPRc2LvTeEYwg1xSnIYgrpfvTrpPwzuTXhdU=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    desktop-file-utils
+    flex
+    itstool
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    brasero
+    colord
+    exiv2
+    glib
+    gsettings-desktop-schemas
+    gst_all_1.gst-plugins-base
+    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gtk3
+    lcms2
+    libheif
+    libjpeg
+    libjxl
+    libraw
+    librsvg
+    libsecret
+    libtiff
+    libwebp
+    libX11
+    cinnamon.xapp
+  ];
+
+  postPatch = ''
+    chmod +x pix/make-pix-h.py
+
+    patchShebangs data/gschemas/make-enums.py \
+      pix/make-pix-h.py \
+      po/make-potfiles-in.py \
+      postinstall.py \
+      pix/make-authors-tab.py
+  '';
+
+  # Avoid direct dependency on webkit2gtk-4.0
+  # https://fedoraproject.org/wiki/Changes/Remove_webkit2gtk-4.0_API_Version
+  mesonFlags = [ "-Dwebservices=false" ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
+  '';
+
+  meta = with lib; {
+    description = "Generic image viewer from Linux Mint";
+    mainProgram = "pix";
+    homepage = "https://github.com/linuxmint/pix";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index fadc269a6382..b1f4a5bac34a 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -46,7 +46,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-x-icons = callPackage ./mint-x-icons { };
   mint-y-icons = callPackage ./mint-y-icons { };
   muffin = callPackage ./muffin { };
-  pix = callPackage ./pix { };
   xapp = callPackage ./xapp { };
   warpinator = callPackage ./warpinator { };
   xreader = callPackage ./xreader { };
@@ -54,5 +53,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
+  pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   xapps = pkgs.cinnamon.xapp; # added 2022-07-27
 }
diff --git a/pkgs/desktops/cinnamon/pix/default.nix b/pkgs/desktops/cinnamon/pix/default.nix
deleted file mode 100644
index ca16fe960dca..000000000000
--- a/pkgs/desktops/cinnamon/pix/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, pkg-config
-, meson
-, ninja
-, brasero
-, colord
-, exiv2
-, libheif
-, libjpeg
-, libjxl
-, libtiff
-, gst_all_1
-, libraw
-, libsecret
-, glib
-, gtk3
-, gsettings-desktop-schemas
-, librsvg
-, libwebp
-, libX11
-, lcms2
-, bison
-, flex
-, wrapGAppsHook3
-, shared-mime-info
-, python3
-, desktop-file-utils
-, itstool
-, xapp
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pix";
-  version = "3.4.2";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-Ra+5hXSNPRc2LvTeEYwg1xSnIYgrpfvTrpPwzuTXhdU=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    desktop-file-utils
-    flex
-    itstool
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    brasero
-    colord
-    exiv2
-    glib
-    gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gtk3
-    lcms2
-    libheif
-    libjpeg
-    libjxl
-    libraw
-    librsvg
-    libsecret
-    libtiff
-    libwebp
-    libX11
-    xapp
-  ];
-
-  postPatch = ''
-    chmod +x pix/make-pix-h.py
-
-    patchShebangs data/gschemas/make-enums.py \
-      pix/make-pix-h.py \
-      po/make-potfiles-in.py \
-      postinstall.py \
-      pix/make-authors-tab.py
-  '';
-
-  # Avoid direct dependency on webkit2gtk-4.0
-  # https://fedoraproject.org/wiki/Changes/Remove_webkit2gtk-4.0_API_Version
-  mesonFlags = [ "-Dwebservices=false" ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
-  '';
-
-  meta = with lib; {
-    description = "Generic image viewer from Linux Mint";
-    mainProgram = "pix";
-    homepage = "https://github.com/linuxmint/pix";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
