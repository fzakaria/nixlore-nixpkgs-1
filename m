From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim-qt: move to pkgs/by-name
Date: Sat, 01 Jun 2024 12:24:42 +0000
Message-ID: <316408.patch.9d8901497c86@nixpkgs.nixlore.dev>
In-Reply-To: <316408@nixpkgs.nixlore.dev>
References: <316408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316408/commits/9d8901497c8617585572b47735ad02a0cf4b7310
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/neovim/neovim-qt.nix | 44 -------------------
 pkgs/applications/editors/neovim/qt.nix       | 37 ----------------
 .../ne/neovim-qt-unwrapped/package.nix        | 44 +++++++++++++++++++
 pkgs/by-name/ne/neovim-qt/package.nix         | 37 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 81 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/neovim-qt.nix
 delete mode 100644 pkgs/applications/editors/neovim/qt.nix
 create mode 100644 pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ne/neovim-qt/package.nix

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
deleted file mode 100644
index 75067585653b..000000000000
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages, qtbase, qtsvg }:
-
-mkDerivation rec {
-  pname = "neovim-qt-unwrapped";
-  version = "0.2.18";
-
-  src = fetchFromGitHub {
-    owner  = "equalsraf";
-    repo   = "neovim-qt";
-    rev    = "v${version}";
-    sha256 = "sha256-BitFHHwL2aqBUpY/8eHaZIFvnDCeABC6w33Vmbx0z2g=";
-  };
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_MSGPACK=1"
-    "-DENABLE_TESTS=0"  # tests fail because xcb platform plugin is not found
-  ];
-
-  buildInputs = [
-    neovim.unwrapped # only used to generate help tags at build time
-    qtbase
-    qtsvg
-  ] ++ (with python3Packages; [
-    jinja2 python msgpack
-  ]);
-
-  nativeBuildInputs = [ cmake doxygen ];
-
-  preCheck = ''
-    # The GUI tests require a running X server, disable them
-    sed -i ../test/CMakeLists.txt -e '/^add_xtest_gui/d'
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Neovim client library and GUI, in Qt5";
-    homepage = "https://github.com/equalsraf/neovim-qt";
-    license     = licenses.isc;
-    mainProgram = "nvim-qt";
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (neovim.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
deleted file mode 100644
index 728c364d4006..000000000000
--- a/pkgs/applications/editors/neovim/qt.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, makeWrapper, neovim, neovim-qt-unwrapped }:
-
-let
-  unwrapped = neovim-qt-unwrapped;
-in
-stdenv.mkDerivation {
-  pname = "neovim-qt";
-  version = unwrapped.version;
-  buildCommand = if stdenv.isDarwin then ''
-    mkdir -p $out/Applications
-    cp -r ${unwrapped}/bin/nvim-qt.app $out/Applications
-
-    chmod -R a+w $out/Applications/nvim-qt.app/Contents/MacOS
-    wrapProgram $out/Applications/nvim-qt.app/Contents/MacOS/nvim-qt \
-      --prefix PATH : ${neovim}/bin
-  '' else ''
-    makeWrapper ${unwrapped}/bin/nvim-qt $out/bin/nvim-qt \
-      --prefix PATH : ${neovim}/bin
-
-    # link .desktop file
-    mkdir -p $out/share/pixmaps
-    ln -s ${unwrapped}/share/applications $out/share/applications
-    ln -s ${unwrapped}/share/icons $out/share/icons
-  '';
-
-  preferLocalBuild = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  passthru = {
-    inherit unwrapped;
-  };
-
-  inherit (unwrapped) meta;
-}
diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
new file mode 100644
index 000000000000..611e0053be96
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
@@ -0,0 +1,44 @@
+{ lib, libsForQt5, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages }:
+
+libsForQt5.mkDerivation rec {
+  pname = "neovim-qt-unwrapped";
+  version = "0.2.18";
+
+  src = fetchFromGitHub {
+    owner  = "equalsraf";
+    repo   = "neovim-qt";
+    rev    = "v${version}";
+    sha256 = "sha256-BitFHHwL2aqBUpY/8eHaZIFvnDCeABC6w33Vmbx0z2g=";
+  };
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_MSGPACK=1"
+    "-DENABLE_TESTS=0"  # tests fail because xcb platform plugin is not found
+  ];
+
+  buildInputs = with libsForQt5; [
+    neovim.unwrapped # only used to generate help tags at build time
+    qtbase
+    qtsvg
+  ] ++ (with python3Packages; [
+    jinja2 python msgpack
+  ]);
+
+  nativeBuildInputs = [ cmake doxygen ];
+
+  preCheck = ''
+    # The GUI tests require a running X server, disable them
+    sed -i ../test/CMakeLists.txt -e '/^add_xtest_gui/d'
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Neovim client library and GUI, in Qt5";
+    homepage = "https://github.com/equalsraf/neovim-qt";
+    license     = licenses.isc;
+    mainProgram = "nvim-qt";
+    maintainers = with maintainers; [ peterhoeg ];
+    inherit (neovim.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
new file mode 100644
index 000000000000..aa7b2607fb70
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -0,0 +1,37 @@
+{ stdenv, libsForQt5, makeWrapper, neovim, neovim-qt-unwrapped }:
+
+let
+  unwrapped = neovim-qt-unwrapped;
+in
+libsForQt5.mkDerivation {
+  pname = "neovim-qt";
+  version = unwrapped.version;
+  buildCommand = if stdenv.isDarwin then ''
+    mkdir -p $out/Applications
+    cp -r ${unwrapped}/bin/nvim-qt.app $out/Applications
+
+    chmod -R a+w $out/Applications/nvim-qt.app/Contents/MacOS
+    wrapProgram $out/Applications/nvim-qt.app/Contents/MacOS/nvim-qt \
+      --prefix PATH : ${neovim}/bin
+  '' else ''
+    makeWrapper ${unwrapped}/bin/nvim-qt $out/bin/nvim-qt \
+      --prefix PATH : ${neovim}/bin
+
+    # link .desktop file
+    mkdir -p $out/share/pixmaps
+    ln -s ${unwrapped}/share/applications $out/share/applications
+    ln -s ${unwrapped}/share/icons $out/share/icons
+  '';
+
+  preferLocalBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  passthru = {
+    inherit unwrapped;
+  };
+
+  inherit (unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d22bedd72eeb..90280bb3464a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35150,9 +35150,6 @@ with pkgs;
 
   neovim-gtk = callPackage ../applications/editors/neovim/neovim-gtk.nix { };
 
-  neovim-qt-unwrapped = libsForQt5.callPackage ../applications/editors/neovim/neovim-qt.nix { };
-  neovim-qt = libsForQt5.callPackage ../applications/editors/neovim/qt.nix { };
-
   gnvim-unwrapped = callPackage ../applications/editors/neovim/gnvim { };
 
   gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
