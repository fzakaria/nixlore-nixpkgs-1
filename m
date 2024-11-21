From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] dmenu: move to by-name
Date: Thu, 21 Nov 2024 07:28:26 +0000
Message-ID: <357786.patch.7c92c91f87ee@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/7c92c91f87eedcfbaa3670265532f367ac8cc960
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmenu/default.nix | 52 ------------------------
 pkgs/applications/misc/dmenu/wayland.nix | 45 --------------------
 pkgs/by-name/dm/dmenu/package.nix        | 52 ++++++++++++++++++++++++
 pkgs/by-name/dm/dmenu/wayland.nix        | 45 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 -
 5 files changed, 97 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/misc/dmenu/default.nix
 delete mode 100644 pkgs/applications/misc/dmenu/wayland.nix
 create mode 100644 pkgs/by-name/dm/dmenu/package.nix
 create mode 100644 pkgs/by-name/dm/dmenu/wayland.nix

diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
deleted file mode 100644
index 75ae73179cf3..000000000000
--- a/pkgs/applications/misc/dmenu/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, stdenv, fetchurl, fontconfig, libX11, libXinerama, libXft, pkg-config, zlib, writeText
-, conf ? null, patches ? null
-  # update script dependencies
-, gitUpdater }:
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
-  buildInputs = [ fontconfig libX11 libXinerama zlib libXft ];
-
-  inherit patches;
-
-  postPatch = let
-    configFile = if lib.isDerivation conf || builtins.isPath conf then
-      conf
-    else
-      writeText "config.def.h" conf;
-  in ''
-    sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
-    sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
-    ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
-  '';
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
-    description =
-      "Generic, highly customizable, and efficient menu for the X Window System";
-    homepage = "https://tools.suckless.org/dmenu";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pSub globin qusic _0david0mp ];
-    platforms = platforms.all;
-    mainProgram = "dmenu";
-  };
-}
diff --git a/pkgs/applications/misc/dmenu/wayland.nix b/pkgs/applications/misc/dmenu/wayland.nix
deleted file mode 100644
index 2e4e62acae63..000000000000
--- a/pkgs/applications/misc/dmenu/wayland.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, cairo, pango, pkg-config, wayland-protocols
-, glib, wayland, libxkbcommon, makeWrapper, wayland-scanner
-, fetchpatch
-}:
-
-stdenv.mkDerivation rec {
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
-  outputs = [ "out" "man" ];
-
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ meson ninja pkg-config makeWrapper wayland-scanner ];
-  buildInputs = [ cairo pango wayland-protocols glib wayland libxkbcommon ];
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
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
new file mode 100644
index 000000000000..75ae73179cf3
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -0,0 +1,52 @@
+{ lib, stdenv, fetchurl, fontconfig, libX11, libXinerama, libXft, pkg-config, zlib, writeText
+, conf ? null, patches ? null
+  # update script dependencies
+, gitUpdater }:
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
+  buildInputs = [ fontconfig libX11 libXinerama zlib libXft ];
+
+  inherit patches;
+
+  postPatch = let
+    configFile = if lib.isDerivation conf || builtins.isPath conf then
+      conf
+    else
+      writeText "config.def.h" conf;
+  in ''
+    sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
+    sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
+    ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
+  '';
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
+    description =
+      "Generic, highly customizable, and efficient menu for the X Window System";
+    homepage = "https://tools.suckless.org/dmenu";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pSub globin qusic _0david0mp ];
+    platforms = platforms.all;
+    mainProgram = "dmenu";
+  };
+}
diff --git a/pkgs/by-name/dm/dmenu/wayland.nix b/pkgs/by-name/dm/dmenu/wayland.nix
new file mode 100644
index 000000000000..2e4e62acae63
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu/wayland.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, cairo, pango, pkg-config, wayland-protocols
+, glib, wayland, libxkbcommon, makeWrapper, wayland-scanner
+, fetchpatch
+}:
+
+stdenv.mkDerivation rec {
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
+  outputs = [ "out" "man" ];
+
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config makeWrapper wayland-scanner ];
+  buildInputs = [ cairo pango wayland-protocols glib wayland libxkbcommon ];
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2880c96a39f9..8e156edec1f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13719,7 +13719,6 @@ with pkgs;
   djview = libsForQt5.callPackage ../applications/graphics/djview { };
   djview4 = djview;
 
-  dmenu = callPackage ../applications/misc/dmenu { };
   dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
 
   dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
