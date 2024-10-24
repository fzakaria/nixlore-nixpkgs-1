From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.pillow: 10.4.0 -> 11.0
Date: Thu, 24 Oct 2024 03:32:32 +0000
Message-ID: <350832.patch.477d7f774836@nixpkgs.nixlore.dev>
In-Reply-To: <350832@nixpkgs.nixlore.dev>
References: <350832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350832/commits/477d7f77483665a57d06c0962189dde3a9395034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/11.0.0.html

Removes the generalization of the package that has become obsolete with
the pillow-simd removal.
---
 .../python-modules/pillow/default.nix         | 184 +++++++++++++-----
 .../python-modules/pillow/generic.nix         | 109 -----------
 pkgs/top-level/python-packages.nix            |  14 +-
 3 files changed, 142 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pillow/generic.nix

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index b5257f5101d2..30d741052a09 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -3,26 +3,35 @@
   stdenv,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
-  isPyPy,
-  defusedxml,
-  olefile,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  pkg-config,
+
+  # native dependencies
   freetype,
+  lcms2,
+  libimagequant,
   libjpeg,
-  zlib,
+  libraqm,
   libtiff,
   libwebp,
-  libxcrypt,
-  tcl,
-  lcms2,
-  tk,
-  libX11,
   libxcb,
   openjpeg,
-  libimagequant,
+  tkinter,
+  zlib,
+
+  # optional dependencies
+  defusedxml,
+  olefile,
+  typing-extensions,
+
+  # tests
   numpy,
+  pytest-cov-stub,
   pytestCheckHook,
-  setuptools,
+
   # for passthru.tests
   imageio,
   matplotlib,
@@ -30,45 +39,112 @@
   pydicom,
   reportlab,
   sage,
-}@args:
-
-import ./generic.nix (
-  rec {
-    pname = "pillow";
-    version = "10.4.0";
-    format = "pyproject";
-
-    disabled = pythonOlder "3.8";
-
-    src = fetchPypi {
-      pname = "pillow";
-      inherit version;
-      hash = "sha256-Fmwc1NJDCbMNYfefSpEUt7IxPXRQkSJ3hV/139fNSgY=";
-    };
-
-    passthru.tests = {
-      inherit
-        imageio
-        matplotlib
-        pilkit
-        pydicom
-        reportlab
-        sage
-        ;
-    };
-
-    meta = with lib; {
-      homepage = "https://python-pillow.org/";
-      description = "Friendly PIL fork (Python Imaging Library)";
-      longDescription = ''
-        The Python Imaging Library (PIL) adds image processing
-        capabilities to your Python interpreter.  This library
-        supports many file formats, and provides powerful image
-        processing and graphics capabilities.
-      '';
-      license = licenses.hpnd;
-      maintainers = with maintainers; [ prikhi ];
-    };
-  }
-  // args
-)
+}:
+
+buildPythonPackage rec {
+  pname = "pillow";
+  version = "11.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-pillow";
+    repo = "pillow";
+    rev = "refs/tags/${version}";
+    hash = "sha256-vWNqzA2ZfJcWexXw790RgyYtP8WDtahoQIX16otCRnk=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # https://pillow.readthedocs.io/en/latest/installation/building-from-source.html#building-from-source
+  buildInputs = [
+    freetype
+    lcms2
+    libimagequant
+    libjpeg
+    libraqm
+    libtiff
+    libwebp
+    libxcb
+    openjpeg
+    tkinter
+    zlib
+  ];
+
+  pypaBuildFlags = [
+    # Disable platform guessing, which tries various FHS paths
+    "--config=setting=--disable-platform-guessing"
+  ];
+
+  preConfigure =
+    let
+      getLibAndInclude = pkg: ''"${pkg.out}/lib", "${lib.getDev pkg}/include"'';
+    in
+    ''
+      # The build process fails to find the pkg-config files for these dependencies
+      substituteInPlace setup.py \
+        --replace-fail 'IMAGEQUANT_ROOT = None' 'IMAGEQUANT_ROOT = ${getLibAndInclude libimagequant}' \
+        --replace-fail 'JPEG2K_ROOT = None' 'JPEG2K_ROOT = ${getLibAndInclude openjpeg}'
+
+      # Build with X11 support
+      export LDFLAGS="$LDFLAGS -L${libxcb}/lib"
+      export CFLAGS="$CFLAGS -I${libxcb.dev}/include"
+    '';
+
+  optional-dependencies = {
+    fpx = [ olefile ];
+    mic = [ olefile ];
+    typing = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+    xmp = [ defusedxml ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    numpy
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  disabledTests =
+    [
+      # Code quality mismathch 9 vs 10
+      "test_pyroma"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Disable darwin tests which require executables: `iconutil` and `screencapture`
+      "test_grab"
+      "test_grabclipboard"
+      "test_save"
+    ];
+
+  disabledTestPaths = lib.optionals stdenv.isDarwin [
+    # Crashes the interpreter
+    "Tests/test_imagetk.py"
+  ];
+
+  passthru.tests = {
+    inherit
+      imageio
+      matplotlib
+      pilkit
+      pydicom
+      reportlab
+      sage
+      ;
+  };
+
+  meta = with lib; {
+    homepage = "https://python-pillow.org";
+    changelog = "https://pillow.readthedocs.io/en/stable/releasenotes/${version}.html";
+    description = "Friendly PIL fork (Python Imaging Library)";
+    longDescription = ''
+      The Python Imaging Library (PIL) adds image processing
+      capabilities to your Python interpreter.  This library
+      supports many file formats, and provides powerful image
+      processing and graphics capabilities.
+    '';
+    license = licenses.mit-cmu;
+    maintainers = with maintainers; [ hexa ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
deleted file mode 100644
index 1ecaea6b205d..000000000000
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  pname,
-  version,
-  src,
-  patches ? [ ],
-  meta,
-  passthru ? { },
-  ...
-}@args:
-
-with args;
-
-buildPythonPackage rec {
-  inherit
-    pname
-    version
-    format
-    src
-    meta
-    passthru
-    patches
-    ;
-
-  # Disable imagefont tests, because they don't work well with infinality:
-  # https://github.com/python-pillow/Pillow/issues/1259
-  postPatch = ''
-    rm Tests/test_imagefont.py
-  '';
-
-  disabledTests =
-    [
-      # Code quality mismathch 9 vs 10
-      "test_pyroma"
-
-      # pillow-simd
-      "test_roundtrip"
-      "test_basic"
-      "test_custom_metadata"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Disable darwin tests which require executables: `iconutil` and `screencapture`
-      "test_grab"
-      "test_grabclipboard"
-      "test_save"
-    ];
-
-  propagatedBuildInputs = [
-    olefile
-  ] ++ lib.optionals (lib.versionAtLeast version "8.2.0") [ defusedxml ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    numpy
-  ];
-
-  nativeBuildInputs = [ setuptools ];
-
-  buildInputs =
-    [
-      freetype
-      libjpeg
-      openjpeg
-      libimagequant
-      zlib
-      libtiff
-      libwebp
-      libxcrypt
-      tcl
-      lcms2
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "7.1.0") [ libxcb ]
-    ++ lib.optionals (isPyPy) [
-      tk
-      libX11
-    ];
-
-  # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
-  # NOTE: The Pillow install script will, by default, add paths like /usr/lib
-  # and /usr/include to the search paths. This can break things when building
-  # on a non-NixOS system that has some libraries installed that are not
-  # installed in Nix (for example, Arch Linux has jpeg2000 but Nix doesn't
-  # build Pillow with this support). We patch the `disable_platform_guessing`
-  # setting here, instead of passing the `--disable-platform-guessing`
-  # command-line option, since the command-line option doesn't work when we run
-  # tests.
-  preConfigure =
-    let
-      libinclude' = pkg: ''"${pkg.out}/lib", "${pkg.out}/include"'';
-      libinclude = pkg: ''"${pkg.out}/lib", "${pkg.dev}/include"'';
-    in
-    ''
-      sed -i "setup.py" \
-          -e 's|^FREETYPE_ROOT =.*$|FREETYPE_ROOT = ${libinclude freetype}|g ;
-              s|^JPEG_ROOT =.*$|JPEG_ROOT = ${libinclude libjpeg}|g ;
-              s|^JPEG2K_ROOT =.*$|JPEG2K_ROOT = ${libinclude openjpeg}|g ;
-              s|^IMAGEQUANT_ROOT =.*$|IMAGEQUANT_ROOT = ${libinclude' libimagequant}|g ;
-              s|^ZLIB_ROOT =.*$|ZLIB_ROOT = ${libinclude zlib}|g ;
-              s|^LCMS_ROOT =.*$|LCMS_ROOT = ${libinclude lcms2}|g ;
-              s|^TIFF_ROOT =.*$|TIFF_ROOT = ${libinclude libtiff}|g ;
-              s|^TCL_ROOT=.*$|TCL_ROOT = ${libinclude' tcl}|g ;
-              s|self\.disable_platform_guessing = None|self.disable_platform_guessing = True|g ;'
-      export LDFLAGS="$LDFLAGS -L${libwebp}/lib"
-      export CFLAGS="$CFLAGS -I${libwebp}/include"
-    ''
-    + lib.optionalString (lib.versionAtLeast version "7.1.0") ''
-      export LDFLAGS="$LDFLAGS -L${libxcb}/lib"
-      export CFLAGS="$CFLAGS -I${libxcb.dev}/include"
-    '';
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 492c9dba514d..7becfdc8c678 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10071,8 +10071,18 @@ self: super: with self; {
   pillowfight = callPackage ../development/python-modules/pillowfight { };
 
   pillow = callPackage ../development/python-modules/pillow {
-    inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
-    inherit (pkgs.xorg) libX11 libxcb;
+    inherit (pkgs)
+      freetype
+      lcms2
+      libimagequant
+      libjpeg
+      libraqm
+      libtiff
+      libwebp
+      openjpeg
+      zlib
+    ;
+    inherit (pkgs.xorg) libxcb;
   };
 
   pillow-heif = callPackage ../development/python-modules/pillow-heif { };
