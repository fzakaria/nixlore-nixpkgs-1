From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kitsas: move to by-name
Date: Tue, 08 Oct 2024 16:19:55 +0000
Message-ID: <347308.patch.74b36317c02d@nixpkgs.nixlore.dev>
In-Reply-To: <347308@nixpkgs.nixlore.dev>
References: <347308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347308/commits/74b36317c02d4a2fded94cc23017de19fb4bb2ad
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kitsas/default.nix | 64 ---------------------
 pkgs/by-name/ki/kitsas/package.nix          | 64 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/office/kitsas/default.nix
 create mode 100644 pkgs/by-name/ki/kitsas/package.nix

diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
deleted file mode 100644
index 8c2def9fda0e..000000000000
--- a/pkgs/applications/office/kitsas/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qt6,
-  poppler,
-  libzip,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kitsas";
-  version = "5.7";
-
-  src = fetchFromGitHub {
-    owner = "artoh";
-    repo = "kitupiikki";
-    rev = "v${version}";
-    hash = "sha256-1TZFw1Q9+FsGHwitErDhwyA941rtb+h9OgJLFLyhV7k=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qt6.qmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libzip
-    poppler
-    qt6.qt5compat
-    qt6.qtsvg
-    qt6.qtwebengine
-  ];
-
-  # We use a separate build-dir as otherwise ld seems to get confused between
-  # directory and executable name on buildPhase.
-  preConfigure = ''
-    mkdir build && cd build
-  '';
-
-  qmakeFlags = [ "../kitsas/kitsas.pro" ];
-
-  installPhase =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv kitsas.app $out/Applications
-    ''
-    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      install -Dm755 kitsas -t $out/bin
-      install -Dm644 ../kitsas.svg -t $out/share/icons/hicolor/scalable/apps
-      install -Dm644 ../kitsas.png -t $out/share/icons/hicolor/256x256/apps
-      install -Dm644 ../kitsas.desktop -t $out/share/applications
-    '';
-
-  meta = with lib; {
-    homepage = "https://github.com/artoh/kitupiikki";
-    description = "Accounting tool suitable for Finnish associations and small business";
-    mainProgram = "kitsas";
-    maintainers = with maintainers; [ gspia ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
new file mode 100644
index 000000000000..8c2def9fda0e
--- /dev/null
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  poppler,
+  libzip,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kitsas";
+  version = "5.7";
+
+  src = fetchFromGitHub {
+    owner = "artoh";
+    repo = "kitupiikki";
+    rev = "v${version}";
+    hash = "sha256-1TZFw1Q9+FsGHwitErDhwyA941rtb+h9OgJLFLyhV7k=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libzip
+    poppler
+    qt6.qt5compat
+    qt6.qtsvg
+    qt6.qtwebengine
+  ];
+
+  # We use a separate build-dir as otherwise ld seems to get confused between
+  # directory and executable name on buildPhase.
+  preConfigure = ''
+    mkdir build && cd build
+  '';
+
+  qmakeFlags = [ "../kitsas/kitsas.pro" ];
+
+  installPhase =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv kitsas.app $out/Applications
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      install -Dm755 kitsas -t $out/bin
+      install -Dm644 ../kitsas.svg -t $out/share/icons/hicolor/scalable/apps
+      install -Dm644 ../kitsas.png -t $out/share/icons/hicolor/256x256/apps
+      install -Dm644 ../kitsas.desktop -t $out/share/applications
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/artoh/kitupiikki";
+    description = "Accounting tool suitable for Finnish associations and small business";
+    mainProgram = "kitsas";
+    maintainers = with maintainers; [ gspia ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bcd0ba6a1d34..52aca76805b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30233,8 +30233,6 @@ with pkgs;
 
   kile = callPackage ../applications/editors/kile { };
 
-  kitsas = callPackage ../applications/office/kitsas { };
-
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
 
   kiwix-tools = callPackage ../applications/misc/kiwix/tools.nix { };
