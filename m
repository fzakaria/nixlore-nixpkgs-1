From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ripes: move to by-name
Date: Mon, 24 Feb 2025 17:48:26 +0000
Message-ID: <384821.patch.1ffc0aa0767d@nixpkgs.nixlore.dev>
In-Reply-To: <384821@nixpkgs.nixlore.dev>
References: <384821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384821/commits/1ffc0aa0767dd1aae9bd085f66092ff20935ba47
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/ripes/default.nix | 68 -------------------
 pkgs/by-name/ri/ripes/package.nix             | 65 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/emulators/ripes/default.nix
 create mode 100644 pkgs/by-name/ri/ripes/package.nix

diff --git a/pkgs/applications/emulators/ripes/default.nix b/pkgs/applications/emulators/ripes/default.nix
deleted file mode 100644
index 61cc99cbc46c..000000000000
--- a/pkgs/applications/emulators/ripes/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qtbase,
-  qtsvg,
-  qtcharts,
-  wrapQtAppsHook,
-  cmake,
-  python3,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ripes";
-  # Pulling unstable version as latest stable does not build against gcc-13.
-  version = "2.2.6-unstable-2024-04-04";
-
-  src = fetchFromGitHub {
-    owner = "mortbopet";
-    repo = "Ripes";
-    rev = "878087332afa3558dc8ca657f80a16ecdcf82818";
-    fetchSubmodules = true;
-    hash = "sha256-aNJTM/s4GNhWVXQxK1R/rIN/NmeKglibQZMh8ENjIzo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    python3
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtcharts
-  ];
-
-  installPhase =
-    ''
-      runHook preInstall
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      cp -r Ripes.app $out/Applications/
-      makeBinaryWrapper $out/Applications/Ripes.app/Contents/MacOS/Ripes $out/bin/Ripes
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -D Ripes $out/bin/Ripes
-    ''
-    + ''
-      cp -r ${src}/appdir/usr/share $out/share
-      runHook postInstall
-    '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "Graphical processor simulator and assembly editor for the RISC-V ISA";
-    homepage = "https://github.com/mortbopet/Ripes";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    mainProgram = "Ripes";
-    maintainers = with maintainers; [ rewine ];
-  };
-}
diff --git a/pkgs/by-name/ri/ripes/package.nix b/pkgs/by-name/ri/ripes/package.nix
new file mode 100644
index 000000000000..0ba305535d10
--- /dev/null
+++ b/pkgs/by-name/ri/ripes/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qt6,
+  cmake,
+  python3,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ripes";
+  # Pulling unstable version as latest stable does not build against gcc-13.
+  version = "2.2.6-unstable-2024-04-04";
+
+  src = fetchFromGitHub {
+    owner = "mortbopet";
+    repo = "Ripes";
+    rev = "878087332afa3558dc8ca657f80a16ecdcf82818";
+    fetchSubmodules = true;
+    hash = "sha256-aNJTM/s4GNhWVXQxK1R/rIN/NmeKglibQZMh8ENjIzo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtcharts
+  ];
+
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      cp -r Ripes.app $out/Applications/
+      makeBinaryWrapper $out/Applications/Ripes.app/Contents/MacOS/Ripes $out/bin/Ripes
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -D Ripes $out/bin/Ripes
+    ''
+    + ''
+      cp -r ${src}/appdir/usr/share $out/share
+      runHook postInstall
+    '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "Graphical processor simulator and assembly editor for the RISC-V ISA";
+    homepage = "https://github.com/mortbopet/Ripes";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    mainProgram = "Ripes";
+    maintainers = with maintainers; [ rewine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c02f67bcd8d..e89bcbe73680 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1404,8 +1404,6 @@ with pkgs;
 
   py65 = with python3.pkgs; toPythonApplication py65;
 
-  ripes = qt6Packages.callPackage ../applications/emulators/ripes { };
-
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
     withWayland = true;
   };
