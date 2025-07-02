From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] libxml2: rename default.nix to common.nix
Date: Wed, 02 Jul 2025 10:03:05 +0000
Message-ID: <421740.patch.e67ade88a3b6@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740/commits/e67ade88a3b65e00b61e9cabd7f29cf69c1f8f8d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix | 167 ++++++++++++++++++
 .../development/libraries/libxml2/default.nix | 167 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 168 insertions(+), 168 deletions(-)
 create mode 100644 pkgs/development/libraries/libxml2/common.nix
 delete mode 100644 pkgs/development/libraries/libxml2/default.nix

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
new file mode 100644
index 000000000000..f222324778c0
--- /dev/null
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -0,0 +1,167 @@
+{
+  stdenv,
+  darwin,
+  lib,
+  fetchFromGitLab,
+  pkg-config,
+  autoreconfHook,
+  python3,
+  ncurses,
+  findXMLCatalogs,
+  libiconv,
+  # Python limits cross-compilation to an allowlist of host OSes.
+  # https://github.com/python/cpython/blob/dfad678d7024ab86d265d84ed45999e031a03691/configure.ac#L534-L562
+  pythonSupport ?
+    enableShared
+    && (
+      stdenv.hostPlatform == stdenv.buildPlatform
+      || stdenv.hostPlatform.isCygwin
+      || stdenv.hostPlatform.isLinux
+      || stdenv.hostPlatform.isWasi
+    ),
+  icuSupport ? false,
+  icu,
+  zlibSupport ? false,
+  zlib,
+  enableShared ? !stdenv.hostPlatform.isMinGW && !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+  gnome,
+  testers,
+  enableHttp ? false,
+}:
+
+let
+  # libxml2 is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
+  # that does not propagate xcrun.
+  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "libxml2";
+  version = "2.14.5";
+
+  outputs =
+    [
+      "bin"
+      "dev"
+      "out"
+      "devdoc"
+    ]
+    ++ lib.optional pythonSupport "py"
+    ++ lib.optional (enableStatic && enableShared) "static";
+  outputMan = "bin";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libxml2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vxKlw8Kz+fgUP6bhWG2+4346WJVzqG0QvPG/BT7RftQ=";
+  };
+
+  patches = [
+    # Unmerged ABI-breaking patch required to fix the following security issues:
+    # - https://gitlab.gnome.org/GNOME/libxslt/-/issues/139
+    # - https://gitlab.gnome.org/GNOME/libxslt/-/issues/140
+    # See also https://gitlab.gnome.org/GNOME/libxml2/-/issues/906
+    # Source: https://github.com/chromium/chromium/blob/4fb4ae8ce3daa399c3d8ca67f2dfb9deffcc7007/third_party/libxml/chromium/xml-attr-extra.patch
+    ./xml-attr-extra.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs =
+    lib.optionals pythonSupport [
+      ncurses
+      python3
+    ]
+    ++ lib.optionals zlibSupport [
+      zlib
+    ];
+
+  propagatedBuildInputs =
+    [
+      findXMLCatalogs
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW) [
+      libiconv
+    ]
+    ++ lib.optionals icuSupport [
+      icu
+    ];
+
+  configureFlags =
+    [
+      "--exec-prefix=${placeholder "dev"}"
+      (lib.enableFeature enableStatic "static")
+      (lib.enableFeature enableShared "shared")
+      (lib.withFeature icuSupport "icu")
+      (lib.withFeature pythonSupport "python")
+      (lib.optionalString pythonSupport "PYTHON=${python3.pythonOnBuildForHost.interpreter}")
+    ]
+    # avoid rebuilds, can be merged into list in version bumps
+    ++ lib.optional enableHttp "--with-http"
+    ++ lib.optional zlibSupport "--with-zlib";
+
+  installFlags = lib.optionals pythonSupport [
+    "pythondir=\"${placeholder "py"}/${python3.sitePackages}\""
+    "pyexecdir=\"${placeholder "py"}/${python3.sitePackages}\""
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = (stdenv.hostPlatform == stdenv.buildPlatform) && stdenv.hostPlatform.libc != "musl";
+  preCheck = lib.optional stdenv.hostPlatform.isDarwin ''
+    export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
+  '';
+
+  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
+    MACOSX_DEPLOYMENT_TARGET=10.16
+  '';
+
+  preInstall = lib.optionalString pythonSupport ''
+    substituteInPlace python/libxml2mod.la --replace-fail "$dev/${python3.sitePackages}" "$py/${python3.sitePackages}"
+  '';
+
+  postFixup =
+    ''
+      moveToOutput bin/xml2-config "$dev"
+      moveToOutput lib/xml2Conf.sh "$dev"
+    ''
+    + lib.optionalString (enableStatic && enableShared) ''
+      moveToOutput lib/libxml2.a "$static"
+    '';
+
+  passthru = {
+    inherit pythonSupport;
+
+    updateScript = gnome.updateScript {
+      packageName = "libxml2";
+      versionPolicy = "none";
+    };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "LibXml2" ];
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/libxml2";
+    description = "XML parsing library for C";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      jtojnar
+    ];
+    pkgConfigModules = [ "libxml-2.0" ];
+  };
+})
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
deleted file mode 100644
index f222324778c0..000000000000
--- a/pkgs/development/libraries/libxml2/default.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-{
-  stdenv,
-  darwin,
-  lib,
-  fetchFromGitLab,
-  pkg-config,
-  autoreconfHook,
-  python3,
-  ncurses,
-  findXMLCatalogs,
-  libiconv,
-  # Python limits cross-compilation to an allowlist of host OSes.
-  # https://github.com/python/cpython/blob/dfad678d7024ab86d265d84ed45999e031a03691/configure.ac#L534-L562
-  pythonSupport ?
-    enableShared
-    && (
-      stdenv.hostPlatform == stdenv.buildPlatform
-      || stdenv.hostPlatform.isCygwin
-      || stdenv.hostPlatform.isLinux
-      || stdenv.hostPlatform.isWasi
-    ),
-  icuSupport ? false,
-  icu,
-  zlibSupport ? false,
-  zlib,
-  enableShared ? !stdenv.hostPlatform.isMinGW && !stdenv.hostPlatform.isStatic,
-  enableStatic ? !enableShared,
-  gnome,
-  testers,
-  enableHttp ? false,
-}:
-
-let
-  # libxml2 is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
-  # that does not propagate xcrun.
-  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-in
-stdenv'.mkDerivation (finalAttrs: {
-  pname = "libxml2";
-  version = "2.14.5";
-
-  outputs =
-    [
-      "bin"
-      "dev"
-      "out"
-      "devdoc"
-    ]
-    ++ lib.optional pythonSupport "py"
-    ++ lib.optional (enableStatic && enableShared) "static";
-  outputMan = "bin";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "libxml2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vxKlw8Kz+fgUP6bhWG2+4346WJVzqG0QvPG/BT7RftQ=";
-  };
-
-  patches = [
-    # Unmerged ABI-breaking patch required to fix the following security issues:
-    # - https://gitlab.gnome.org/GNOME/libxslt/-/issues/139
-    # - https://gitlab.gnome.org/GNOME/libxslt/-/issues/140
-    # See also https://gitlab.gnome.org/GNOME/libxml2/-/issues/906
-    # Source: https://github.com/chromium/chromium/blob/4fb4ae8ce3daa399c3d8ca67f2dfb9deffcc7007/third_party/libxml/chromium/xml-attr-extra.patch
-    ./xml-attr-extra.patch
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  buildInputs =
-    lib.optionals pythonSupport [
-      ncurses
-      python3
-    ]
-    ++ lib.optionals zlibSupport [
-      zlib
-    ];
-
-  propagatedBuildInputs =
-    [
-      findXMLCatalogs
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW) [
-      libiconv
-    ]
-    ++ lib.optionals icuSupport [
-      icu
-    ];
-
-  configureFlags =
-    [
-      "--exec-prefix=${placeholder "dev"}"
-      (lib.enableFeature enableStatic "static")
-      (lib.enableFeature enableShared "shared")
-      (lib.withFeature icuSupport "icu")
-      (lib.withFeature pythonSupport "python")
-      (lib.optionalString pythonSupport "PYTHON=${python3.pythonOnBuildForHost.interpreter}")
-    ]
-    # avoid rebuilds, can be merged into list in version bumps
-    ++ lib.optional enableHttp "--with-http"
-    ++ lib.optional zlibSupport "--with-zlib";
-
-  installFlags = lib.optionals pythonSupport [
-    "pythondir=\"${placeholder "py"}/${python3.sitePackages}\""
-    "pyexecdir=\"${placeholder "py"}/${python3.sitePackages}\""
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = (stdenv.hostPlatform == stdenv.buildPlatform) && stdenv.hostPlatform.libc != "musl";
-  preCheck = lib.optional stdenv.hostPlatform.isDarwin ''
-    export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
-  '';
-
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
-  '';
-
-  preInstall = lib.optionalString pythonSupport ''
-    substituteInPlace python/libxml2mod.la --replace-fail "$dev/${python3.sitePackages}" "$py/${python3.sitePackages}"
-  '';
-
-  postFixup =
-    ''
-      moveToOutput bin/xml2-config "$dev"
-      moveToOutput lib/xml2Conf.sh "$dev"
-    ''
-    + lib.optionalString (enableStatic && enableShared) ''
-      moveToOutput lib/libxml2.a "$static"
-    '';
-
-  passthru = {
-    inherit pythonSupport;
-
-    updateScript = gnome.updateScript {
-      packageName = "libxml2";
-      versionPolicy = "none";
-    };
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-      };
-      cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "LibXml2" ];
-        package = finalAttrs.finalPackage;
-      };
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/libxml2";
-    description = "XML parsing library for C";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      jtojnar
-    ];
-    pkgConfigModules = [ "libxml-2.0" ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d997a1b6824e..ae6fa6207985 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8835,7 +8835,7 @@ with pkgs;
   libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
   libxkbcommon = libxkbcommon_8;
-  libxml2 = callPackage ../development/libraries/libxml2 { };
+  libxml2 = callPackage ../development/libraries/libxml2/common.nix { };
 
   libxml2Python =
     let
