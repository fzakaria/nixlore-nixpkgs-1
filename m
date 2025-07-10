From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: try fix darwin build WIP
Date: Thu, 10 Jul 2025 12:21:29 +0000
Message-ID: <424033.patch.e2b39c15a506@nixpkgs.nixlore.dev>
In-Reply-To: <424033@nixpkgs.nixlore.dev>
References: <424033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424033/commits/e2b39c15a5067255cc3758066e7fcea73588b962
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ca/calibre/package.nix | 140 ++++++++++++++--------------
 1 file changed, 71 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index ad0c9a0e6e59..37a297b21c21 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -76,75 +76,77 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
 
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
-    podofo_0_10
-    poppler-utils
-    qt6.qtbase
-    qt6.qtwayland
-    sqlite
-    (python3Packages.python.withPackages (
-      ps:
-      with ps;
-      [
-        (apsw.overrideAttrs (_oldAttrs: {
-          setupPyBuildFlags = [ "--enable=load_extension" ];
-        }))
-        beautifulsoup4
-        css-parser
-        cssselect
-        fonttools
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
-        pykakasi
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
-      ]
-      ++
-        lib.optionals (lib.lists.any (p: p == stdenv.hostPlatform.system) pyqt6-webengine.meta.platforms)
-          [
-            # much of calibre's functionality is usable without a web
-            # browser, so we enable building on platforms which qtwebengine
-            # does not support by simply omitting qtwebengine.
-            pyqt6-webengine
-          ]
-      ++ lib.optional unrarSupport unrardll
-    ))
-    xdg-utils
-  ] ++ lib.optional speechSupport speechd-minimal;
+  buildInputs =
+    [
+      ffmpeg
+      fontconfig
+      hunspell
+      hyphen
+      icu
+      imagemagick
+      libjpeg
+      libmtp
+      libpng
+      libstemmer
+      libuchardet
+      libusb1
+      piper-tts
+      podofo_0_10
+      poppler-utils
+      qt6.qtbase
+      sqlite
+      (python3Packages.python.withPackages (
+        ps:
+        with ps;
+        [
+          (apsw.overrideAttrs (_oldAttrs: {
+            setupPyBuildFlags = [ "--enable=load_extension" ];
+          }))
+          beautifulsoup4
+          css-parser
+          cssselect
+          fonttools
+          python-dateutil
+          dnspython
+          faust-cchardet
+          feedparser
+          html2text
+          html5-parser
+          lxml
+          markdown
+          mechanize
+          msgpack
+          netifaces
+          pillow
+          pychm
+          pykakasi
+          pyqt-builder
+          pyqt6
+          python
+          regex
+          sip
+          setuptools
+          zeroconf
+          jeepney
+          pycryptodome
+          xxhash
+          # the following are distributed with calibre, but we use upstream instead
+          odfpy
+        ]
+        ++
+          lib.optionals (lib.lists.any (p: p == stdenv.hostPlatform.system) pyqt6-webengine.meta.platforms)
+            [
+              # much of calibre's functionality is usable without a web
+              # browser, so we enable building on platforms which qtwebengine
+              # does not support by simply omitting qtwebengine.
+              pyqt6-webengine
+            ]
+        ++ lib.optional unrarSupport unrardll
+      ))
+      xdg-utils
+    ]
+    ++ lib.optional speechSupport speechd-minimal
+    ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
   installPhase = ''
     runHook preInstall
