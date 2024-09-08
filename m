From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gscan2pdf: migrate to `pkgs/by-name` overlay
Date: Sun, 08 Sep 2024 18:11:19 +0000
Message-ID: <340566.patch.e2c2aae222d4@nixpkgs.nixlore.dev>
In-Reply-To: <340566@nixpkgs.nixlore.dev>
References: <340566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340566/commits/e2c2aae222d423938f0925360d65ab4f1f467c73
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gscan2pdf/default.nix            | 140 ------------------
 .../graphics/gscan2pdf/image-utf8-fix.patch   |  32 ----
 .../by-name/gs/gscan2pdf/image-utf8-fix.patch |  32 ++++
 pkgs/by-name/gs/gscan2pdf/package.nix         | 140 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 172 insertions(+), 174 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gscan2pdf/default.nix
 delete mode 100644 pkgs/applications/graphics/gscan2pdf/image-utf8-fix.patch
 create mode 100644 pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
 create mode 100644 pkgs/by-name/gs/gscan2pdf/package.nix

diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
deleted file mode 100644
index 62acb1713c17..000000000000
--- a/pkgs/applications/graphics/gscan2pdf/default.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{ lib, fetchurl, perlPackages, wrapGAppsHook3,
-  # libs
-  librsvg, sane-backends, sane-frontends,
-  # runtime dependencies
-  imagemagick, libtiff, djvulibre, poppler_utils, ghostscript, unpaper, pdftk,
-  # test dependencies
-  xvfb-run, liberation_ttf, file, tesseract }:
-
-perlPackages.buildPerlPackage rec {
-  pname = "gscan2pdf";
-  version = "2.13.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gscan2pdf/gscan2pdf-${version}.tar.xz";
-    hash = "sha256-QAs6fsQDe9+nKM/OAVZUHB034K72jHsKoA2LY2JQa8Y=";
-  };
-
-  patches = [
-    # fixes an error with utf8 file names. See https://sourceforge.net/p/gscan2pdf/bugs/400
-    ./image-utf8-fix.patch
-  ];
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  buildInputs =
-    [ librsvg sane-backends sane-frontends ] ++
-    (with perlPackages; [
-      Gtk3
-      Gtk3ImageView
-      Gtk3SimpleList
-      Cairo
-      CairoGObject
-      Glib
-      GlibObjectIntrospection
-      GooCanvas2
-      GraphicsTIFF
-      IPCSystemSimple
-      LocaleCodes
-      LocaleGettext
-      PDFBuilder
-      ImagePNGLibpng
-      ImageSane
-      SetIntSpan
-      ImageMagick
-      ConfigGeneral
-      ListMoreUtils
-      HTMLParser
-      ProcProcessTable
-      LogLog4perl
-      TryTiny
-      DataUUID
-      DateCalc
-      IOString
-      FilesysDf
-      SubOverride
-    ]);
-
-  postPatch = let
-    fontSubstitute = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
-  in ''
-    # Required for the program to properly load its SVG assets
-    substituteInPlace bin/gscan2pdf \
-      --replace "/usr/share" "$out/share"
-
-    # Substitute the non-free Helvetica font in the tests
-    sed -i 's|-pointsize|-font ${fontSubstitute} -pointsize|g' t/*.t
-  '';
-
-  postInstall = ''
-    # Remove impurity
-    find $out -type f -name "*.pod" -delete
-
-    # Add runtime dependencies
-    wrapProgram "$out/bin/gscan2pdf" \
-      --prefix PATH : "${sane-backends}/bin" \
-      --prefix PATH : "${imagemagick}/bin" \
-      --prefix PATH : "${libtiff}/bin" \
-      --prefix PATH : "${djvulibre}/bin" \
-      --prefix PATH : "${poppler_utils}/bin" \
-      --prefix PATH : "${ghostscript}/bin" \
-      --prefix PATH : "${unpaper}/bin" \
-      --prefix PATH : "${pdftk}/bin"
-  '';
-
-  enableParallelBuilding = true;
-
-  installTargets = [ "install" ];
-
-  outputs = [ "out" "man" ];
-
-  nativeCheckInputs = [
-    imagemagick
-    libtiff
-    djvulibre
-    poppler_utils
-    ghostscript
-    unpaper
-    pdftk
-
-    xvfb-run
-    file
-    tesseract # tests are expecting tesseract 3.x precisely
-  ] ++ (with perlPackages; [
-    TestPod
-  ]);
-
-  checkPhase = ''
-    # Temporarily disable a dubiously failing test:
-    # t/169_import_scan.t ........................... 1/1
-    # #   Failed test 'variable-height scan imported with expected size'
-    # #   at t/169_import_scan.t line 50.
-    # #          got: '179'
-    # #     expected: '296'
-    # # Looks like you failed 1 test of 1.
-    # t/169_import_scan.t ........................... Dubious, test returned 1 (wstat 256, 0x100)
-    rm t/169_import_scan.t
-
-    # Disable a test failing because of a warning interfering with the pinned output
-    # t/3722_user_defined.t ......................... 1/2
-    #   Failed test 'user_defined caught error injected in queue'
-    #   at t/3722_user_defined.t line 41.
-    #          got: 'error
-    # WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"'
-    #     expected: 'error'
-    # Looks like you failed 1 test of 2.
-    rm t/3722_user_defined.t
-
-    export XDG_CACHE_HOME="$(mktemp -d)"
-    xvfb-run -s '-screen 0 800x600x24' \
-      make test
-  '';
-
-  meta = with lib; {
-    description = "GUI to produce PDFs or DjVus from scanned documents";
-    homepage = "https://gscan2pdf.sourceforge.net/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pacien ];
-    mainProgram = "gscan2pdf";
-  };
-}
diff --git a/pkgs/applications/graphics/gscan2pdf/image-utf8-fix.patch b/pkgs/applications/graphics/gscan2pdf/image-utf8-fix.patch
deleted file mode 100644
index fa1d03e0309a..000000000000
--- a/pkgs/applications/graphics/gscan2pdf/image-utf8-fix.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/bin/gscan2pdf b/bin/gscan2pdf
-index e075b0f2..ff124522 100755
---- a/bin/gscan2pdf
-+++ b/bin/gscan2pdf
-@@ -3434,9 +3434,11 @@ sub save_image {
-         if ( @{$list_of_pages} > 1 ) {
-             my $w = length scalar @{$list_of_pages};
-             for ( 1 .. @{$list_of_pages} ) {
-+                _utf8_on($filename);
-                 my $current_filename =
-                   sprintf "${filename}_%0${w}d.$SETTING{'image type'}",
-                   $_;
-+                _utf8_off($filename);
-                 if ( -f $current_filename ) {
-                     my $text = sprintf __('This operation would overwrite %s'),
-                       $current_filename;
-@@ -3450,11 +3452,15 @@ sub save_image {
-                     return;
-                 }
-             }
-+            _utf8_on($filename);
-             $filename = "${filename}_%0${w}d.$SETTING{'image type'}";
-+            _utf8_off($filename);
-         }
-         else {
-             if ( $filename !~ /[.]$SETTING{'image type'}$/ixsm ) {
-+                _utf8_on($filename);
-                 $filename = "$filename.$SETTING{'image type'}";
-+                _utf8_off($filename);
-                 return if ( file_exists( $file_chooser, $filename ) );
-             }
-             return if ( file_writable( $file_chooser, $filename ) );
diff --git a/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch b/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
new file mode 100644
index 000000000000..fa1d03e0309a
--- /dev/null
+++ b/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
@@ -0,0 +1,32 @@
+diff --git a/bin/gscan2pdf b/bin/gscan2pdf
+index e075b0f2..ff124522 100755
+--- a/bin/gscan2pdf
++++ b/bin/gscan2pdf
+@@ -3434,9 +3434,11 @@ sub save_image {
+         if ( @{$list_of_pages} > 1 ) {
+             my $w = length scalar @{$list_of_pages};
+             for ( 1 .. @{$list_of_pages} ) {
++                _utf8_on($filename);
+                 my $current_filename =
+                   sprintf "${filename}_%0${w}d.$SETTING{'image type'}",
+                   $_;
++                _utf8_off($filename);
+                 if ( -f $current_filename ) {
+                     my $text = sprintf __('This operation would overwrite %s'),
+                       $current_filename;
+@@ -3450,11 +3452,15 @@ sub save_image {
+                     return;
+                 }
+             }
++            _utf8_on($filename);
+             $filename = "${filename}_%0${w}d.$SETTING{'image type'}";
++            _utf8_off($filename);
+         }
+         else {
+             if ( $filename !~ /[.]$SETTING{'image type'}$/ixsm ) {
++                _utf8_on($filename);
+                 $filename = "$filename.$SETTING{'image type'}";
++                _utf8_off($filename);
+                 return if ( file_exists( $file_chooser, $filename ) );
+             }
+             return if ( file_writable( $file_chooser, $filename ) );
diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
new file mode 100644
index 000000000000..62acb1713c17
--- /dev/null
+++ b/pkgs/by-name/gs/gscan2pdf/package.nix
@@ -0,0 +1,140 @@
+{ lib, fetchurl, perlPackages, wrapGAppsHook3,
+  # libs
+  librsvg, sane-backends, sane-frontends,
+  # runtime dependencies
+  imagemagick, libtiff, djvulibre, poppler_utils, ghostscript, unpaper, pdftk,
+  # test dependencies
+  xvfb-run, liberation_ttf, file, tesseract }:
+
+perlPackages.buildPerlPackage rec {
+  pname = "gscan2pdf";
+  version = "2.13.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gscan2pdf/gscan2pdf-${version}.tar.xz";
+    hash = "sha256-QAs6fsQDe9+nKM/OAVZUHB034K72jHsKoA2LY2JQa8Y=";
+  };
+
+  patches = [
+    # fixes an error with utf8 file names. See https://sourceforge.net/p/gscan2pdf/bugs/400
+    ./image-utf8-fix.patch
+  ];
+
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  buildInputs =
+    [ librsvg sane-backends sane-frontends ] ++
+    (with perlPackages; [
+      Gtk3
+      Gtk3ImageView
+      Gtk3SimpleList
+      Cairo
+      CairoGObject
+      Glib
+      GlibObjectIntrospection
+      GooCanvas2
+      GraphicsTIFF
+      IPCSystemSimple
+      LocaleCodes
+      LocaleGettext
+      PDFBuilder
+      ImagePNGLibpng
+      ImageSane
+      SetIntSpan
+      ImageMagick
+      ConfigGeneral
+      ListMoreUtils
+      HTMLParser
+      ProcProcessTable
+      LogLog4perl
+      TryTiny
+      DataUUID
+      DateCalc
+      IOString
+      FilesysDf
+      SubOverride
+    ]);
+
+  postPatch = let
+    fontSubstitute = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
+  in ''
+    # Required for the program to properly load its SVG assets
+    substituteInPlace bin/gscan2pdf \
+      --replace "/usr/share" "$out/share"
+
+    # Substitute the non-free Helvetica font in the tests
+    sed -i 's|-pointsize|-font ${fontSubstitute} -pointsize|g' t/*.t
+  '';
+
+  postInstall = ''
+    # Remove impurity
+    find $out -type f -name "*.pod" -delete
+
+    # Add runtime dependencies
+    wrapProgram "$out/bin/gscan2pdf" \
+      --prefix PATH : "${sane-backends}/bin" \
+      --prefix PATH : "${imagemagick}/bin" \
+      --prefix PATH : "${libtiff}/bin" \
+      --prefix PATH : "${djvulibre}/bin" \
+      --prefix PATH : "${poppler_utils}/bin" \
+      --prefix PATH : "${ghostscript}/bin" \
+      --prefix PATH : "${unpaper}/bin" \
+      --prefix PATH : "${pdftk}/bin"
+  '';
+
+  enableParallelBuilding = true;
+
+  installTargets = [ "install" ];
+
+  outputs = [ "out" "man" ];
+
+  nativeCheckInputs = [
+    imagemagick
+    libtiff
+    djvulibre
+    poppler_utils
+    ghostscript
+    unpaper
+    pdftk
+
+    xvfb-run
+    file
+    tesseract # tests are expecting tesseract 3.x precisely
+  ] ++ (with perlPackages; [
+    TestPod
+  ]);
+
+  checkPhase = ''
+    # Temporarily disable a dubiously failing test:
+    # t/169_import_scan.t ........................... 1/1
+    # #   Failed test 'variable-height scan imported with expected size'
+    # #   at t/169_import_scan.t line 50.
+    # #          got: '179'
+    # #     expected: '296'
+    # # Looks like you failed 1 test of 1.
+    # t/169_import_scan.t ........................... Dubious, test returned 1 (wstat 256, 0x100)
+    rm t/169_import_scan.t
+
+    # Disable a test failing because of a warning interfering with the pinned output
+    # t/3722_user_defined.t ......................... 1/2
+    #   Failed test 'user_defined caught error injected in queue'
+    #   at t/3722_user_defined.t line 41.
+    #          got: 'error
+    # WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"'
+    #     expected: 'error'
+    # Looks like you failed 1 test of 2.
+    rm t/3722_user_defined.t
+
+    export XDG_CACHE_HOME="$(mktemp -d)"
+    xvfb-run -s '-screen 0 800x600x24' \
+      make test
+  '';
+
+  meta = with lib; {
+    description = "GUI to produce PDFs or DjVus from scanned documents";
+    homepage = "https://gscan2pdf.sourceforge.net/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ pacien ];
+    mainProgram = "gscan2pdf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e04133b8757c..f954175ade23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5281,8 +5281,6 @@ with pkgs;
 
   grobi = callPackage ../tools/X11/grobi { };
 
-  gscan2pdf = callPackage ../applications/graphics/gscan2pdf { };
-
   gsctl = callPackage ../applications/misc/gsctl { };
 
   gsocket = callPackage ../tools/networking/gsocket { };
