From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] _86Box: darwin support
Date: Sat, 17 Aug 2024 14:34:08 +0000
Message-ID: <335384.patch.04d72f3b80be@nixpkgs.nixlore.dev>
In-Reply-To: <335384@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384/commits/04d72f3b80beda40daf35fd4a2ba85fad2bcb77d
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/86box/darwin.patch | 15 +++++++++++++++
 pkgs/applications/emulators/86box/default.nix  | 12 ++++++++++--
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/emulators/86box/darwin.patch

diff --git a/pkgs/applications/emulators/86box/darwin.patch b/pkgs/applications/emulators/86box/darwin.patch
new file mode 100644
index 000000000000..b63649c19d12
--- /dev/null
+++ b/pkgs/applications/emulators/86box/darwin.patch
@@ -0,0 +1,15 @@
+diff --git a/src/qt/qt_platform.cpp b/src/qt/qt_platform.cpp
+index 824f71023..1f38e4b5f 100644
+--- a/src/qt/qt_platform.cpp
++++ b/src/qt/qt_platform.cpp
+@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
+         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
+ #endif
+     }
++
++    #ifdef __APPLE__
++    rom_add_path("@out@/share/86Box/roms/");
++    #endif
+ }
+ 
+ void
diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
index 00f7290a49ca..78f2c1b86bf8 100644
--- a/pkgs/applications/emulators/86box/default.nix
+++ b/pkgs/applications/emulators/86box/default.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  darwin,
   lib,
   fetchFromGitHub,
   cmake,
@@ -42,6 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ioE0EVIXv/biXXvLqwhmtZ/RJM0nLqcE+i+CU+WXBY4=";
   };
 
+  patches = [ ./darwin.patch ];
+
+  postPatch = ''
+    substituteAllInPlace src/qt/qt_platform.cpp
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -64,7 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qttools
   ] ++ lib.optional stdenv.isLinux alsa-lib
     ++ lib.optional enableWayland wayland
-    ++ lib.optional enableVncRenderer libvncserver;
+    ++ lib.optional enableVncRenderer libvncserver
+    ++ lib.optional stdenv.isDarwin darwin.apple_sdk_11_0.libs.xpc;
 
   cmakeFlags =
     lib.optional stdenv.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
@@ -114,6 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://86box.net/";
     license = with licenses; [ gpl2Only ] ++ optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
     maintainers = [ maintainers.jchw ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 })
