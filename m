From: "leguteape" <45424904+leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add `wuimg` w1.3 and `flif` v0.4 packages
Date: Sat, 31 May 2025 12:20:28 +0000
Message-ID: <412656.patch.04cf583ae2a0@nixpkgs.nixlore.dev>
In-Reply-To: <412656@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656/commits/04cf583ae2a040849622ceaf9c5d837cf47a8f8a
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |   6 ++
 pkgs/by-name/fl/flif/package.nix  |  58 ++++++++++
 pkgs/by-name/wu/wuimg/package.nix | 173 ++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)
 create mode 100644 pkgs/by-name/fl/flif/package.nix
 create mode 100644 pkgs/by-name/wu/wuimg/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1535d786f51d..6d8880818c10 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14542,6 +14542,12 @@
     githubId = 4701504;
     name = "James Robinson";
   };
+  leguteape = {
+    email = "workerap@protonmail.com";
+    github = "leguteape";
+    githubId = 45424904;
+    name = "Aashish P";
+  };
   leha44581 = {
     email = "leha55481@gmail.com";
     github = "Leha44581";
diff --git a/pkgs/by-name/fl/flif/package.nix b/pkgs/by-name/fl/flif/package.nix
new file mode 100644
index 000000000000..fc77712e1743
--- /dev/null
+++ b/pkgs/by-name/fl/flif/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libpng,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flif";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "FLIF-hub";
+    repo = "FLIF";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S2RYno5u50jCgu412yMeXxUoyQzeaCqr8U13XC43y8o=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libpng ];
+
+  # Enable lto with parallel compilation
+  env.CXXFLAGS = "-flto=auto";
+
+  postUnpack = ''
+    sourceRoot=''${sourceRoot}/src
+    echo Source root reset to ''${sourceRoot}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    make install PREFIX=$out
+    make install-dev PREFIX=$out
+
+    runHook postInstall
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  meta = {
+    description = "Free Lossless Image Format";
+    homepage = "https://flif.info";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ leguteape ];
+    mainProgram = "flif";
+    platforms = lib.platforms.unix;
+    longDescription = ''
+      A novel lossless image format which outperforms PNG,
+      lossless WebP, lossless BPG, lossless JPEG2000,
+      and lossless JPEG XR in terms of compression ratio.
+    '';
+  };
+})
diff --git a/pkgs/by-name/wu/wuimg/package.nix b/pkgs/by-name/wu/wuimg/package.nix
new file mode 100644
index 000000000000..ea6fee4656d2
--- /dev/null
+++ b/pkgs/by-name/wu/wuimg/package.nix
@@ -0,0 +1,173 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wayland-scanner,
+  libarchive,
+  libepoxy,
+  exiv2,
+  icu,
+  lcms,
+  libuchardet,
+  wayland,
+  libGL,
+  libxkbcommon,
+  wayland-protocols,
+  libdrm,
+  libgbm,
+  glfw,
+  zlib,
+  libavif,
+  flif,
+  giflib,
+  libheif,
+  jbigkit,
+  jbig2dec,
+  libjpeg,
+  openjpeg,
+  charls,
+  libjxl,
+  lerc,
+  libpng,
+  libraw,
+  librsvg,
+  libtiff,
+  libwebp,
+  withX11 ? false,
+  exoticImageFormats ? true,
+}:
+let
+  # Use `ar` with lto support
+  ar =
+    stdenv.cc.bintools.targetPrefix
+    + (
+      if stdenv.cc.isClang then
+        "llvm-ar"
+      else if stdenv.cc.isGNU then
+        "gcc-ar"
+      else
+        "ar"
+    );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wuimg";
+  version = "1.3";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "kaleido";
+    repo = "wuimg";
+    tag = "w${finalAttrs.version}";
+    hash = "sha256-TT3dGFKuWPyNiGxBDLoVswXcpB1vNaAMTMdMMLL1BO0=";
+  };
+
+  mesonFlags = [
+    # Enable lto
+    "-Db_lto=true"
+  ]
+  ++ lib.optionals (!withX11) [
+    # Configure X11 support
+    "-Dwindow_glfw=disabled"
+  ]
+  ++ lib.optionals (!exoticImageFormats) [
+    # Disable all external formats
+    "-Dauto_features=disabled"
+    "-Ddisable_external=true"
+    # Except jpeg, png, svg, webp
+    "-Djpeg=enabled"
+    "-Dpng=enabled"
+    "-Dsvg=enabled"
+    "-Dwebp=enabled"
+    # Also, enable wayland and drm backends
+    "-Dwindow_wayland=enabled"
+    "-Dwindow_drm=enabled"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    # Minimum
+    libarchive
+    libepoxy
+    exiv2
+    icu
+    lcms
+    libuchardet
+
+    # Wayland
+    wayland
+    libGL
+    libxkbcommon
+    wayland-protocols
+
+    # DRM/KMS
+    libdrm
+    libgbm
+
+    # Minimal external formats
+    libjpeg
+    libpng
+    librsvg
+    libwebp
+  ]
+  ++ lib.optionals withX11 [ glfw ]
+  ++ lib.optionals exoticImageFormats [
+    # More exotic external formats
+    zlib
+    libavif
+    flif
+    giflib
+    libheif
+    jbigkit
+    jbig2dec
+    openjpeg
+    charls
+    libjxl
+    lerc
+    libraw
+    libtiff
+  ];
+
+  preConfigure = ''
+    export AR="${ar}"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    meson compile
+    meson compile wuconv
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    install -Dm755 src/wuconv $out/bin
+  '';
+
+  meta = {
+    description = "Minimalistic but not barebones image viewer";
+    homepage = "https://codeberg.org/kaleido/wuimg";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ leguteape ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wu";
+    longDescription = ''
+      wu is a minimalistic but not barebones image viewer. It aims for comfort,
+      speed, accurate color rendering, and format documentation/preservation.
+      wu is meant as a terminal companion, so launching from one is recommended.
+    '';
+  };
+})
