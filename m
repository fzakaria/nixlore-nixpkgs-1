From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkvtoolnix: 87.0 -> 91.0, move to pkgs/by-name
Date: Wed, 02 Apr 2025 16:08:23 +0000
Message-ID: <395529.patch.f548ef6931d0@nixpkgs.nixlore.dev>
In-Reply-To: <395529@nixpkgs.nixlore.dev>
References: <395529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529/commits/f548ef6931d00008bd74996751b61a8a298a4a32
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update mkvtoolnix from 87.0 to 91.0
- Switch source URL to Codeberg (upstream moved)
- Update hash for new release
- Remove unused libiconv dependency
- Use Qt6 components (qt6.qtbase/qtmultimedia)
- Add nix-update-script
- Fix meta attributes
- Move to pkgs/by-name
---
 .../applications/video/mkvtoolnix/default.nix | 155 ------------------
 pkgs/by-name/mk/mkvtoolnix/package.nix        | 151 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 151 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/applications/video/mkvtoolnix/default.nix
 create mode 100644 pkgs/by-name/mk/mkvtoolnix/package.nix

diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
deleted file mode 100644
index 3577d62b0ce1..000000000000
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  pkg-config,
-  autoreconfHook,
-  rake,
-  boost,
-  cmark,
-  docbook_xsl,
-  expat,
-  fetchpatch2,
-  file,
-  flac,
-  fmt,
-  gettext,
-  gmp,
-  gtest,
-  libdvdread,
-  libebml,
-  libiconv,
-  libmatroska,
-  libogg,
-  libvorbis,
-  libxslt,
-  nlohmann_json,
-  pugixml,
-  qtbase,
-  qtmultimedia,
-  qtwayland,
-  utf8cpp,
-  xdg-utils,
-  zlib,
-  withGUI ? true,
-  wrapQtAppsHook,
-}:
-
-let
-  inherit (lib)
-    enableFeature
-    getDev
-    getLib
-    optionals
-    optionalString
-    ;
-
-  phase = name: args: ''
-    runHook pre${name}
-
-    rake ${args}
-
-    runHook post${name}
-  '';
-
-in
-stdenv.mkDerivation rec {
-  pname = "mkvtoolnix";
-  version = "87.0";
-
-  src = fetchFromGitLab {
-    owner = "mbunkus";
-    repo = "mkvtoolnix";
-    rev = "release-${version}";
-    hash = "sha256-UU57ZgH1sxCXspwfKXScw08aJYiv+k526U8q8N1tA+4=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://gitlab.com/mbunkus/mkvtoolnix/-/commit/fc83003f541ac690fe308c3f4ac36e62814a40db.diff";
-      hash = "sha256-HOS79g5xm70upV5Okv1COEg0SanXs7brRRB59Ofx5HA=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    docbook_xsl
-    gettext
-    gtest
-    libxslt
-    pkg-config
-    rake
-  ] ++ optionals withGUI [ wrapQtAppsHook ];
-
-  # qtbase and qtmultimedia are needed without the GUI
-  buildInputs =
-    [
-      boost
-      expat
-      file
-      flac
-      fmt
-      gmp
-      libdvdread
-      libebml
-      libmatroska
-      libogg
-      libvorbis
-      nlohmann_json
-      pugixml
-      qtbase
-      qtmultimedia
-      utf8cpp
-      xdg-utils
-      zlib
-    ]
-    ++ optionals withGUI [ cmark ]
-    ++ optionals stdenv.hostPlatform.isLinux [ qtwayland ];
-
-  # autoupdate is not needed but it silences a ton of pointless warnings
-  postPatch = ''
-    patchShebangs . > /dev/null
-    autoupdate configure.ac ac/*.m4
-  '';
-
-  configureFlags = [
-    "--disable-debug"
-    "--disable-precompiled-headers"
-    "--disable-profiling"
-    "--disable-static-qt"
-    "--disable-update-check"
-    "--enable-optimization"
-    "--with-boost-libdir=${getLib boost}/lib"
-    "--with-docbook-xsl-root=${docbook_xsl}/share/xml/docbook-xsl"
-    "--with-gettext"
-    "--with-extra-includes=${getDev utf8cpp}/include/utf8cpp"
-    "--with-extra-libs=${getLib utf8cpp}/lib"
-    (enableFeature withGUI "gui")
-  ];
-
-  buildPhase = phase "Build" "";
-
-  installPhase = phase "Install" "install";
-
-  doCheck = true;
-
-  checkPhase = phase "Check" "tests:run_unit";
-
-  dontWrapQtApps = true;
-
-  postFixup = optionalString withGUI ''
-    wrapQtApp $out/bin/mkvtoolnix-gui
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform tools for Matroska";
-    homepage = "https://mkvtoolnix.download/";
-    license = licenses.gpl2Only;
-    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvtoolnix";
-    maintainers = with maintainers; [
-      codyopel
-      rnhmjoj
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
new file mode 100644
index 000000000000..4d1af75b0af6
--- /dev/null
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  pkg-config,
+  autoreconfHook,
+  rake,
+  boost,
+  cmark,
+  docbook_xsl,
+  expat,
+  file,
+  flac,
+  fmt,
+  gettext,
+  gmp,
+  gtest,
+  libdvdread,
+  libebml,
+  libiconv,
+  libmatroska,
+  libogg,
+  libvorbis,
+  libxslt,
+  nlohmann_json,
+  pugixml,
+  qt6,
+  utf8cpp,
+  xdg-utils,
+  zlib,
+  nix-update-script,
+  withGUI ? true,
+}:
+
+let
+  inherit (lib)
+    enableFeature
+    getDev
+    getLib
+    optionals
+    optionalString
+    ;
+
+  phase = name: args: ''
+    runHook pre${name}
+
+    rake ${args}
+
+    runHook post${name}
+  '';
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mkvtoolnix";
+  version = "91.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "mbunkus";
+    repo = "mkvtoolnix";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-cBzW8zj2JxzhdMkvs8nWiBID/8FSMT7FkrZ78c0f0ts=";
+  };
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=release-(.*)" ];
+    };
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xsl
+    gettext
+    gtest
+    libxslt
+    pkg-config
+    rake
+  ] ++ optionals withGUI [ qt6.wrapQtAppsHook ];
+
+  # qtbase and qtmultimedia are needed without the GUI
+  buildInputs =
+    [
+      boost
+      expat
+      file
+      flac
+      fmt
+      gmp
+      libdvdread
+      libebml
+      libmatroska
+      libogg
+      libvorbis
+      nlohmann_json
+      pugixml
+      qt6.qtbase
+      qt6.qtmultimedia
+      utf8cpp
+      xdg-utils
+      zlib
+    ]
+    ++ optionals withGUI [ cmark ]
+    ++ optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
+
+  # autoupdate is not needed but it silences a ton of pointless warnings
+  postPatch = ''
+    patchShebangs . > /dev/null
+    autoupdate configure.ac ac/*.m4
+  '';
+
+  configureFlags = [
+    "--disable-debug"
+    "--disable-precompiled-headers"
+    "--disable-profiling"
+    "--disable-update-check"
+    "--enable-optimization"
+    "--with-boost-libdir=${getLib boost}/lib"
+    "--with-docbook-xsl-root=${docbook_xsl}/share/xml/docbook-xsl"
+    "--with-gettext"
+    "--with-extra-includes=${getDev utf8cpp}/include/utf8cpp"
+    "--with-extra-libs=${getLib utf8cpp}/lib"
+    (enableFeature withGUI "gui")
+  ];
+
+  buildPhase = phase "Build" "";
+
+  installPhase = phase "Install" "install";
+
+  doCheck = true;
+
+  checkPhase = phase "Check" "tests:run_unit";
+
+  dontWrapQtApps = true;
+
+  postFixup = optionalString withGUI ''
+    wrapQtApp $out/bin/mkvtoolnix-gui
+  '';
+
+  meta = {
+    description = "Cross-platform tools for Matroska";
+    homepage = "https://mkvtoolnix.download/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvtoolnix";
+    maintainers = with lib.maintainers; [
+      codyopel
+      rnhmjoj
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5e04f33882e..1dac5f426e5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10672,8 +10672,6 @@ with pkgs;
       ;
   };
 
-  mkvtoolnix = qt6Packages.callPackage ../applications/video/mkvtoolnix { };
-
   mkvtoolnix-cli = mkvtoolnix.override {
     withGUI = false;
   };
