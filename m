From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] netsurf-browser: move to by-name
Date: Wed, 26 Mar 2025 17:25:23 +0000
Message-ID: <393433.patch.829014a2d006@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/829014a2d00615627335727b10c3c47e82a1427d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/browser.nix   | 152 ----------------
 .../networking/browsers/netsurf/default.nix   |   2 +-
 pkgs/by-name/ne/netsurf-browser/package.nix   | 162 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 4 files changed, 163 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/browser.nix
 create mode 100644 pkgs/by-name/ne/netsurf-browser/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/browser.nix b/pkgs/applications/networking/browsers/netsurf/browser.nix
deleted file mode 100644
index bc734f614071..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/browser.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  SDL,
-  check,
-  curl,
-  expat,
-  gperf,
-  gtk2,
-  gtk3,
-  libXcursor,
-  libXrandr,
-  libidn,
-  libjpeg,
-  libjxl,
-  libpng,
-  libwebp,
-  libxml2,
-  makeWrapper,
-  openssl,
-  perlPackages,
-  pkg-config,
-  wrapGAppsHook3,
-  xxd,
-
-  # Netsurf-specific dependencies
-  buildsystem,
-  libcss,
-  libdom,
-  libhubbub,
-  libnsbmp,
-  libnsfb,
-  libnsgif,
-  libnslog,
-  libnspsl,
-  libnsutils,
-  libparserutils,
-  libsvgtiny,
-  libutf8proc,
-  libwapcaplet,
-  nsgenbind,
-
-  # Configuration
-  uilib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf";
-  version = "3.11";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/netsurf/releases/source/netsurf-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-wopiau/uQo0FOxP4i1xECSIkWXZSLRLq8TfP0y0gHLI=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    perlPackages.HTMLParser
-    perlPackages.perl
-    pkg-config
-    xxd
-  ]
-  ++ lib.optional (uilib == "gtk2" || uilib == "gtk3") wrapGAppsHook3;
-
-  buildInputs = [
-    check
-    curl
-    gperf
-    libXcursor
-    libXrandr
-    libidn
-    libjpeg
-    libjxl
-    libpng
-    libwebp
-    libxml2
-    openssl
-
-    libcss
-    libdom
-    libhubbub
-    libnsbmp
-    libnsfb
-    libnsgif
-    libnslog
-    libnspsl
-    libnsutils
-    libparserutils
-    libsvgtiny
-    libutf8proc
-    libwapcaplet
-    nsgenbind
-  ]
-  ++ lib.optionals (uilib == "framebuffer") [
-    expat
-    SDL
-  ]
-  ++ lib.optional (uilib == "gtk2") gtk2
-  ++ lib.optional (uilib == "gtk3") gtk3;
-
-  # Since at least 2018 AD, GCC and other compilers run in `-fno-common` mode as
-  # default, in order to comply with C standards and also get rid of some bad
-  # quality code. Because of this, many codebases that weren't updated need to
-  # be patched -- or the `-fcommon` flag should be explicitly passed to the
-  # compiler
-
-  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=85678
-  # https://github.com/NixOS/nixpkgs/issues/54506
-
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
-
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
-
-  patchPhase = lib.optionalString stdenv.cc.isClang ''
-    runHook prePatch
-
-    substituteInPlace Makefile \
-      --replace-warn '--trace' '-t' \
-      --replace-warn '-Wimplicit-fallthrough=3' '-Wimplicit-fallthrough'
-
-    runHook postPatch
-  '';
-
-  preConfigure = ''
-    cat <<EOF > Makefile.config
-    override NETSURF_GTK_RES_PATH  := $out/share/
-    override NETSURF_USE_GRESOURCE := YES
-    EOF
-  '';
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "TARGET=${uilib}"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/";
-    description = "Free, open source, small web browser";
-    mainProgram = "netsurf-gtk3";
-    longDescription = ''
-      NetSurf is a free, open source web browser. It is written in C and
-      released under the GNU Public Licence version 2. NetSurf has its own
-      layout and rendering engine entirely written from scratch. It is small and
-      capable of handling many of the web standards in use today.
-    '';
-    license = lib.licenses.gpl2Only;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index ef17632feb0c..9b9adf5444d9 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -25,7 +25,7 @@ lib.makeScope pkgs.newScope (
       }
       .${self.ui} or null;
 
-    browser = callPackage ./browser.nix { };
+    browser = pkgs.netsurf-browser;
 
     buildsystem = pkgs.netsurf-buildsystem;
     libcss = pkgs.libcss;
diff --git a/pkgs/by-name/ne/netsurf-browser/package.nix b/pkgs/by-name/ne/netsurf-browser/package.nix
new file mode 100644
index 000000000000..48529d3c09c1
--- /dev/null
+++ b/pkgs/by-name/ne/netsurf-browser/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  SDL,
+  check,
+  curl,
+  expat,
+  gperf,
+  gtk2,
+  gtk3,
+  libXcursor,
+  libXrandr,
+  libidn,
+  libjpeg,
+  libjxl,
+  libpng,
+  libwebp,
+  libxml2,
+  makeWrapper,
+  openssl,
+  perlPackages,
+  pkg-config,
+  wrapGAppsHook3,
+  xxd,
+
+  # Netsurf-specific dependencies
+  netsurf-buildsystem,
+  libcss,
+  libdom,
+  libhubbub,
+  libnsbmp,
+  libnsfb,
+  libnsgif,
+  libnslog,
+  libnspsl,
+  libnsutils,
+  libparserutils,
+  libsvgtiny,
+  libutf8proc,
+  libwapcaplet,
+  nsgenbind,
+
+  # Configuration
+  uilib ? "gtk3",
+}:
+
+assert lib.assertOneOf "uilib" uilib [
+  "framebuffer"
+  "gtk2"
+  "gtk3"
+];
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netsurf";
+  version = "3.11";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/netsurf/releases/source/netsurf-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-wopiau/uQo0FOxP4i1xECSIkWXZSLRLq8TfP0y0gHLI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    perlPackages.HTMLParser
+    perlPackages.perl
+    pkg-config
+    xxd
+  ]
+  ++ lib.optional (uilib == "gtk2" || uilib == "gtk3") wrapGAppsHook3;
+
+  buildInputs = [
+    check
+    curl
+    gperf
+    libXcursor
+    libXrandr
+    libidn
+    libjpeg
+    libjxl
+    libpng
+    libwebp
+    libxml2
+    openssl
+    libcss
+    libdom
+    libhubbub
+    libnsbmp
+    (libnsfb.override {
+      inherit
+        SDL
+        uilib
+        ;
+    })
+    libnsgif
+    libnslog
+    libnspsl
+    libnsutils
+    libparserutils
+    libsvgtiny
+    libutf8proc
+    libwapcaplet
+    nsgenbind
+  ]
+  ++ lib.optionals (uilib == "framebuffer") [
+    expat
+    SDL
+  ]
+  ++ lib.optional (uilib == "gtk2") gtk2
+  ++ lib.optional (uilib == "gtk3") gtk3;
+
+  # Since at least 2018 AD, GCC and other compilers run in `-fno-common` mode as
+  # default, in order to comply with C standards and also get rid of some bad
+  # quality code. Because of this, many codebases that weren't updated need to
+  # be patched -- or the `-fcommon` flag should be explicitly passed to the
+  # compiler
+
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=85678
+  # https://github.com/NixOS/nixpkgs/issues/54506
+
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
+
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
+  patchPhase = lib.optionalString stdenv.cc.isClang ''
+    runHook prePatch
+
+    substituteInPlace Makefile \
+      --replace-warn '--trace' '-t' \
+      --replace-warn '-Wimplicit-fallthrough=3' '-Wimplicit-fallthrough'
+
+    runHook postPatch
+  '';
+
+  preConfigure = ''
+    cat <<EOF > Makefile.config
+    override NETSURF_GTK_RES_PATH  := $out/share/
+    override NETSURF_USE_GRESOURCE := YES
+    EOF
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "TARGET=${uilib}"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/";
+    description = "Free, open source, small web browser";
+    mainProgram = "netsurf-gtk3";
+    longDescription = ''
+      NetSurf is a free, open source web browser. It is written in C and
+      released under the GNU Public Licence version 2. NetSurf has its own
+      layout and rendering engine entirely written from scratch. It is small and
+      capable of handling many of the web standards in use today.
+    '';
+    license = lib.licenses.gpl2Only;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ac4c5207e43..458c04bca33e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3394,7 +3394,6 @@ with pkgs;
   };
 
   netsurf = recurseIntoAttrs (callPackage ../applications/networking/browsers/netsurf { });
-  netsurf-browser = netsurf.browser;
 
   nyxt = callPackage ../applications/networking/browsers/nyxt {
     sbcl = sbcl_2_4_6;
