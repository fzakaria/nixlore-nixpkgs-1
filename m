From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fontforge: move to by-name
Date: Tue, 24 Dec 2024 05:12:07 +0000
Message-ID: <367807.patch.80b0f86ba4e8@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807/commits/80b0f86ba4e8891dc6916f3a2a11571dfa39acde
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fo/fontforge-fonttools/package.nix        |   1 +
 pkgs/by-name/fo/fontforge-gtk/package.nix     |   6 +
 pkgs/by-name/fo/fontforge/package.nix         | 130 ++++++++++++++++
 .../fo/fontforge/replace-distutils.patch      |  13 ++
 pkgs/tools/misc/fontforge/default.nix         | 140 ------------------
 .../misc/fontforge/fontforge-fonttools.nix    |   1 -
 .../misc/fontforge/replace-distutils.patch    |  13 --
 pkgs/top-level/all-packages.nix               |  13 --
 pkgs/top-level/python-packages.nix            |   2 +-
 9 files changed, 151 insertions(+), 168 deletions(-)
 create mode 100644 pkgs/by-name/fo/fontforge-fonttools/package.nix
 create mode 100644 pkgs/by-name/fo/fontforge-gtk/package.nix
 create mode 100644 pkgs/by-name/fo/fontforge/package.nix
 create mode 100644 pkgs/by-name/fo/fontforge/replace-distutils.patch
 delete mode 100644 pkgs/tools/misc/fontforge/default.nix
 delete mode 100644 pkgs/tools/misc/fontforge/fontforge-fonttools.nix
 delete mode 100644 pkgs/tools/misc/fontforge/replace-distutils.patch

diff --git a/pkgs/by-name/fo/fontforge-fonttools/package.nix b/pkgs/by-name/fo/fontforge-fonttools/package.nix
new file mode 100644
index 000000000000..ea4acfc5f0bb
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge-fonttools/package.nix
@@ -0,0 +1 @@
+{ fontforge }: fontforge.override { withExtras = true; }
diff --git a/pkgs/by-name/fo/fontforge-gtk/package.nix b/pkgs/by-name/fo/fontforge-gtk/package.nix
new file mode 100644
index 000000000000..08bcf0eac9d0
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge-gtk/package.nix
@@ -0,0 +1,6 @@
+{ fontforge }:
+
+fontforge.override {
+  withSpiro = true;
+  withGTK = true;
+}
diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
new file mode 100644
index 000000000000..2fde4628826d
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -0,0 +1,130 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  fetchpatch,
+  cmake,
+  uthash,
+  pkg-config,
+  makeWrapper,
+  python3,
+  freetype,
+  zlib,
+  glib,
+  giflib,
+  libpng,
+  libjpeg,
+  libtiff,
+  libxml2,
+  cairo,
+  pango,
+  readline,
+  woff2,
+  zeromq,
+  withSpiro ? false,
+  libspiro,
+  withGTK ? false,
+  gtk3,
+  withGUI ? withGTK,
+  withPython ? true,
+  withExtras ? true,
+}:
+
+assert withGTK -> withGUI;
+
+let
+  py = python3.withPackages (ps: with ps; [ setuptools ]);
+in
+stdenv.mkDerivation rec {
+  pname = "fontforge";
+  version = "20230101";
+
+  src = fetchFromGitHub {
+    owner = "fontforge";
+    repo = "fontforge";
+    rev = version;
+    sha256 = "sha256-/RYhvL+Z4n4hJ8dmm+jbA1Ful23ni2DbCRZC5A3+pP0=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-25081.CVE-2024-25082.patch";
+      url = "https://github.com/fontforge/fontforge/commit/216eb14b558df344b206bf82e2bdaf03a1f2f429.patch";
+      hash = "sha256-aRnir09FSQMT50keoB7z6AyhWAVBxjSQsTRvBzeBuHU=";
+    })
+    # Fixes translation compatibility with gettext 0.22
+    (fetchpatch {
+      url = "https://github.com/fontforge/fontforge/commit/55d58f87ab1440f628f2071a6f6cc7ef9626c641.patch";
+      hash = "sha256-rkYnKPXA8Ztvh9g0zjG2yTUCPd3lE1uqwvBuEd8+Oyw=";
+    })
+
+    # https://github.com/fontforge/fontforge/pull/5423
+    ./replace-distutils.patch
+  ];
+
+  # use $SOURCE_DATE_EPOCH instead of non-deterministic timestamps
+  postPatch = ''
+    find . -type f -name '*.c' -exec sed -r -i 's#\btime\(&(.+)\)#if (getenv("SOURCE_DATE_EPOCH")) \1=atol(getenv("SOURCE_DATE_EPOCH")); else &#g' {} \;
+    sed -r -i 's#author\s*!=\s*NULL#& \&\& !getenv("SOURCE_DATE_EPOCH")#g'                            fontforge/cvexport.c fontforge/dumppfa.c fontforge/print.c fontforge/svg.c fontforge/splineutil2.c
+    sed -r -i 's#\bb.st_mtime#getenv("SOURCE_DATE_EPOCH") ? atol(getenv("SOURCE_DATE_EPOCH")) : &#g'  fontforge/parsepfa.c fontforge/sfd.c fontforge/svg.c
+    sed -r -i 's#^\s*ttf_fftm_dump#if (!getenv("SOURCE_DATE_EPOCH")) ttf_fftm_dump#g'                 fontforge/tottf.c
+    sed -r -i 's#sprintf\(.+ author \);#if (!getenv("SOURCE_DATE_EPOCH")) &#g'                        fontforgeexe/fontinfo.c
+  '';
+
+  # do not use x87's 80-bit arithmetic, rouding errors result in very different font binaries
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    makeWrapper
+  ];
+  buildInputs =
+    [
+      readline
+      uthash
+      woff2
+      zeromq
+      py
+      freetype
+      zlib
+      glib
+      giflib
+      libpng
+      libjpeg
+      libtiff
+      libxml2
+    ]
+    ++ lib.optionals withSpiro [ libspiro ]
+    ++ lib.optionals withGUI [ gtk3 cairo pango ];
+
+  cmakeFlags =
+    [ "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON" ]
+    ++ lib.optional (!withSpiro) "-DENABLE_LIBSPIRO=OFF"
+    ++ lib.optional (!withGUI) "-DENABLE_GUI=OFF"
+    ++ lib.optional (!withGTK) "-DENABLE_X11=ON"
+    ++ lib.optional withExtras "-DENABLE_FONTFORGE_EXTRAS=ON";
+
+  preConfigure = ''
+    # The way $version propagates to $version of .pe-scripts (https://github.com/dejavu-fonts/dejavu-fonts/blob/358190f/scripts/generate.pe#L19)
+    export SOURCE_DATE_EPOCH=$(date -d ${version} +%s)
+  '';
+
+  postInstall =
+    ''
+      wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
+    ''
+    +
+      # get rid of the runtime dependency on python
+      lib.optionalString (!withPython) ''
+        rm -r "$out/share/fontforge/python"
+      '';
+
+  meta = {
+    description = "Font editor";
+    homepage = "https://fontforge.github.io";
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ erictapen ulysseszhan ];
+  };
+}
diff --git a/pkgs/by-name/fo/fontforge/replace-distutils.patch b/pkgs/by-name/fo/fontforge/replace-distutils.patch
new file mode 100644
index 000000000000..99087c649021
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge/replace-distutils.patch
@@ -0,0 +1,13 @@
+diff --git a/pyhook/CMakeLists.txt b/pyhook/CMakeLists.txt
+index dd48054aa..710728f26 100644
+--- a/pyhook/CMakeLists.txt
++++ b/pyhook/CMakeLists.txt
+@@ -21,7 +21,7 @@ target_link_libraries(psMat_pyhook PRIVATE Python3::Module)
+ # So do it ourselves, getting the prefix-relative path instead
+ if(NOT DEFINED PYHOOK_INSTALL_DIR)
+   execute_process(
+-    COMMAND "${Python3_EXECUTABLE}" -c "import distutils.sysconfig as sc; print(sc.get_python_lib(prefix='', plat_specific=True,standard_lib=False))"
++    COMMAND "${Python3_EXECUTABLE}" -c "import sysconfig; print(sysconfig.get_path('platlib', sysconfig.get_preferred_scheme('user'), vars={'userbase': '.'}))"
+     RESULT_VARIABLE _pyhook_install_dir_result
+     OUTPUT_VARIABLE PYHOOK_INSTALL_DIR
+     OUTPUT_STRIP_TRAILING_WHITESPACE)
diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
deleted file mode 100644
index 33270a32bc85..000000000000
--- a/pkgs/tools/misc/fontforge/default.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  fetchpatch,
-  cmake,
-  uthash,
-  pkg-config,
-  python,
-  freetype,
-  zlib,
-  glib,
-  giflib,
-  libpng,
-  libjpeg,
-  libtiff,
-  libxml2,
-  cairo,
-  pango,
-  readline,
-  woff2,
-  zeromq,
-  withSpiro ? false,
-  libspiro,
-  withGTK ? false,
-  gtk3,
-  withGUI ? withGTK,
-  withPython ? true,
-  withExtras ? true,
-  Carbon,
-  Cocoa,
-  makeWrapper,
-}:
-
-assert withGTK -> withGUI;
-
-let
-  py = python.withPackages (ps: with ps; [ setuptools ]);
-in
-stdenv.mkDerivation rec {
-  pname = "fontforge";
-  version = "20230101";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-/RYhvL+Z4n4hJ8dmm+jbA1Ful23ni2DbCRZC5A3+pP0=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2024-25081.CVE-2024-25082.patch";
-      url = "https://github.com/fontforge/fontforge/commit/216eb14b558df344b206bf82e2bdaf03a1f2f429.patch";
-      hash = "sha256-aRnir09FSQMT50keoB7z6AyhWAVBxjSQsTRvBzeBuHU=";
-    })
-    # Fixes translation compatibility with gettext 0.22
-    (fetchpatch {
-      url = "https://github.com/fontforge/fontforge/commit/55d58f87ab1440f628f2071a6f6cc7ef9626c641.patch";
-      hash = "sha256-rkYnKPXA8Ztvh9g0zjG2yTUCPd3lE1uqwvBuEd8+Oyw=";
-    })
-
-    # https://github.com/fontforge/fontforge/pull/5423
-    ./replace-distutils.patch
-  ];
-
-  # use $SOURCE_DATE_EPOCH instead of non-deterministic timestamps
-  postPatch = ''
-    find . -type f -name '*.c' -exec sed -r -i 's#\btime\(&(.+)\)#if (getenv("SOURCE_DATE_EPOCH")) \1=atol(getenv("SOURCE_DATE_EPOCH")); else &#g' {} \;
-    sed -r -i 's#author\s*!=\s*NULL#& \&\& !getenv("SOURCE_DATE_EPOCH")#g'                            fontforge/cvexport.c fontforge/dumppfa.c fontforge/print.c fontforge/svg.c fontforge/splineutil2.c
-    sed -r -i 's#\bb.st_mtime#getenv("SOURCE_DATE_EPOCH") ? atol(getenv("SOURCE_DATE_EPOCH")) : &#g'  fontforge/parsepfa.c fontforge/sfd.c fontforge/svg.c
-    sed -r -i 's#^\s*ttf_fftm_dump#if (!getenv("SOURCE_DATE_EPOCH")) ttf_fftm_dump#g'                 fontforge/tottf.c
-    sed -r -i 's#sprintf\(.+ author \);#if (!getenv("SOURCE_DATE_EPOCH")) &#g'                        fontforgeexe/fontinfo.c
-  '';
-
-  # do not use x87's 80-bit arithmetic, rouding errors result in very different font binaries
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    makeWrapper
-  ];
-  buildInputs =
-    [
-      readline
-      uthash
-      woff2
-      zeromq
-      py
-      freetype
-      zlib
-      glib
-      giflib
-      libpng
-      libjpeg
-      libtiff
-      libxml2
-    ]
-    ++ lib.optionals withSpiro [ libspiro ]
-    ++ lib.optionals withGUI [
-      gtk3
-      cairo
-      pango
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Carbon
-      Cocoa
-    ];
-
-  cmakeFlags =
-    [ "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON" ]
-    ++ lib.optional (!withSpiro) "-DENABLE_LIBSPIRO=OFF"
-    ++ lib.optional (!withGUI) "-DENABLE_GUI=OFF"
-    ++ lib.optional (!withGTK) "-DENABLE_X11=ON"
-    ++ lib.optional withExtras "-DENABLE_FONTFORGE_EXTRAS=ON";
-
-  preConfigure = ''
-    # The way $version propagates to $version of .pe-scripts (https://github.com/dejavu-fonts/dejavu-fonts/blob/358190f/scripts/generate.pe#L19)
-    export SOURCE_DATE_EPOCH=$(date -d ${version} +%s)
-  '';
-
-  postInstall =
-    ''
-      wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
-    ''
-    +
-      # get rid of the runtime dependency on python
-      lib.optionalString (!withPython) ''
-        rm -r "$out/share/fontforge/python"
-      '';
-
-  meta = with lib; {
-    description = "Font editor";
-    homepage = "https://fontforge.github.io";
-    platforms = platforms.all;
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ erictapen ulysseszhan ];
-  };
-}
diff --git a/pkgs/tools/misc/fontforge/fontforge-fonttools.nix b/pkgs/tools/misc/fontforge/fontforge-fonttools.nix
deleted file mode 100644
index ea4acfc5f0bb..000000000000
--- a/pkgs/tools/misc/fontforge/fontforge-fonttools.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ fontforge }: fontforge.override { withExtras = true; }
diff --git a/pkgs/tools/misc/fontforge/replace-distutils.patch b/pkgs/tools/misc/fontforge/replace-distutils.patch
deleted file mode 100644
index 99087c649021..000000000000
--- a/pkgs/tools/misc/fontforge/replace-distutils.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pyhook/CMakeLists.txt b/pyhook/CMakeLists.txt
-index dd48054aa..710728f26 100644
---- a/pyhook/CMakeLists.txt
-+++ b/pyhook/CMakeLists.txt
-@@ -21,7 +21,7 @@ target_link_libraries(psMat_pyhook PRIVATE Python3::Module)
- # So do it ourselves, getting the prefix-relative path instead
- if(NOT DEFINED PYHOOK_INSTALL_DIR)
-   execute_process(
--    COMMAND "${Python3_EXECUTABLE}" -c "import distutils.sysconfig as sc; print(sc.get_python_lib(prefix='', plat_specific=True,standard_lib=False))"
-+    COMMAND "${Python3_EXECUTABLE}" -c "import sysconfig; print(sysconfig.get_path('platlib', sysconfig.get_preferred_scheme('user'), vars={'userbase': '.'}))"
-     RESULT_VARIABLE _pyhook_install_dir_result
-     OUTPUT_VARIABLE PYHOOK_INSTALL_DIR
-     OUTPUT_STRIP_TRAILING_WHITESPACE)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 705985a81d4e..bf1764a2fa4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3374,19 +3374,6 @@ with pkgs;
 
   fastlane = callPackage ../tools/admin/fastlane { };
 
-  fontforge = lowPrio (callPackage ../tools/misc/fontforge {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-    python = python3;
-  });
-  fontforge-gtk = fontforge.override {
-    withSpiro = true;
-    withGTK = true;
-    gtk3 = gtk3-x11;
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-  };
-
-  fontforge-fonttools = callPackage ../tools/misc/fontforge/fontforge-fonttools.nix { };
-
   fontmatrix = libsForQt5.callPackage ../applications/graphics/fontmatrix { };
 
   fox = callPackage ../development/libraries/fox {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a026f7d4d41..659ca628a80a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4846,7 +4846,7 @@ self: super: with self; {
     (pythonOlder "3.10")
     (toPythonModule (pkgs.fontforge.override {
       withPython = true;
-      inherit python;
+      python3 = python;
     }));
 
   fontmath = callPackage ../development/python-modules/fontmath { };
