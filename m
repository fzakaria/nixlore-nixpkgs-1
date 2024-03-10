From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fsuae: migrate to by-name
Date: Sun, 10 Mar 2024 03:34:25 +0000
Message-ID: <294638.patch.c2ad2cde3a2a@nixpkgs.nixlore.dev>
In-Reply-To: <294638@nixpkgs.nixlore.dev>
References: <294638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294638/commits/c2ad2cde3a2ae9831374801970fc07497c334529
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/fs-uae/default.nix | 68 -------------------
 pkgs/by-name/fs/fsuae/package.nix             | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/emulators/fs-uae/default.nix
 create mode 100644 pkgs/by-name/fs/fsuae/package.nix

diff --git a/pkgs/applications/emulators/fs-uae/default.nix b/pkgs/applications/emulators/fs-uae/default.nix
deleted file mode 100644
index 2dd75b57425e..000000000000
--- a/pkgs/applications/emulators/fs-uae/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, SDL2
-, autoreconfHook
-, fetchFromGitHub
-, freetype
-, gettext
-, glib
-, gtk2
-, libGL
-, libGLU
-, libmpeg2
-, lua
-, openal
-, pkg-config
-, stdenv
-, zip
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs:{
-  pname = "fs-uae";
-  version = "3.1.66";
-
-  src = fetchFromGitHub {
-    owner = "FrodeSolheim";
-    repo = "fs-uae";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-zPVRPazelmNaxcoCStB0j9b9qwQDTgv3O7Bg3VlW9ys=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    zip
-  ];
-
-  buildInputs = [
-    SDL2
-    freetype
-    gettext
-    glib
-    gtk2
-    libGL
-    libGLU
-    libmpeg2
-    lua
-    openal
-    zlib
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://fs-uae.net";
-    description = "An accurate, customizable Amiga Emulator";
-    longDescription = ''
-      FS-UAE integrates the most accurate Amiga emulation code available from
-      WinUAE. FS-UAE emulates A500, A500+, A600, A1200, A1000, A3000 and A4000
-      models, but you can tweak the hardware configuration and create customized
-      Amigas.
-    '';
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "fs-uae";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = with lib.systems.inspect;
-      patternLogicalAnd patterns.isx86 patterns.isLinux;
-  };
-})
diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
new file mode 100644
index 000000000000..2dd75b57425e
--- /dev/null
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, SDL2
+, autoreconfHook
+, fetchFromGitHub
+, freetype
+, gettext
+, glib
+, gtk2
+, libGL
+, libGLU
+, libmpeg2
+, lua
+, openal
+, pkg-config
+, stdenv
+, zip
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs:{
+  pname = "fs-uae";
+  version = "3.1.66";
+
+  src = fetchFromGitHub {
+    owner = "FrodeSolheim";
+    repo = "fs-uae";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zPVRPazelmNaxcoCStB0j9b9qwQDTgv3O7Bg3VlW9ys=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    zip
+  ];
+
+  buildInputs = [
+    SDL2
+    freetype
+    gettext
+    glib
+    gtk2
+    libGL
+    libGLU
+    libmpeg2
+    lua
+    openal
+    zlib
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://fs-uae.net";
+    description = "An accurate, customizable Amiga Emulator";
+    longDescription = ''
+      FS-UAE integrates the most accurate Amiga emulation code available from
+      WinUAE. FS-UAE emulates A500, A500+, A600, A1200, A1000, A3000 and A4000
+      models, but you can tweak the hardware configuration and create customized
+      Amigas.
+    '';
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "fs-uae";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = with lib.systems.inspect;
+      patternLogicalAnd patterns.isx86 patterns.isLinux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19b39131ce1b..7b90903e2482 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2687,8 +2687,6 @@ with pkgs;
 
   fsrx = callPackage ../tools/misc/fsrx { };
 
-  fsuae = callPackage ../applications/emulators/fs-uae { };
-
   fsuae-launcher = callPackage ../applications/emulators/fs-uae/launcher.nix { };
 
   fuc = callPackage ../tools/misc/fuc { };
