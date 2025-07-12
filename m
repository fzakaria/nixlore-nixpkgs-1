From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] dmenu{,-wayland}: migrate to `pkgs/by-name`
Date: Sat, 12 Jul 2025 16:26:49 +0000
Message-ID: <424634.patch.2f3357375f2a@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/2f3357375f2a03b87698e8c2fea965dca57e05d7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmenu/default.nix  | 74 -----------------------
 pkgs/applications/misc/dmenu/wayland.nix  | 74 -----------------------
 pkgs/by-name/dm/dmenu-wayland/package.nix | 74 +++++++++++++++++++++++
 pkgs/by-name/dm/dmenu/package.nix         | 74 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  3 -
 5 files changed, 148 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/applications/misc/dmenu/default.nix
 delete mode 100644 pkgs/applications/misc/dmenu/wayland.nix
 create mode 100644 pkgs/by-name/dm/dmenu-wayland/package.nix
 create mode 100644 pkgs/by-name/dm/dmenu/package.nix

diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
deleted file mode 100644
index 8479bf15d382..000000000000
--- a/pkgs/applications/misc/dmenu/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fontconfig,
-  libX11,
-  libXinerama,
-  libXft,
-  pkg-config,
-  zlib,
-  writeText,
-  conf ? null,
-  patches ? null,
-  # update script dependencies
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dmenu";
-  version = "5.3";
-
-  src = fetchurl {
-    url = "https://dl.suckless.org/tools/dmenu-${version}.tar.gz";
-    sha256 = "sha256-Go9T5v0tdJg57IcMXiez4U2lw+6sv8uUXRWeHVQzeV8=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    fontconfig
-    libX11
-    libXinerama
-    zlib
-    libXft
-  ];
-
-  inherit patches;
-
-  postPatch =
-    let
-      configFile =
-        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
-    in
-    ''
-      sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
-      sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
-      ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
-    '';
-
-  preConfigure = ''
-    makeFlagsArray+=(
-      PREFIX="$out"
-      CC="$CC"
-      # default config.mk hardcodes dependent libraries and include paths
-      INCS="`$PKG_CONFIG --cflags fontconfig x11 xft xinerama`"
-      LIBS="`$PKG_CONFIG --libs   fontconfig x11 xft xinerama`"
-    )
-  '';
-
-  passthru.updateScript = gitUpdater { url = "git://git.suckless.org/dmenu"; };
-
-  meta = with lib; {
-    description = "Generic, highly customizable, and efficient menu for the X Window System";
-    homepage = "https://tools.suckless.org/dmenu";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      pSub
-      globin
-      qusic
-      _0david0mp
-    ];
-    platforms = platforms.all;
-    mainProgram = "dmenu";
-  };
-}
diff --git a/pkgs/applications/misc/dmenu/wayland.nix b/pkgs/applications/misc/dmenu/wayland.nix
deleted file mode 100644
index eb9a12416714..000000000000
--- a/pkgs/applications/misc/dmenu/wayland.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  cairo,
-  pango,
-  pkg-config,
-  wayland-protocols,
-  glib,
-  wayland,
-  libxkbcommon,
-  makeWrapper,
-  wayland-scanner,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation {
-  pname = "dmenu-wayland";
-  version = "unstable-2023-05-18";
-
-  src = fetchFromGitHub {
-    owner = "nyyManni";
-    repo = "dmenu-wayland";
-    rev = "a380201dff5bfac2dace553d7eaedb6cea6855f9";
-    hash = "sha256-dqFvU2mRYEw7n8Fmbudwi5XMLQ7mQXFkug9D9j4FIrU=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    makeWrapper
-    wayland-scanner
-  ];
-  buildInputs = [
-    cairo
-    pango
-    wayland-protocols
-    glib
-    wayland
-    libxkbcommon
-  ];
-
-  patches = [
-    # can be removed when https://github.com/nyyManni/dmenu-wayland/pull/23 is included
-    (fetchpatch {
-      name = "support-cross-compilation.patch";
-      url = "https://github.com/nyyManni/dmenu-wayland/commit/3434410de5dcb007539495395f7dc5421923dd3a.patch";
-      sha256 = "sha256-im16kU8RWrCY0btYOYjDp8XtfGEivemIPlhwPX0C77o=";
-    })
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/dmenu-wl_run \
-      --prefix PATH : $out/bin
-  '';
-
-  meta = with lib; {
-    license = licenses.mit;
-    platforms = platforms.linux;
-    description = "Efficient dynamic menu for wayland (wlroots)";
-    homepage = "https://github.com/nyyManni/dmenu-wayland";
-    maintainers = with maintainers; [ rewine ];
-    mainProgram = "dmenu-wl";
-  };
-}
diff --git a/pkgs/by-name/dm/dmenu-wayland/package.nix b/pkgs/by-name/dm/dmenu-wayland/package.nix
new file mode 100644
index 000000000000..eb9a12416714
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-wayland/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  cairo,
+  pango,
+  pkg-config,
+  wayland-protocols,
+  glib,
+  wayland,
+  libxkbcommon,
+  makeWrapper,
+  wayland-scanner,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation {
+  pname = "dmenu-wayland";
+  version = "unstable-2023-05-18";
+
+  src = fetchFromGitHub {
+    owner = "nyyManni";
+    repo = "dmenu-wayland";
+    rev = "a380201dff5bfac2dace553d7eaedb6cea6855f9";
+    hash = "sha256-dqFvU2mRYEw7n8Fmbudwi5XMLQ7mQXFkug9D9j4FIrU=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    makeWrapper
+    wayland-scanner
+  ];
+  buildInputs = [
+    cairo
+    pango
+    wayland-protocols
+    glib
+    wayland
+    libxkbcommon
+  ];
+
+  patches = [
+    # can be removed when https://github.com/nyyManni/dmenu-wayland/pull/23 is included
+    (fetchpatch {
+      name = "support-cross-compilation.patch";
+      url = "https://github.com/nyyManni/dmenu-wayland/commit/3434410de5dcb007539495395f7dc5421923dd3a.patch";
+      sha256 = "sha256-im16kU8RWrCY0btYOYjDp8XtfGEivemIPlhwPX0C77o=";
+    })
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dmenu-wl_run \
+      --prefix PATH : $out/bin
+  '';
+
+  meta = with lib; {
+    license = licenses.mit;
+    platforms = platforms.linux;
+    description = "Efficient dynamic menu for wayland (wlroots)";
+    homepage = "https://github.com/nyyManni/dmenu-wayland";
+    maintainers = with maintainers; [ rewine ];
+    mainProgram = "dmenu-wl";
+  };
+}
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
new file mode 100644
index 000000000000..8479bf15d382
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fontconfig,
+  libX11,
+  libXinerama,
+  libXft,
+  pkg-config,
+  zlib,
+  writeText,
+  conf ? null,
+  patches ? null,
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dmenu";
+  version = "5.3";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/tools/dmenu-${version}.tar.gz";
+    sha256 = "sha256-Go9T5v0tdJg57IcMXiez4U2lw+6sv8uUXRWeHVQzeV8=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    fontconfig
+    libX11
+    libXinerama
+    zlib
+    libXft
+  ];
+
+  inherit patches;
+
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
+    in
+    ''
+      sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
+      sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
+      ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
+    '';
+
+  preConfigure = ''
+    makeFlagsArray+=(
+      PREFIX="$out"
+      CC="$CC"
+      # default config.mk hardcodes dependent libraries and include paths
+      INCS="`$PKG_CONFIG --cflags fontconfig x11 xft xinerama`"
+      LIBS="`$PKG_CONFIG --libs   fontconfig x11 xft xinerama`"
+    )
+  '';
+
+  passthru.updateScript = gitUpdater { url = "git://git.suckless.org/dmenu"; };
+
+  meta = with lib; {
+    description = "Generic, highly customizable, and efficient menu for the X Window System";
+    homepage = "https://tools.suckless.org/dmenu";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      pSub
+      globin
+      qusic
+      _0david0mp
+    ];
+    platforms = platforms.all;
+    mainProgram = "dmenu";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a3cdcf8e63..233f7dc24f4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12008,9 +12008,6 @@ with pkgs;
 
   djview4 = djview;
 
-  dmenu = callPackage ../applications/misc/dmenu { };
-  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
-
   dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
 
   dmensamenu = callPackage ../applications/misc/dmensamenu {
