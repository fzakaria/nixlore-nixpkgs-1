From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] graphicsmagick: migrate to by-name
Date: Wed, 27 Mar 2024 03:07:40 +0000
Message-ID: <299388.patch.e13810a0d862@nixpkgs.nixlore.dev>
In-Reply-To: <299388@nixpkgs.nixlore.dev>
References: <299388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299388/commits/e13810a0d862467da04e90a51b118f29dd780803
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdf0640f87de7c94d172bcc6923e0e53bfb6e61b)
---
 .../graphicsmagick/001-disable-popen.patch    |  12 --
 .../graphics/graphicsmagick/default.nix       | 112 ------------------
 .../graphicsmagick/imagemagick-compat.nix     |  48 --------
 .../gr/graphicsmagick/001-disable-popen.patch |  12 ++
 .../gr/graphicsmagick/imagemagick-compat.nix  |  48 ++++++++
 pkgs/by-name/gr/graphicsmagick/package.nix    | 112 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 7 files changed, 172 insertions(+), 173 deletions(-)
 delete mode 100644 pkgs/applications/graphics/graphicsmagick/001-disable-popen.patch
 delete mode 100644 pkgs/applications/graphics/graphicsmagick/default.nix
 delete mode 100644 pkgs/applications/graphics/graphicsmagick/imagemagick-compat.nix
 create mode 100644 pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch
 create mode 100644 pkgs/by-name/gr/graphicsmagick/imagemagick-compat.nix
 create mode 100644 pkgs/by-name/gr/graphicsmagick/package.nix

diff --git a/pkgs/applications/graphics/graphicsmagick/001-disable-popen.patch b/pkgs/applications/graphics/graphicsmagick/001-disable-popen.patch
deleted file mode 100644
index 3cda06c3f07c..000000000000
--- a/pkgs/applications/graphics/graphicsmagick/001-disable-popen.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
-
---- a/magick/blob.c Sat Nov 07 14:49:16 2015 -0600
-+++ b/magick/blob.c Sun May 29 14:12:57 2016 -0500
-@@ -68,6 +68,7 @@
- */
- #define DefaultBlobQuantum  65541
- 
-+#undef HAVE_POPEN
- 
- /*
-   Enum declarations.
diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
deleted file mode 100644
index d19701d4f31a..000000000000
--- a/pkgs/applications/graphics/graphicsmagick/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{ lib
-, bzip2
-, callPackage
-, coreutils
-, fetchurl
-, fixDarwinDylibNames
-, freetype
-, ghostscript
-, graphviz
-, libX11
-, libjpeg
-, libpng
-, libtiff
-, libtool
-, libwebp
-, libxml2
-, nukeReferences
-, quantumdepth ? 8
-, runCommand
-, stdenv
-, xz
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "graphicsmagick";
-  version = "1.3.39";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${finalAttrs.version}.tar.xz";
-    hash = "sha256-SE/M/Ssvr2wrqRUUaezlByvLkbpO1z517T2ORsdZ1Vc=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  patches = [
-    # CVE Request: GraphicsMagick and ImageMagick popen() shell vulnerability
-    # via filename
-    # https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
-    ./001-disable-popen.patch
-  ];
-
-  buildInputs = [
-    bzip2
-    freetype
-    ghostscript
-    graphviz
-    libX11
-    libjpeg
-    libpng
-    libtiff
-    libtool
-    libwebp
-    libxml2
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    nukeReferences
-    xz
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
-
-  configureFlags = [
-    # specify delegates explicitly otherwise `gm` will invoke the build
-    # coreutils for filetypes it doesn't natively support.
-    "MVDelegate=${lib.getExe' coreutils "mv"}"
-    (lib.enableFeature true "shared")
-    (lib.withFeature true "frozenpaths")
-    (lib.withFeatureAs true "quantum-depth" (toString quantumdepth))
-    (lib.withFeatureAs true "gslib" "yes")
-  ];
-
-  # Remove CFLAGS from the binaries to avoid closure bloat.
-  # In the past we have had -dev packages in the closure of the binaries soley
-  # due to the string references.
-  postConfigure = ''
-    nuke-refs -e $out ./magick/magick_config.h
-  '';
-
-  postInstall = ''
-    sed -i 's/-ltiff.*'\'/\'/ $out/bin/*
-  '';
-
-  passthru = {
-    imagemagick-compat = callPackage ./imagemagick-compat.nix {
-      graphicsmagick = finalAttrs.finalPackage;
-    };
-    tests = {
-      issue-157920 = runCommand "issue-157920-regression-test" {
-        buildInputs = [ finalAttrs.finalPackage ];
-      } ''
-        gm convert ${graphviz}/share/graphviz/doc/pdf/neatoguide.pdf jpg:$out
-      '';
-    };
-  };
-
-  meta = {
-    homepage = "http://www.graphicsmagick.org";
-    description = "Swiss army knife of image processing";
-    longDescription = ''
-      GraphicsMagick is the swiss army knife of image processing, providing a
-      robust and efficient collection of tools and libraries which support
-      reading, writing, and manipulating an image in over 92 major formats
-      including important formats like DPX, GIF, JPEG, JPEG-2000, JXL, PNG, PDF,
-      PNM, TIFF, and WebP.
-    '';
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "gm";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/applications/graphics/graphicsmagick/imagemagick-compat.nix b/pkgs/applications/graphics/graphicsmagick/imagemagick-compat.nix
deleted file mode 100644
index 9e278da037bc..000000000000
--- a/pkgs/applications/graphics/graphicsmagick/imagemagick-compat.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, graphicsmagick
-, stdenvNoCC
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "graphicsmagick-imagemagick-compat";
-  inherit (graphicsmagick) version;
-
-  outputs = [ "out" "man" ];
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  # TODO: symlink libraries?
-  installPhase = let
-    utilities = [
-      "animate"
-      "composite"
-      "conjure"
-      "convert"
-      "display"
-      "identify"
-      "import"
-      "mogrify"
-      "montage"
-    ];
-    linkUtilityBin = utility: ''
-      ln -s ${lib.getExe graphicsmagick} "$out/bin/${utility}"
-    '';
-    linkUtilityMan = utility: ''
-      ln -s ${lib.getMan graphicsmagick}/share/man/man1/gm.1.gz "$man/share/man/man1/${utility}.1.gz"
-    '';
-  in ''
-    runHook preInstall
-
-    mkdir -p "$out"/bin
-    ${lib.concatStringsSep "\n" (map linkUtilityBin utilities)}
-    mkdir -p "$man"/share/man/man1
-    ${lib.concatStringsSep "\n" (map linkUtilityMan utilities)}
-
-    runHook postInstall
-  '';
-
-  meta = graphicsmagick.meta // {
-    description = "A repack of GraphicsMagick that provides compatibility with ImageMagick interfaces";
-  };
-}
diff --git a/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch b/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch
new file mode 100644
index 000000000000..3cda06c3f07c
--- /dev/null
+++ b/pkgs/by-name/gr/graphicsmagick/001-disable-popen.patch
@@ -0,0 +1,12 @@
+https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
+
+--- a/magick/blob.c Sat Nov 07 14:49:16 2015 -0600
++++ b/magick/blob.c Sun May 29 14:12:57 2016 -0500
+@@ -68,6 +68,7 @@
+ */
+ #define DefaultBlobQuantum  65541
+ 
++#undef HAVE_POPEN
+ 
+ /*
+   Enum declarations.
diff --git a/pkgs/by-name/gr/graphicsmagick/imagemagick-compat.nix b/pkgs/by-name/gr/graphicsmagick/imagemagick-compat.nix
new file mode 100644
index 000000000000..9e278da037bc
--- /dev/null
+++ b/pkgs/by-name/gr/graphicsmagick/imagemagick-compat.nix
@@ -0,0 +1,48 @@
+{ lib
+, graphicsmagick
+, stdenvNoCC
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "graphicsmagick-imagemagick-compat";
+  inherit (graphicsmagick) version;
+
+  outputs = [ "out" "man" ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  # TODO: symlink libraries?
+  installPhase = let
+    utilities = [
+      "animate"
+      "composite"
+      "conjure"
+      "convert"
+      "display"
+      "identify"
+      "import"
+      "mogrify"
+      "montage"
+    ];
+    linkUtilityBin = utility: ''
+      ln -s ${lib.getExe graphicsmagick} "$out/bin/${utility}"
+    '';
+    linkUtilityMan = utility: ''
+      ln -s ${lib.getMan graphicsmagick}/share/man/man1/gm.1.gz "$man/share/man/man1/${utility}.1.gz"
+    '';
+  in ''
+    runHook preInstall
+
+    mkdir -p "$out"/bin
+    ${lib.concatStringsSep "\n" (map linkUtilityBin utilities)}
+    mkdir -p "$man"/share/man/man1
+    ${lib.concatStringsSep "\n" (map linkUtilityMan utilities)}
+
+    runHook postInstall
+  '';
+
+  meta = graphicsmagick.meta // {
+    description = "A repack of GraphicsMagick that provides compatibility with ImageMagick interfaces";
+  };
+}
diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
new file mode 100644
index 000000000000..d19701d4f31a
--- /dev/null
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -0,0 +1,112 @@
+{ lib
+, bzip2
+, callPackage
+, coreutils
+, fetchurl
+, fixDarwinDylibNames
+, freetype
+, ghostscript
+, graphviz
+, libX11
+, libjpeg
+, libpng
+, libtiff
+, libtool
+, libwebp
+, libxml2
+, nukeReferences
+, quantumdepth ? 8
+, runCommand
+, stdenv
+, xz
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graphicsmagick";
+  version = "1.3.39";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${finalAttrs.version}.tar.xz";
+    hash = "sha256-SE/M/Ssvr2wrqRUUaezlByvLkbpO1z517T2ORsdZ1Vc=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  patches = [
+    # CVE Request: GraphicsMagick and ImageMagick popen() shell vulnerability
+    # via filename
+    # https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
+    ./001-disable-popen.patch
+  ];
+
+  buildInputs = [
+    bzip2
+    freetype
+    ghostscript
+    graphviz
+    libX11
+    libjpeg
+    libpng
+    libtiff
+    libtool
+    libwebp
+    libxml2
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    nukeReferences
+    xz
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  configureFlags = [
+    # specify delegates explicitly otherwise `gm` will invoke the build
+    # coreutils for filetypes it doesn't natively support.
+    "MVDelegate=${lib.getExe' coreutils "mv"}"
+    (lib.enableFeature true "shared")
+    (lib.withFeature true "frozenpaths")
+    (lib.withFeatureAs true "quantum-depth" (toString quantumdepth))
+    (lib.withFeatureAs true "gslib" "yes")
+  ];
+
+  # Remove CFLAGS from the binaries to avoid closure bloat.
+  # In the past we have had -dev packages in the closure of the binaries soley
+  # due to the string references.
+  postConfigure = ''
+    nuke-refs -e $out ./magick/magick_config.h
+  '';
+
+  postInstall = ''
+    sed -i 's/-ltiff.*'\'/\'/ $out/bin/*
+  '';
+
+  passthru = {
+    imagemagick-compat = callPackage ./imagemagick-compat.nix {
+      graphicsmagick = finalAttrs.finalPackage;
+    };
+    tests = {
+      issue-157920 = runCommand "issue-157920-regression-test" {
+        buildInputs = [ finalAttrs.finalPackage ];
+      } ''
+        gm convert ${graphviz}/share/graphviz/doc/pdf/neatoguide.pdf jpg:$out
+      '';
+    };
+  };
+
+  meta = {
+    homepage = "http://www.graphicsmagick.org";
+    description = "Swiss army knife of image processing";
+    longDescription = ''
+      GraphicsMagick is the swiss army knife of image processing, providing a
+      robust and efficient collection of tools and libraries which support
+      reading, writing, and manipulating an image in over 92 major formats
+      including important formats like DPX, GIF, JPEG, JPEG-2000, JXL, PNG, PDF,
+      PNM, TIFF, and WebP.
+    '';
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    mainProgram = "gm";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4d9de49206c..b4e317d45f8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32301,7 +32301,6 @@ with pkgs;
         pythonPackages = python3Packages;
   };
 
-  graphicsmagick = callPackage ../applications/graphics/graphicsmagick { };
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
