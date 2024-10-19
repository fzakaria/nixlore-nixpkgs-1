From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calibre: migrate to by-name
Date: Sat, 19 Oct 2024 23:11:56 +0000
Message-ID: <349884.patch.eaaca55ee2cf@nixpkgs.nixlore.dev>
In-Reply-To: <349884@nixpkgs.nixlore.dev>
References: <349884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349884/commits/eaaca55ee2cf64f83f7c6a5a35e22990e804b177
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix    | 234 ------------------
 .../calibre/dont_build_unrar_plugin.patch     |  12 -
 .../ca/calibre/dont_build_unrar_plugin.patch  |  12 +
 pkgs/by-name/ca/calibre/package.nix           | 231 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 244 insertions(+), 247 deletions(-)
 delete mode 100644 pkgs/applications/misc/calibre/default.nix
 delete mode 100644 pkgs/applications/misc/calibre/dont_build_unrar_plugin.patch
 create mode 100644 pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
 create mode 100644 pkgs/by-name/ca/calibre/package.nix

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
deleted file mode 100644
index 9285a2bacd51..000000000000
--- a/pkgs/applications/misc/calibre/default.nix
+++ /dev/null
@@ -1,234 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, cmake
-, fetchpatch
-, ffmpeg
-, fontconfig
-, hunspell
-, hyphen
-, icu
-, imagemagick
-, libjpeg
-, libmtp
-, libpng
-, libstemmer
-, libuchardet
-, libusb1
-, piper-tts
-, pkg-config
-, podofo
-, poppler_utils
-, python3Packages
-, qmake
-, qtbase
-, qtwayland
-, speechd-minimal
-, sqlite
-, wrapQtAppsHook
-, xdg-utils
-, wrapGAppsHook3
-, popplerSupport ? true
-, speechSupport ? true
-, unrarSupport ? false
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "calibre";
-  version = "7.20.0";
-
-  src = fetchurl {
-    url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BhJEJsQKk/kJxycm/1mbtlrSaeFQPvWGGB9DUMidgII=";
-  };
-
-  patches = [
-    #  allow for plugin update check, but no calibre version check
-    (fetchpatch {
-      name = "0001-only-plugin-update.patch";
-      url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/0001-only-plugin-update.patch";
-      hash = "sha256-mHZkUoVcoVi9XBOSvM5jyvpOTCcM91g9+Pa/lY6L5p8=";
-    })
-    (fetchpatch {
-      name = "0007-Hardening-Qt-code.patch";
-      url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
-      hash = "sha256-8tOxFCmZal+JxOz6LeuUr+TgX7IaxC9Ow73bMgFJPt8=";
-    })
-  ]
-  ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
-
-  prePatch = ''
-    sed -i "s@\[tool.sip.project\]@[tool.sip.project]\nsip-include-dirs = [\"${python3Packages.pyqt6}/${python3Packages.python.sitePackages}/PyQt6/bindings\"]@g" \
-      setup/build.py
-
-    # Remove unneeded files and libs
-    rm -rf src/odf resources/calibre-portable.*
-  '';
-
-  dontUseQmakeConfigure = true;
-  dontUseCmakeConfigure = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qmake
-    wrapGAppsHook3
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    ffmpeg
-    fontconfig
-    hunspell
-    hyphen
-    icu
-    imagemagick
-    libjpeg
-    libmtp
-    libpng
-    libstemmer
-    libuchardet
-    libusb1
-    piper-tts
-    podofo
-    poppler_utils
-    qtbase
-    qtwayland
-    sqlite
-    (python3Packages.python.withPackages
-      (ps: with ps; [
-        (apsw.overrideAttrs (oldAttrs: {
-          setupPyBuildFlags = [ "--enable=load_extension" ];
-        }))
-        beautifulsoup4
-        css-parser
-        cssselect
-        python-dateutil
-        dnspython
-        faust-cchardet
-        feedparser
-        html2text
-        html5-parser
-        lxml
-        markdown
-        mechanize
-        msgpack
-        netifaces
-        pillow
-        pychm
-        pyqt-builder
-        pyqt6
-        python
-        regex
-        sip
-        setuptools
-        zeroconf
-        jeepney
-        pycryptodome
-        xxhash
-        # the following are distributed with calibre, but we use upstream instead
-        odfpy
-      ] ++ lib.optionals (lib.lists.any (p: p == stdenv.hostPlatform.system) pyqt6-webengine.meta.platforms) [
-        # much of calibre's functionality is usable without a web
-        # browser, so we enable building on platforms which qtwebengine
-        # does not support by simply omitting qtwebengine.
-        pyqt6-webengine
-      ] ++ lib.optional (unrarSupport) unrardll)
-    )
-    xdg-utils
-  ] ++ lib.optional (speechSupport) speechd-minimal;
-
-  installPhase = ''
-    runHook preInstall
-
-    export HOME=$TMPDIR/fakehome
-    export POPPLER_INC_DIR=${poppler_utils.dev}/include/poppler
-    export POPPLER_LIB_DIR=${poppler_utils.out}/lib
-    export MAGICK_INC=${imagemagick.dev}/include/ImageMagick
-    export MAGICK_LIB=${imagemagick.out}/lib
-    export FC_INC_DIR=${fontconfig.dev}/include/fontconfig
-    export FC_LIB_DIR=${fontconfig.lib}/lib
-    export PODOFO_INC_DIR=${podofo.dev}/include/podofo
-    export PODOFO_LIB_DIR=${podofo.lib}/lib
-    export XDG_DATA_HOME=$out/share
-    export XDG_UTILS_INSTALL_MODE="user"
-    export PIPER_TTS_DIR=${piper-tts}/bin
-
-    python setup.py install --root=$out \
-      --prefix=$out \
-      --libdir=$out/lib \
-      --staging-root=$out \
-      --staging-libdir=$out/lib \
-      --staging-sharedir=$out/share
-
-    PYFILES="$out/bin/* $out/lib/calibre/calibre/web/feeds/*.py
-      $out/lib/calibre/calibre/ebooks/metadata/*.py
-      $out/lib/calibre/calibre/ebooks/rtf2xml/*.py"
-
-    sed -i "s/env python[0-9.]*/python/" $PYFILES
-    sed -i "2i import sys; sys.argv[0] = 'calibre'" $out/bin/calibre
-
-    mkdir -p $out/share
-    cp -a man-pages $out/share/man
-
-    runHook postInstall
-  '';
-
-  # Wrap manually
-  dontWrapQtApps = true;
-  dontWrapGApps = true;
-
-  preFixup =
-    let
-      popplerArgs = "--prefix PATH : ${poppler_utils.out}/bin";
-    in
-    ''
-      for program in $out/bin/*; do
-        wrapProgram $program \
-          ''${qtWrapperArgs[@]} \
-          ''${gappsWrapperArgs[@]} \
-          ${if popplerSupport then popplerArgs else ""}
-      done
-    '';
-
-  doInstallCheck = true;
-  installCheckInputs = with python3Packages; [
-    fonttools
-    psutil
-  ];
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    ETN='--exclude-test-name'
-    EXCLUDED_FLAGS=(
-      $ETN 'test_7z'  # we don't include 7z support
-      $ETN 'test_zstd'  # we don't include zstd support
-      $ETN 'test_qt'  # we don't include svg or webp support
-      $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
-      $ETN 'test_websocket_basic'  # flakey
-      ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
-    )
-
-    python setup.py test ''${EXCLUDED_FLAGS[@]}
-
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    homepage = "https://calibre-ebook.com";
-    description = "Comprehensive e-book software";
-    longDescription = ''
-      calibre is a powerful and easy to use e-book manager. Users say it’s
-      outstanding and a must-have. It’ll allow you to do nearly everything and
-      it takes things a step beyond normal e-book software. It’s also completely
-      free and open source and great for both casual users and computer experts.
-    '';
-    changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
-    license = if unrarSupport
-              then lib.licenses.unfreeRedistributable
-              else lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pSub ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/applications/misc/calibre/dont_build_unrar_plugin.patch b/pkgs/applications/misc/calibre/dont_build_unrar_plugin.patch
deleted file mode 100644
index e88e7374431c..000000000000
--- a/pkgs/applications/misc/calibre/dont_build_unrar_plugin.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/calibre/ebooks/metadata/archive.py b/src/calibre/ebooks/metadata/archive.py
-index 50b4750124..858e39eece 100644
---- a/src/calibre/ebooks/metadata/archive.py
-+++ b/src/calibre/ebooks/metadata/archive.py
-@@ -99,7 +99,7 @@ class ArchiveExtract(FileTypePlugin):
-     description = _('Extract common e-book formats from archive files '
-         '(ZIP/RAR/7z). Also try to autodetect if they are actually '
-         'CBZ/CBR/CB7 files.')
--    file_types = {'zip', 'rar', '7z'}
-+    file_types = {'zip', '7z'}
-     supported_platforms = ['windows', 'osx', 'linux']
-     on_import = True
diff --git a/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch b/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
new file mode 100644
index 000000000000..e88e7374431c
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
@@ -0,0 +1,12 @@
+diff --git a/src/calibre/ebooks/metadata/archive.py b/src/calibre/ebooks/metadata/archive.py
+index 50b4750124..858e39eece 100644
+--- a/src/calibre/ebooks/metadata/archive.py
++++ b/src/calibre/ebooks/metadata/archive.py
+@@ -99,7 +99,7 @@ class ArchiveExtract(FileTypePlugin):
+     description = _('Extract common e-book formats from archive files '
+         '(ZIP/RAR/7z). Also try to autodetect if they are actually '
+         'CBZ/CBR/CB7 files.')
+-    file_types = {'zip', 'rar', '7z'}
++    file_types = {'zip', '7z'}
+     supported_platforms = ['windows', 'osx', 'linux']
+     on_import = True
diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
new file mode 100644
index 000000000000..41479111b2ae
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -0,0 +1,231 @@
+{ lib
+, stdenv
+, fetchurl
+, cmake
+, fetchpatch
+, ffmpeg
+, fontconfig
+, hunspell
+, hyphen
+, icu
+, imagemagick
+, libjpeg
+, libmtp
+, libpng
+, libstemmer
+, libuchardet
+, libusb1
+, piper-tts
+, pkg-config
+, podofo
+, poppler_utils
+, python3Packages
+, qt6
+, speechd-minimal
+, sqlite
+, xdg-utils
+, wrapGAppsHook3
+, popplerSupport ? true
+, speechSupport ? true
+, unrarSupport ? false
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "calibre";
+  version = "7.20.0";
+
+  src = fetchurl {
+    url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
+    hash = "sha256-BhJEJsQKk/kJxycm/1mbtlrSaeFQPvWGGB9DUMidgII=";
+  };
+
+  patches = [
+    #  allow for plugin update check, but no calibre version check
+    (fetchpatch {
+      name = "0001-only-plugin-update.patch";
+      url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/0001-only-plugin-update.patch";
+      hash = "sha256-mHZkUoVcoVi9XBOSvM5jyvpOTCcM91g9+Pa/lY6L5p8=";
+    })
+    (fetchpatch {
+      name = "0007-Hardening-Qt-code.patch";
+      url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
+      hash = "sha256-8tOxFCmZal+JxOz6LeuUr+TgX7IaxC9Ow73bMgFJPt8=";
+    })
+  ]
+  ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
+
+  prePatch = ''
+    sed -i "s@\[tool.sip.project\]@[tool.sip.project]\nsip-include-dirs = [\"${python3Packages.pyqt6}/${python3Packages.python.sitePackages}/PyQt6/bindings\"]@g" \
+      setup/build.py
+
+    # Remove unneeded files and libs
+    rm -rf src/odf resources/calibre-portable.*
+  '';
+
+  dontUseQmakeConfigure = true;
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    ffmpeg
+    fontconfig
+    hunspell
+    hyphen
+    icu
+    imagemagick
+    libjpeg
+    libmtp
+    libpng
+    libstemmer
+    libuchardet
+    libusb1
+    piper-tts
+    podofo
+    poppler_utils
+    qt6.qtbase
+    qt6.qtwayland
+    sqlite
+    (python3Packages.python.withPackages
+      (ps: with ps; [
+        (apsw.overrideAttrs (oldAttrs: {
+          setupPyBuildFlags = [ "--enable=load_extension" ];
+        }))
+        beautifulsoup4
+        css-parser
+        cssselect
+        python-dateutil
+        dnspython
+        faust-cchardet
+        feedparser
+        html2text
+        html5-parser
+        lxml
+        markdown
+        mechanize
+        msgpack
+        netifaces
+        pillow
+        pychm
+        pyqt-builder
+        pyqt6
+        python
+        regex
+        sip
+        setuptools
+        zeroconf
+        jeepney
+        pycryptodome
+        xxhash
+        # the following are distributed with calibre, but we use upstream instead
+        odfpy
+      ] ++ lib.optionals (lib.lists.any (p: p == stdenv.hostPlatform.system) pyqt6-webengine.meta.platforms) [
+        # much of calibre's functionality is usable without a web
+        # browser, so we enable building on platforms which qtwebengine
+        # does not support by simply omitting qtwebengine.
+        pyqt6-webengine
+      ] ++ lib.optional (unrarSupport) unrardll)
+    )
+    xdg-utils
+  ] ++ lib.optional (speechSupport) speechd-minimal;
+
+  installPhase = ''
+    runHook preInstall
+
+    export HOME=$TMPDIR/fakehome
+    export POPPLER_INC_DIR=${poppler_utils.dev}/include/poppler
+    export POPPLER_LIB_DIR=${poppler_utils.out}/lib
+    export MAGICK_INC=${imagemagick.dev}/include/ImageMagick
+    export MAGICK_LIB=${imagemagick.out}/lib
+    export FC_INC_DIR=${fontconfig.dev}/include/fontconfig
+    export FC_LIB_DIR=${fontconfig.lib}/lib
+    export PODOFO_INC_DIR=${podofo.dev}/include/podofo
+    export PODOFO_LIB_DIR=${podofo.lib}/lib
+    export XDG_DATA_HOME=$out/share
+    export XDG_UTILS_INSTALL_MODE="user"
+    export PIPER_TTS_DIR=${piper-tts}/bin
+
+    python setup.py install --root=$out \
+      --prefix=$out \
+      --libdir=$out/lib \
+      --staging-root=$out \
+      --staging-libdir=$out/lib \
+      --staging-sharedir=$out/share
+
+    PYFILES="$out/bin/* $out/lib/calibre/calibre/web/feeds/*.py
+      $out/lib/calibre/calibre/ebooks/metadata/*.py
+      $out/lib/calibre/calibre/ebooks/rtf2xml/*.py"
+
+    sed -i "s/env python[0-9.]*/python/" $PYFILES
+    sed -i "2i import sys; sys.argv[0] = 'calibre'" $out/bin/calibre
+
+    mkdir -p $out/share
+    cp -a man-pages $out/share/man
+
+    runHook postInstall
+  '';
+
+  # Wrap manually
+  dontWrapQtApps = true;
+  dontWrapGApps = true;
+
+  preFixup =
+    let
+      popplerArgs = "--prefix PATH : ${poppler_utils.out}/bin";
+    in
+    ''
+      for program in $out/bin/*; do
+        wrapProgram $program \
+          ''${qtWrapperArgs[@]} \
+          ''${gappsWrapperArgs[@]} \
+          ${if popplerSupport then popplerArgs else ""}
+      done
+    '';
+
+  doInstallCheck = true;
+  installCheckInputs = with python3Packages; [
+    fonttools
+    psutil
+  ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ETN='--exclude-test-name'
+    EXCLUDED_FLAGS=(
+      $ETN 'test_7z'  # we don't include 7z support
+      $ETN 'test_zstd'  # we don't include zstd support
+      $ETN 'test_qt'  # we don't include svg or webp support
+      $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
+      $ETN 'test_websocket_basic'  # flakey
+      ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
+    )
+
+    python setup.py test ''${EXCLUDED_FLAGS[@]}
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://calibre-ebook.com";
+    description = "Comprehensive e-book software";
+    longDescription = ''
+      calibre is a powerful and easy to use e-book manager. Users say it’s
+      outstanding and a must-have. It’ll allow you to do nearly everything and
+      it takes things a step beyond normal e-book software. It’s also completely
+      free and open source and great for both casual users and computer experts.
+    '';
+    changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
+    license = if unrarSupport
+              then lib.licenses.unfreeRedistributable
+              else lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a80d2fc17fa1..72d2ea9f345a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28365,7 +28365,7 @@ with pkgs;
 
   calculix = callPackage ../applications/science/math/calculix { };
 
-  calibre = qt6Packages.callPackage ../applications/misc/calibre {
+  calibre = callPackage ../by-name/ca/calibre/package.nix {
     podofo = podofo010;
   };
 
