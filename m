From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] xviewer: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:41 +0000
Message-ID: <327144.patch.f81d4586f84a@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/f81d4586f84ae6a43e08abff2ab770192f27b1b1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xviewer/package.nix        | 74 +++++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix         |  2 +-
 pkgs/desktops/cinnamon/xviewer/default.nix | 75 ----------------------
 3 files changed, 75 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/xv/xviewer/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/xviewer/default.nix

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
new file mode 100644
index 000000000000..6319d431545e
--- /dev/null
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, docbook_xsl
+, exempi
+, gdk-pixbuf
+, glib
+, gobject-introspection
+, gtk3
+, gtk-doc
+, itstool
+, lcms2
+, libexif
+, libjpeg
+, libpeas
+, librsvg
+, libxml2
+, meson
+, ninja
+, pkg-config
+, python3
+, wrapGAppsHook3
+, cinnamon
+, yelp-tools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xviewer";
+  version = "3.4.5";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-J6KDkGPbcRBofsJVmd+1IEapSfSd3ftjz0AggvBI8ck=";
+  };
+
+  nativeBuildInputs = [
+    cinnamon.cinnamon-desktop
+    docbook_xsl
+    gdk-pixbuf
+    gobject-introspection
+    gtk-doc
+    itstool
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    exempi
+    glib
+    gtk3
+    lcms2
+    libexif
+    libjpeg
+    libpeas
+    librsvg
+    libxml2
+    cinnamon.xapp
+  ];
+
+  meta = with lib; {
+    description = "Generic image viewer from Linux Mint";
+    mainProgram = "xviewer";
+    homepage = "https://github.com/linuxmint/xviewer";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ tu-maurice ] ++ teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 9dad36305ba1..56c39b62257e 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -47,7 +47,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-y-icons = callPackage ./mint-y-icons { };
   muffin = callPackage ./muffin { };
   xapp = callPackage ./xapp { };
-  xviewer = callPackage ./xviewer { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
@@ -55,4 +54,5 @@ lib.makeScope pkgs.newScope (self: with self; {
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
   xapps = pkgs.cinnamon.xapp; # added 2022-07-27
   xreader = lib.warn "cinnamon.xreader was moved to top-level. Please use pkgs.xreader directly." pkgs.xreader; # Added on 2024-07-14
+  xviewer = lib.warn "cinnamon.xviewer was moved to top-level. Please use pkgs.xviewer directly." pkgs.xviewer; # Added on 2024-07-14
 }
diff --git a/pkgs/desktops/cinnamon/xviewer/default.nix b/pkgs/desktops/cinnamon/xviewer/default.nix
deleted file mode 100644
index 5f45ed4f6bfa..000000000000
--- a/pkgs/desktops/cinnamon/xviewer/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cinnamon-desktop
-, docbook_xsl
-, exempi
-, gdk-pixbuf
-, glib
-, gobject-introspection
-, gtk3
-, gtk-doc
-, itstool
-, lcms2
-, libexif
-, libjpeg
-, libpeas
-, librsvg
-, libxml2
-, meson
-, ninja
-, pkg-config
-, python3
-, wrapGAppsHook3
-, xapp
-, yelp-tools
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xviewer";
-  version = "3.4.5";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-J6KDkGPbcRBofsJVmd+1IEapSfSd3ftjz0AggvBI8ck=";
-  };
-
-  nativeBuildInputs = [
-    cinnamon-desktop
-    docbook_xsl
-    gdk-pixbuf
-    gobject-introspection
-    gtk-doc
-    itstool
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    exempi
-    glib
-    gtk3
-    lcms2
-    libexif
-    libjpeg
-    libpeas
-    librsvg
-    libxml2
-    xapp
-  ];
-
-  meta = with lib; {
-    description = "Generic image viewer from Linux Mint";
-    mainProgram = "xviewer";
-    homepage = "https://github.com/linuxmint/xviewer";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ tu-maurice ] ++ teams.cinnamon.members;
-  };
-}
