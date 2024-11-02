From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ares: refactor
Date: Sat, 02 Nov 2024 12:08:47 +0000
Message-ID: <353102.patch.7448a92e3079@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/7448a92e3079515ea53e772147a7f29eaf6c19d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate patches to a directory
- nixfmt-rfc-style
- hammer
---
 .../ar/ares/001-dont-rebuild-on-install.patch |  22 ---
 pkgs/by-name/ar/ares/002-fix-ruby.diff        |  27 ----
 .../by-name/ar/ares/003-darwin-specific.patch |  48 ------
 pkgs/by-name/ar/ares/package.nix              | 141 ++++++++++--------
 .../patches/001-dont-rebuild-on-install.patch |  22 +++
 .../by-name/ar/ares/patches/002-fix-ruby.diff |  27 ++++
 .../ar/ares/patches/003-darwin-specific.patch |  48 ++++++
 7 files changed, 174 insertions(+), 161 deletions(-)
 delete mode 100644 pkgs/by-name/ar/ares/001-dont-rebuild-on-install.patch
 delete mode 100644 pkgs/by-name/ar/ares/002-fix-ruby.diff
 delete mode 100644 pkgs/by-name/ar/ares/003-darwin-specific.patch
 create mode 100644 pkgs/by-name/ar/ares/patches/001-dont-rebuild-on-install.patch
 create mode 100644 pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
 create mode 100644 pkgs/by-name/ar/ares/patches/003-darwin-specific.patch

diff --git a/pkgs/by-name/ar/ares/001-dont-rebuild-on-install.patch b/pkgs/by-name/ar/ares/001-dont-rebuild-on-install.patch
deleted file mode 100644
index 7b6bbfc21bdc..000000000000
--- a/pkgs/by-name/ar/ares/001-dont-rebuild-on-install.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 65cc7647110edd768e7baa7991143014316e655a Mon Sep 17 00:00:00 2001
-From: Madoura <93990818+Madouura@users.noreply.github.com>
-Date: Mon, 9 May 2022 10:17:06 -0500
-Subject: [PATCH] Update GNUmakefile
-
----
- desktop-ui/GNUmakefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/desktop-ui/GNUmakefile b/desktop-ui/GNUmakefile
-index 8e27b11d3..0bee561fb 100644
---- a/desktop-ui/GNUmakefile
-+++ b/desktop-ui/GNUmakefile
-@@ -106,7 +106,7 @@ endif
- 	$(call rdelete,$(object.path))
- 	$(call rdelete,$(output.path))
- 
--install: all
-+install:
- ifeq ($(platform),windows)
- 	$(call mkdir,$(prefix)/$(name)/)
- else ifeq ($(shell id -un),root)
diff --git a/pkgs/by-name/ar/ares/002-fix-ruby.diff b/pkgs/by-name/ar/ares/002-fix-ruby.diff
deleted file mode 100644
index ff9bda0d04b6..000000000000
--- a/pkgs/by-name/ar/ares/002-fix-ruby.diff
+++ /dev/null
@@ -1,27 +0,0 @@
-diff -Naur source-old/ruby/GNUmakefile source-new/ruby/GNUmakefile
---- source-old/ruby/GNUmakefile    2024-01-23 16:12:41.009951705 +0000
-+++ source-new/ruby/GNUmakefile    2024-01-23 16:13:54.619174062 +0000
-@@ -29,20 +29,9 @@
-       ruby += input.sdl
-     endif
-   else ifeq ($(platform),linux)
--    pkg_check = $(if $(shell $(pkg_config) $1 && echo 1),$2)
--    ruby += video.glx video.glx2 video.xshm
--    ruby += $(call pkg_check,xv,video.xvideo)
--    ruby += audio.oss audio.alsa
--    ruby += $(call pkg_check,openal,audio.openal)
--    ruby += $(call pkg_check,libpulse,audio.pulseaudio)
--    ruby += $(call pkg_check,libpulse-simple,audio.pulseaudiosimple)
--    ruby += $(call pkg_check,ao,audio.ao)
--    ruby += input.xlib
--    ruby += $(call pkg_check,libudev,input.udev)
--    ifeq ($(sdl2),true)
--      ruby += $(call pkg_check,sdl2,input.sdl)
--      ruby += $(call pkg_check,sdl2,audio.sdl)
--    endif
-+    ruby += video.glx video.glx2 video.xshm video.xvideo
-+    ruby += audio.oss audio.alsa audio.openal audio.pulseaudio audio.pulseaudiosimple audio.ao
-+    ruby += input.xlib input.udev input.sdl
-   else ifeq ($(platform),bsd)
-     pkg_check = $(if $(shell $(pkg_config) $1 && echo 1),$2)
-     ruby += video.glx video.glx2 video.xshm
diff --git a/pkgs/by-name/ar/ares/003-darwin-specific.patch b/pkgs/by-name/ar/ares/003-darwin-specific.patch
deleted file mode 100644
index a1cd47f9c34d..000000000000
--- a/pkgs/by-name/ar/ares/003-darwin-specific.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff -Naur source-old/desktop-ui/GNUmakefile source-new/desktop-ui/GNUmakefile
---- source-old/desktop-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/desktop-ui/GNUmakefile	2023-07-08 12:20:08.206582916 -0300
-@@ -91,8 +91,7 @@
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
- 	cp -R $(ares.path)/Shaders $(output.path)/$(name).app/Contents/Resources/
- 	cp -R $(mia.path)/Database $(output.path)/$(name).app/Contents/Resources/	
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
--	codesign --force --deep --options runtime --entitlements resource/$(name).selfsigned.entitlements --sign - $(output.path)/$(name).app
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- else ifeq ($(platform),windows)
- 	$(call mkdir,$(output.path)/Shaders/)
- 	$(call mkdir,$(output.path)/Database/)
-@@ -115,8 +114,8 @@
- else ifeq ($(shell id -un),root)
- 	$(error "make install should not be run as root")
- else ifeq ($(platform),macos)
--	mkdir -p ~/Library/Application\ Support/$(name)/
--	cp -R $(output.path)/$(name).app /Applications/$(name).app
-+	mkdir -p $(prefix)/Applications/
-+	cp -R $(output.path)/$(name).app $(prefix)/Applications/$(name).app
- else ifneq ($(filter $(platform),linux bsd),)
- 	mkdir -p $(prefix)/bin/
- 	mkdir -p $(prefix)/share/applications/
-diff -Naur source-old/mia/GNUmakefile source-new/mia/GNUmakefile
---- source-old/mia/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/mia/GNUmakefile	2023-07-08 12:16:55.991517276 -0300
-@@ -39,7 +39,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- endif
- 
- verbose: hiro.verbose nall.verbose all;
-diff -Naur source-old/tools/genius/GNUmakefile source-new/tools/genius/GNUmakefile
---- source-old/tools/genius/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/tools/genius/GNUmakefile	2023-07-08 12:16:16.273503940 -0300
-@@ -26,7 +26,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp data/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns data/$(name).png --$(output.path) $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns data/$(name).png
- endif
- 
- verbose: hiro.verbose nall.verbose all;
diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
index d6f09996a8db..6af1cb6d4e50 100644
--- a/pkgs/by-name/ar/ares/package.nix
+++ b/pkgs/by-name/ar/ares/package.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, alsa-lib
-, gtk3
-, gtksourceview3
-, libGL
-, libGLU
-, libX11
-, libXv
-, libao
-, libicns
-, libpulseaudio
-, openal
-, pkg-config
-, udev
-, which
-, wrapGAppsHook3
-, apple-sdk_11
-, vulkan-loader
-, autoPatchelfHook
+{
+  lib,
+  SDL2,
+  alsa-lib,
+  apple-sdk_11,
+  autoPatchelfHook,
+  fetchFromGitHub,
+  gtk3,
+  gtksourceview3,
+  libGL,
+  libGLU,
+  libX11,
+  libXv,
+  libao,
+  libicns,
+  libpulseaudio,
+  openal,
+  pkg-config,
+  stdenv,
+  udev,
+  vulkan-loader,
+  which,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,64 +35,76 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./001-dont-rebuild-on-install.patch
-    ./002-fix-ruby.diff
-    ./003-darwin-specific.patch
+    ./patches/001-dont-rebuild-on-install.patch
+    ./patches/002-fix-ruby.diff
+    ./patches/003-darwin-specific.patch
   ];
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    pkg-config
-    which
-    wrapGAppsHook3
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libicns
-  ];
+  nativeBuildInputs =
+    [
+      autoPatchelfHook
+      pkg-config
+      which
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libicns
+    ];
 
-  buildInputs = [
-    SDL2
-    libao
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    gtk3
-    gtksourceview3
-    libGL
-    libGLU
-    libX11
-    libXv
-    libpulseaudio
-    openal
-    udev
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
-  ];
+  buildInputs =
+    [
+      SDL2
+      libao
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      gtk3
+      gtksourceview3
+      libGL
+      libGLU
+      libX11
+      libXv
+      libpulseaudio
+      openal
+      udev
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+    ];
 
   appendRunpaths = [ (lib.makeLibraryPath [ vulkan-loader ]) ];
 
-  enableParallelBuilding = true;
+  makeFlags =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "hiro=gtk3"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "hiro=cocoa"
+      "lto=false"
+      "vulkan=false"
+    ]
+    ++ [
+      "local=false"
+      "openmp=true"
+      "prefix=$(out)"
+    ];
 
-  makeFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "hiro=gtk3"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "hiro=cocoa"
-    "lto=false"
-    "vulkan=false"
-  ] ++ [
-    "local=false"
-    "openmp=true"
-    "prefix=$(out)"
-  ];
+  enableParallelBuilding = true;
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-mmacosx-version-min=10.14";
 
   meta = {
     homepage = "https://ares-emu.net";
     description = "Open-source multi-system emulator with a focus on accuracy and preservation";
-    mainProgram = "ares";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ Madouura AndersonTorres ];
+    mainProgram = "ares";
+    maintainers = with lib.maintainers; [
+      Madouura
+      AndersonTorres
+    ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
 # TODO: select between Qt and GTK3
+# TODO: call Darwin hackers to deal with specific errors
diff --git a/pkgs/by-name/ar/ares/patches/001-dont-rebuild-on-install.patch b/pkgs/by-name/ar/ares/patches/001-dont-rebuild-on-install.patch
new file mode 100644
index 000000000000..7b6bbfc21bdc
--- /dev/null
+++ b/pkgs/by-name/ar/ares/patches/001-dont-rebuild-on-install.patch
@@ -0,0 +1,22 @@
+From 65cc7647110edd768e7baa7991143014316e655a Mon Sep 17 00:00:00 2001
+From: Madoura <93990818+Madouura@users.noreply.github.com>
+Date: Mon, 9 May 2022 10:17:06 -0500
+Subject: [PATCH] Update GNUmakefile
+
+---
+ desktop-ui/GNUmakefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/desktop-ui/GNUmakefile b/desktop-ui/GNUmakefile
+index 8e27b11d3..0bee561fb 100644
+--- a/desktop-ui/GNUmakefile
++++ b/desktop-ui/GNUmakefile
+@@ -106,7 +106,7 @@ endif
+ 	$(call rdelete,$(object.path))
+ 	$(call rdelete,$(output.path))
+ 
+-install: all
++install:
+ ifeq ($(platform),windows)
+ 	$(call mkdir,$(prefix)/$(name)/)
+ else ifeq ($(shell id -un),root)
diff --git a/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff b/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
new file mode 100644
index 000000000000..ff9bda0d04b6
--- /dev/null
+++ b/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
@@ -0,0 +1,27 @@
+diff -Naur source-old/ruby/GNUmakefile source-new/ruby/GNUmakefile
+--- source-old/ruby/GNUmakefile    2024-01-23 16:12:41.009951705 +0000
++++ source-new/ruby/GNUmakefile    2024-01-23 16:13:54.619174062 +0000
+@@ -29,20 +29,9 @@
+       ruby += input.sdl
+     endif
+   else ifeq ($(platform),linux)
+-    pkg_check = $(if $(shell $(pkg_config) $1 && echo 1),$2)
+-    ruby += video.glx video.glx2 video.xshm
+-    ruby += $(call pkg_check,xv,video.xvideo)
+-    ruby += audio.oss audio.alsa
+-    ruby += $(call pkg_check,openal,audio.openal)
+-    ruby += $(call pkg_check,libpulse,audio.pulseaudio)
+-    ruby += $(call pkg_check,libpulse-simple,audio.pulseaudiosimple)
+-    ruby += $(call pkg_check,ao,audio.ao)
+-    ruby += input.xlib
+-    ruby += $(call pkg_check,libudev,input.udev)
+-    ifeq ($(sdl2),true)
+-      ruby += $(call pkg_check,sdl2,input.sdl)
+-      ruby += $(call pkg_check,sdl2,audio.sdl)
+-    endif
++    ruby += video.glx video.glx2 video.xshm video.xvideo
++    ruby += audio.oss audio.alsa audio.openal audio.pulseaudio audio.pulseaudiosimple audio.ao
++    ruby += input.xlib input.udev input.sdl
+   else ifeq ($(platform),bsd)
+     pkg_check = $(if $(shell $(pkg_config) $1 && echo 1),$2)
+     ruby += video.glx video.glx2 video.xshm
diff --git a/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch b/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch
new file mode 100644
index 000000000000..a1cd47f9c34d
--- /dev/null
+++ b/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch
@@ -0,0 +1,48 @@
+diff -Naur source-old/desktop-ui/GNUmakefile source-new/desktop-ui/GNUmakefile
+--- source-old/desktop-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/desktop-ui/GNUmakefile	2023-07-08 12:20:08.206582916 -0300
+@@ -91,8 +91,7 @@
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+ 	cp -R $(ares.path)/Shaders $(output.path)/$(name).app/Contents/Resources/
+ 	cp -R $(mia.path)/Database $(output.path)/$(name).app/Contents/Resources/	
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
+-	codesign --force --deep --options runtime --entitlements resource/$(name).selfsigned.entitlements --sign - $(output.path)/$(name).app
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ else ifeq ($(platform),windows)
+ 	$(call mkdir,$(output.path)/Shaders/)
+ 	$(call mkdir,$(output.path)/Database/)
+@@ -115,8 +114,8 @@
+ else ifeq ($(shell id -un),root)
+ 	$(error "make install should not be run as root")
+ else ifeq ($(platform),macos)
+-	mkdir -p ~/Library/Application\ Support/$(name)/
+-	cp -R $(output.path)/$(name).app /Applications/$(name).app
++	mkdir -p $(prefix)/Applications/
++	cp -R $(output.path)/$(name).app $(prefix)/Applications/$(name).app
+ else ifneq ($(filter $(platform),linux bsd),)
+ 	mkdir -p $(prefix)/bin/
+ 	mkdir -p $(prefix)/share/applications/
+diff -Naur source-old/mia/GNUmakefile source-new/mia/GNUmakefile
+--- source-old/mia/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/mia/GNUmakefile	2023-07-08 12:16:55.991517276 -0300
+@@ -39,7 +39,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose nall.verbose all;
+diff -Naur source-old/tools/genius/GNUmakefile source-new/tools/genius/GNUmakefile
+--- source-old/tools/genius/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/tools/genius/GNUmakefile	2023-07-08 12:16:16.273503940 -0300
+@@ -26,7 +26,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp data/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns data/$(name).png --$(output.path) $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns data/$(name).png
+ endif
+ 
+ verbose: hiro.verbose nall.verbose all;
