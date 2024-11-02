From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] bsnes-hd: refactor
Date: Sat, 02 Nov 2024 12:08:50 +0000
Message-ID: <353102.patch.3a9d7f9567c7@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/3a9d7f9567c7390e2be0cbc424ede57a69e5d08c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- get rid of nested with
- extra maintainer AndersonTorres
---
 .../bsnes-hd/macos-copy-app-to-prefix.patch   | 18 ----
 .../macos-replace-sips-with-png2icns.patch    | 13 ---
 pkgs/by-name/bs/bsnes-hd/package.nix          | 91 +++++++++++++------
 ...000-macos-replace-sips-with-png2icns.patch | 13 +++
 .../0001-macos-copy-app-to-prefix.patch       | 18 ++++
 5 files changed, 94 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
 delete mode 100644 pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
 create mode 100644 pkgs/by-name/bs/bsnes-hd/patches/0000-macos-replace-sips-with-png2icns.patch
 create mode 100644 pkgs/by-name/bs/bsnes-hd/patches/0001-macos-copy-app-to-prefix.patch

diff --git a/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch b/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
deleted file mode 100644
index d38efbc99bce..000000000000
--- a/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 7a3ab9f..ec8a1a4 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
- else ifeq ($(shell id -un),root)
- 	$(error "make install should not be run as root")
- else ifeq ($(platform),macos)
--	mkdir -p ~/Library/Application\ Support/$(name)/
--	mkdir -p ~/Library/Application\ Support/$(name)/Database/
--	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
--	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
--	cp -R out/$(name).app /Applications/$(name).app
-+	mkdir -p $(prefix)/Applications
-+	cp -R out/$(name).app $(prefix)/Applications
- else ifneq ($(filter $(platform),linux bsd),)
- 	mkdir -p $(prefix)/bin/
- 	mkdir -p $(prefix)/share/applications/
diff --git a/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch b/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
deleted file mode 100644
index 85adb33e3ab4..000000000000
--- a/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 4c67bde..7a3ab9f 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
- 	cp Database/* out/$(name).app/Contents/MacOS/Database/
- 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
- 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
--	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
-+	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
- endif
- 
- verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
index eeaa642f1c21..bcfb52ecd472 100644
--- a/pkgs/by-name/bs/bsnes-hd/package.nix
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -1,12 +1,23 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
-, pkg-config
-, wrapGAppsHook3
-, libX11, libXv
-, udev
-, SDL2
-, gtk3, gtksourceview3
-, alsa-lib, libao, openal, libpulseaudio
-, libicns, makeWrapper, apple-sdk_11
+{
+  lib,
+  SDL2,
+  alsa-lib,
+  apple-sdk_11,
+  fetchFromGitHub,
+  fetchpatch,
+  gtk3,
+  gtksourceview3,
+  libX11,
+  libXv,
+  libao,
+  libicns,
+  libpulseaudio,
+  makeWrapper,
+  openal,
+  pkg-config,
+  stdenv,
+  udev,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation {
@@ -17,7 +28,7 @@ stdenv.mkDerivation {
     owner = "DerKoun";
     repo = "bsnes-hd";
     rev = "beta_10_6";
-    sha256 = "0f3cd89fd0lqskzj98cc1pzmdbscq0psdjckp86w94rbchx7iw4h";
+    hash = "sha256-kPB4OmQrk8QNupPJpi/ATK9W/w2MoST/1JiC5hJqbDg=";
   };
 
   patches = [
@@ -25,14 +36,14 @@ stdenv.mkDerivation {
     # while assembling the .app directory hierarchy in the macos build. The
     # `sips` executable isn't in our environment during the build, but
     # `png2icns` is available by way of the dependency on libicns.
-    ./macos-replace-sips-with-png2icns.patch
+    ./patches/0000-macos-replace-sips-with-png2icns.patch
 
     # During `make install` on macos the Makefile wants to move the .app into
-    # the current user's home directory. This patches the Makefile such that
-    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
-    # be set to $out, so this will result in the .app ending up in the
-    # Applications directory in the current nix profile.
-    ./macos-copy-app-to-prefix.patch
+    # the current user's home directory. This patches the Makefile such that the
+    # .app ends up in $(prefix)/Applications. The $(prefix) variable will be set
+    # to $out, so this will result in the .app ending up in the Applications
+    # directory in the current nix profile.
+    ./patches/0001-macos-copy-app-to-prefix.patch
 
     # Fix build against gcc-13:
     #   https://github.com/DerKoun/bsnes-hd/pull/124
@@ -43,20 +54,41 @@ stdenv.mkDerivation {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config ]
+  nativeBuildInputs =
+    [ pkg-config ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libicns makeWrapper ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libicns
+      makeWrapper
+    ];
 
-  buildInputs = [ SDL2 libao ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 libXv udev gtk3 gtksourceview3 alsa-lib openal libpulseaudio ]
+  buildInputs =
+    [
+      SDL2
+      libao
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libXv
+      udev
+      gtk3
+      gtksourceview3
+      alsa-lib
+      openal
+      libpulseaudio
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
-  enableParallelBuilding = true;
-
-  makeFlags = [ "-C" "bsnes" "prefix=$(out)" ]
+  makeFlags =
+    [
+      "-C bsnes"
+      "prefix=$(out)"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ "hiro=gtk3" ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ "hiro=cocoa" ];
 
+  enableParallelBuilding = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin
     makeWrapper $out/{Applications/bsnes.app/Contents/MacOS,bin}/bsnes
@@ -69,12 +101,15 @@ stdenv.mkDerivation {
     )
   '';
 
-  meta = with lib; {
-    description = "Fork of bsnes that adds HD video features";
+  meta = {
     homepage = "https://github.com/DerKoun/bsnes-hd";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ stevebob ];
-    platforms = platforms.unix;
+    description = "Fork of bsnes that adds HD video features";
+    license = lib.licenses.gpl3Only;
     mainProgram = "bsnes";
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      stevebob
+    ];
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/bs/bsnes-hd/patches/0000-macos-replace-sips-with-png2icns.patch b/pkgs/by-name/bs/bsnes-hd/patches/0000-macos-replace-sips-with-png2icns.patch
new file mode 100644
index 000000000000..85adb33e3ab4
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/patches/0000-macos-replace-sips-with-png2icns.patch
@@ -0,0 +1,13 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 4c67bde..7a3ab9f 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
+ 	cp Database/* out/$(name).app/Contents/MacOS/Database/
+ 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
+ 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
+-	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
++	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/by-name/bs/bsnes-hd/patches/0001-macos-copy-app-to-prefix.patch b/pkgs/by-name/bs/bsnes-hd/patches/0001-macos-copy-app-to-prefix.patch
new file mode 100644
index 000000000000..d38efbc99bce
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/patches/0001-macos-copy-app-to-prefix.patch
@@ -0,0 +1,18 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 7a3ab9f..ec8a1a4 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
+ else ifeq ($(shell id -un),root)
+ 	$(error "make install should not be run as root")
+ else ifeq ($(platform),macos)
+-	mkdir -p ~/Library/Application\ Support/$(name)/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Database/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
+-	cp -R out/$(name).app /Applications/$(name).app
++	mkdir -p $(prefix)/Applications
++	cp -R out/$(name).app $(prefix)/Applications
+ else ifneq ($(filter $(platform),linux bsd),)
+ 	mkdir -p $(prefix)/bin/
+ 	mkdir -p $(prefix)/share/applications/
