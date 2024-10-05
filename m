From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glom: move to by-name; nixfmt
Date: Sat, 05 Oct 2024 14:53:46 +0000
Message-ID: <346684.patch.5de60505743f@nixpkgs.nixlore.dev>
In-Reply-To: <346684@nixpkgs.nixlore.dev>
References: <346684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346684/commits/5de60505743fe68c1243a4ec9181ffdfbf6fa097
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/glom/default.nix | 132 ---------------------
 pkgs/by-name/gl/glom/package.nix        | 151 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 151 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/applications/misc/glom/default.nix
 create mode 100644 pkgs/by-name/gl/glom/package.nix

diff --git a/pkgs/applications/misc/glom/default.nix b/pkgs/applications/misc/glom/default.nix
deleted file mode 100644
index 9d6c9f09dc96..000000000000
--- a/pkgs/applications/misc/glom/default.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, pkg-config
-, autoconf
-, automake
-, libtool
-, mm-common
-, intltool
-, itstool
-, doxygen
-, graphviz
-, makeFontsConf
-, freefont_ttf
-, boost
-, libxmlxx3
-, libxslt
-, libgdamm
-, libarchive
-, libepc
-, python3
-, ncurses
-, glibmm
-, gtk3
-, openssl
-, gtkmm3
-, goocanvasmm2
-, evince
-, isocodes
-, gtksourceview
-, gtksourceviewmm
-, postgresql_15
-, gobject-introspection
-, yelp-tools
-, wrapGAppsHook3
-}:
-
-let
-  gda = libgdamm.override {
-    mysqlSupport = true;
-    postgresSupport = true;
-  };
-  python = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
-  sphinx-build = python3.pkgs.sphinx.overrideAttrs (super: {
-    postFixup = super.postFixup or "" + ''
-      # Do not propagate Python
-      rm $out/nix-support/propagated-build-inputs
-    '';
-  });
-  boost_python = boost.override { enablePython = true; inherit python; };
-in stdenv.mkDerivation rec {
-  pname = "glom";
-  version = "1.32.0";
-
-  outputs = [ "out" "lib" "dev" "doc" "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1wcd4kd3crwqjv0jfp73jkyyf5ws8mvykg37kqxmcb58piz21gsk";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    libtool
-    mm-common
-    intltool
-    yelp-tools
-    itstool
-    doxygen
-    graphviz
-    sphinx-build
-    wrapGAppsHook3
-    gobject-introspection # for setup hook
-  ];
-
-  buildInputs = [
-    boost_python
-    glibmm
-    gtk3
-    openssl
-    libxmlxx3
-    libxslt
-    gda
-    libarchive
-    libepc
-    python
-    ncurses # for python
-    gtkmm3
-    goocanvasmm2
-    evince
-    isocodes
-    python3.pkgs.pygobject3
-    gtksourceview
-    gtksourceviewmm
-    postgresql_15 # for postgresql utils
-  ];
-
-  enableParallelBuilding = true;
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  configureFlags = [
-    "--with-boost-python=boost_python${lib.versions.major python3.version}${lib.versions.minor python3.version}"
-    "--with-postgres-utils=${lib.getBin postgresql_15}/bin"
-  ];
-
-  makeFlags = [
-    "libdocdir=${placeholder "doc"}/share/doc/$(book_name)"
-    "devhelpdir=${placeholder "devdoc"}/share/devhelp/books/$(book_name)"
-  ];
-
-  # Fontconfig error: Cannot load default config file
-  FONTCONFIG_FILE = makeFontsConf {
-    fontDirectories = [ freefont_ttf ];
-  };
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PYTHONPATH : "${placeholder "out"}/${python3.sitePackages}"
-      --set PYTHONHOME "${python}"
-    )
-  '';
-
-  meta = with lib; {
-    description = "Easy-to-use database designer and user interface";
-    homepage = "http://www.glom.org/";
-    license = [ licenses.lgpl2 licenses.gpl2 ];
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
new file mode 100644
index 000000000000..d16425337a2d
--- /dev/null
+++ b/pkgs/by-name/gl/glom/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  autoconf,
+  automake,
+  libtool,
+  mm-common,
+  intltool,
+  itstool,
+  doxygen,
+  graphviz,
+  makeFontsConf,
+  freefont_ttf,
+  boost,
+  libxmlxx3,
+  libxslt,
+  libgdamm,
+  libarchive,
+  libepc,
+  python3,
+  ncurses,
+  glibmm,
+  gtk3,
+  openssl,
+  gtkmm3,
+  goocanvasmm2,
+  evince,
+  isocodes,
+  gtksourceview,
+  gtksourceviewmm,
+  postgresql_15,
+  gobject-introspection,
+  yelp-tools,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glom";
+  version = "1.32.0";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "doc"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glom/${lib.versions.majorMinor finalAttrs.version}/glom-${finalAttrs.version}.tar.xz";
+    hash = "sha256-U78gfryoLFY7nme86XdFmhfn/ZTjXCfBlphnNtokjfE=";
+  };
+
+  gda = libgdamm.override {
+    mysqlSupport = true;
+    postgresSupport = true;
+  };
+
+  python = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
+
+  sphinx-build = python3.pkgs.sphinx.overrideAttrs (super: {
+    postFixup =
+      super.postFixup or ""
+      + ''
+        # Do not propagate Python
+        rm $out/nix-support/propagated-build-inputs
+      '';
+  });
+
+  boost_python = boost.override {
+    enablePython = true;
+    inherit (finalAttrs) python;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    libtool
+    mm-common
+    intltool
+    yelp-tools
+    itstool
+    doxygen
+    graphviz
+    finalAttrs.sphinx-build
+    wrapGAppsHook3
+    gobject-introspection # for setup hook
+  ];
+
+  buildInputs = [
+    finalAttrs.boost_python
+    glibmm
+    gtk3
+    openssl
+    libxmlxx3
+    libxslt
+    finalAttrs.gda
+    libarchive
+    libepc
+    finalAttrs.python
+    ncurses # for python
+    gtkmm3
+    goocanvasmm2
+    evince
+    isocodes
+    python3.pkgs.pygobject3
+    gtksourceview
+    gtksourceviewmm
+    postgresql_15 # for postgresql utils
+  ];
+
+  enableParallelBuilding = true;
+
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
+  configureFlags = [
+    "--with-boost-python=boost_python${lib.versions.major python3.version}${lib.versions.minor python3.version}"
+    "--with-postgres-utils=${lib.getBin postgresql_15}/bin"
+  ];
+
+  makeFlags = [
+    "libdocdir=${placeholder "doc"}/share/doc/$(book_name)"
+    "devhelpdir=${placeholder "devdoc"}/share/devhelp/books/$(book_name)"
+  ];
+
+  # Fontconfig error: Cannot load default config file
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  };
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "${placeholder "out"}/${python3.sitePackages}"
+      --set PYTHONHOME "${finalAttrs.python}"
+    )
+  '';
+
+  meta = {
+    description = "Easy-to-use database designer and user interface";
+    homepage = "http://www.glom.org/";
+    license = with lib.licenses; [
+      lgpl2
+      gpl2
+    ];
+    maintainers = lib.teams.gnome.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bda58a57c3ec..6eea7442b941 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36294,8 +36294,6 @@ with pkgs;
 
   ginac = callPackage ../applications/science/math/ginac { };
 
-  glom = callPackage ../applications/misc/glom { };
-
   glucose = callPackage ../applications/science/logic/glucose { };
   glucose-syrup = callPackage ../applications/science/logic/glucose {
     enableUnfree = true;
