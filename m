From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ares: 136 -> 141
Date: Fri, 10 Jan 2025 17:53:26 +0000
Message-ID: <372715.patch.8a70af081a79@nixpkgs.nixlore.dev>
In-Reply-To: <372715@nixpkgs.nixlore.dev>
References: <372715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372715/commits/8a70af081a79d868a71185ee9779e2060be83411
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares/package.nix              | 15 ++++--
 .../by-name/ar/ares/patches/002-fix-ruby.diff | 27 -----------
 .../ar/ares/patches/003-darwin-specific.patch | 48 -------------------
 3 files changed, 10 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
 delete mode 100644 pkgs/by-name/ar/ares/patches/003-darwin-specific.patch

diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
index 5e24c6d8f8fd..f712b24feb9d 100644
--- a/pkgs/by-name/ar/ares/package.nix
+++ b/pkgs/by-name/ar/ares/package.nix
@@ -13,6 +13,7 @@
   libao,
   libicns,
   libpulseaudio,
+  librashader,
   openal,
   pkg-config,
   stdenv,
@@ -24,19 +25,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ares";
-  version = "136";
+  version = "141";
 
   src = fetchFromGitHub {
     owner = "ares-emulator";
     repo = "ares";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Hks/MWusPiBVdb5L+53qtR6VmXG/P4rDzsvHxLeA8Do=";
+    hash = "sha256-iNcoNdGw/DfYc9tsOGsPYoZLhVwNzJe8bVotx6Rl0j4=";
   };
 
   patches = [
     ./patches/001-dont-rebuild-on-install.patch
-    ./patches/002-fix-ruby.diff
-    ./patches/003-darwin-specific.patch
   ];
 
   nativeBuildInputs =
@@ -54,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       SDL2
       libao
+      librashader
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
@@ -68,7 +68,12 @@ stdenv.mkDerivation (finalAttrs: {
       udev
     ];
 
-  appendRunpaths = [ (lib.makeLibraryPath [ vulkan-loader ]) ];
+  appendRunpaths = [
+    (lib.makeLibraryPath [
+      librashader
+      vulkan-loader
+    ])
+  ];
 
   makeFlags =
     lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff b/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
deleted file mode 100644
index ff9bda0d04b6..000000000000
--- a/pkgs/by-name/ar/ares/patches/002-fix-ruby.diff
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
diff --git a/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch b/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch
deleted file mode 100644
index a1cd47f9c34d..000000000000
--- a/pkgs/by-name/ar/ares/patches/003-darwin-specific.patch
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
