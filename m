From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fsuae-launcher: migrate to by-name
Date: Sun, 10 Mar 2024 03:34:26 +0000
Message-ID: <294638.patch.f67c4bbccf1b@nixpkgs.nixlore.dev>
In-Reply-To: <294638@nixpkgs.nixlore.dev>
References: <294638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294638/commits/f67c4bbccf1b4bac1d1b26e2812442cbc40f2f59
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/fs-uae/launcher.nix             | 57 -------------------
 pkgs/by-name/fs/fsuae-launcher/package.nix    | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/emulators/fs-uae/launcher.nix
 create mode 100644 pkgs/by-name/fs/fsuae-launcher/package.nix

diff --git a/pkgs/applications/emulators/fs-uae/launcher.nix b/pkgs/applications/emulators/fs-uae/launcher.nix
deleted file mode 100644
index 550b0da7af68..000000000000
--- a/pkgs/applications/emulators/fs-uae/launcher.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, fetchurl
-, fsuae
-, gettext
-, python3Packages
-, stdenv
-, libsForQt5
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fs-uae-launcher";
-  version = "3.1.68";
-
-  src = fetchurl {
-    url = "https://fs-uae.net/files/FS-UAE-Launcher/Stable/${finalAttrs.version}/fs-uae-launcher-${finalAttrs.version}.tar.xz";
-    hash = "sha256-42EERC2yeODx0HPbwr4vmpN80z6WSWi3WzJMOT+OwDA=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    python3Packages.python
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = with python3Packages; [
-    pyqt5
-    requests
-    setuptools
-  ];
-
-  strictDeps = true;
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    wrapQtApp "$out/bin/fs-uae-launcher" \
-      --set PYTHONPATH "$PYTHONPATH"
-
-    # fs-uae-launcher search side by side for executables and shared files
-    # see $src/fsgs/plugins/pluginexecutablefinder.py#find_executable
-    ln -s ${fsuae}/bin/fs-uae $out/bin
-    ln -s ${fsuae}/bin/fs-uae-device-helper $out/bin
-    ln -s ${fsuae}/share/fs-uae $out/share/fs-uae
-  '';
-
-  meta = {
-    homepage = "https://fs-uae.net";
-    description = "Graphical front-end for the FS-UAE emulator";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "fs-uae-launcher";
-    maintainers = with lib.maintainers; [ sander AndersonTorres ];
-    platforms = with lib.systems.inspect;
-      patternLogicalAnd patterns.isx86 patterns.isLinux;
-  };
-})
diff --git a/pkgs/by-name/fs/fsuae-launcher/package.nix b/pkgs/by-name/fs/fsuae-launcher/package.nix
new file mode 100644
index 000000000000..550b0da7af68
--- /dev/null
+++ b/pkgs/by-name/fs/fsuae-launcher/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, fetchurl
+, fsuae
+, gettext
+, python3Packages
+, stdenv
+, libsForQt5
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fs-uae-launcher";
+  version = "3.1.68";
+
+  src = fetchurl {
+    url = "https://fs-uae.net/files/FS-UAE-Launcher/Stable/${finalAttrs.version}/fs-uae-launcher-${finalAttrs.version}.tar.xz";
+    hash = "sha256-42EERC2yeODx0HPbwr4vmpN80z6WSWi3WzJMOT+OwDA=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    python3Packages.python
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = with python3Packages; [
+    pyqt5
+    requests
+    setuptools
+  ];
+
+  strictDeps = true;
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    wrapQtApp "$out/bin/fs-uae-launcher" \
+      --set PYTHONPATH "$PYTHONPATH"
+
+    # fs-uae-launcher search side by side for executables and shared files
+    # see $src/fsgs/plugins/pluginexecutablefinder.py#find_executable
+    ln -s ${fsuae}/bin/fs-uae $out/bin
+    ln -s ${fsuae}/bin/fs-uae-device-helper $out/bin
+    ln -s ${fsuae}/share/fs-uae $out/share/fs-uae
+  '';
+
+  meta = {
+    homepage = "https://fs-uae.net";
+    description = "Graphical front-end for the FS-UAE emulator";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "fs-uae-launcher";
+    maintainers = with lib.maintainers; [ sander AndersonTorres ];
+    platforms = with lib.systems.inspect;
+      patternLogicalAnd patterns.isx86 patterns.isLinux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b90903e2482..839ac2155dca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2687,8 +2687,6 @@ with pkgs;
 
   fsrx = callPackage ../tools/misc/fsrx { };
 
-  fsuae-launcher = callPackage ../applications/emulators/fs-uae/launcher.nix { };
-
   fuc = callPackage ../tools/misc/fuc { };
 
   fuse-emulator = callPackage ../applications/emulators/fuse-emulator { };
