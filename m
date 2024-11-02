From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] higan: refactor
Date: Sat, 02 Nov 2024 12:08:53 +0000
Message-ID: <353102.patch.ef169558cd63@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/ef169558cd630c4b7aa5b9ef4b86a13fb0628a3c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
---
 pkgs/by-name/hi/higan/001-include-cmath.patch |   8 -
 .../hi/higan/002-sips-to-png2icns.patch       |  24 --
 pkgs/by-name/hi/higan/package.nix             | 275 ++++++++++--------
 .../hi/higan/patches/0001-include-cmath.patch |   8 +
 .../higan/patches/0002-sips-to-png2icns.patch |  24 ++
 5 files changed, 181 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/by-name/hi/higan/001-include-cmath.patch
 delete mode 100644 pkgs/by-name/hi/higan/002-sips-to-png2icns.patch
 create mode 100644 pkgs/by-name/hi/higan/patches/0001-include-cmath.patch
 create mode 100644 pkgs/by-name/hi/higan/patches/0002-sips-to-png2icns.patch

diff --git a/pkgs/by-name/hi/higan/001-include-cmath.patch b/pkgs/by-name/hi/higan/001-include-cmath.patch
deleted file mode 100644
index 67644e656aa7..000000000000
--- a/pkgs/by-name/hi/higan/001-include-cmath.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-diff -Naur source-old/higan/fc/ppu/ppu.cpp source-new/higan/fc/ppu/ppu.cpp
---- source-old/higan/fc/ppu/ppu.cpp	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/higan/fc/ppu/ppu.cpp	2021-09-29 22:23:19.107527772 -0300
-@@ -1,3 +1,4 @@
-+#include <cmath>
- #include <fc/fc.hpp>
- 
- namespace higan::Famicom {
diff --git a/pkgs/by-name/hi/higan/002-sips-to-png2icns.patch b/pkgs/by-name/hi/higan/002-sips-to-png2icns.patch
deleted file mode 100644
index 0585c8a38c72..000000000000
--- a/pkgs/by-name/hi/higan/002-sips-to-png2icns.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -Naur source-old/higan-ui/GNUmakefile source-new/higan-ui/GNUmakefile
---- source-old/higan-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/higan-ui/GNUmakefile	2021-09-29 22:35:35.744721052 -0300
-@@ -61,7 +61,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- endif
- 
- verbose: nall.verbose ruby.verbose hiro.verbose all;
-diff -Naur source-old/icarus/GNUmakefile source-new/icarus/GNUmakefile
---- source-old/icarus/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/icarus/GNUmakefile	2021-09-29 22:35:53.639846113 -0300
-@@ -26,7 +26,7 @@
- 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
- 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
- 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
--	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
-+	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
- endif
- 
- verbose: hiro.verbose nall.verbose all;
diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index e75d5615ccb1..01cad29145c2 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -1,22 +1,24 @@
-{ lib
-, SDL2
-, alsa-lib
-, fetchFromGitHub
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
-, runtimeShell
-, stdenv
-, udev
-, unstableGitUpdater
+{
+  lib,
+  SDL2,
+  alsa-lib,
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
+  installShellFiles,
+  pkg-config,
+  runtimeShell,
+  stdenv,
+  udev,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,124 +32,144 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-M8WaPrOPSRKxhYcf6ffNkDzITkCltNF9c/zl0GmfJrI=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libicns
-  ];
-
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
-  ];
+  nativeBuildInputs =
+    [
+      installShellFiles
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libicns
+    ];
+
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
+    ];
 
   patches = [
     # Includes cmath header
-    ./001-include-cmath.patch
+    ./patches/0001-include-cmath.patch
     # Uses png2icns instead of sips
-    ./002-sips-to-png2icns.patch
+    ./patches/0002-sips-to-png2icns.patch
   ];
 
   dontConfigure = true;
 
   enableParallelBuilding = true;
 
-  buildPhase = let
-    platform =
-      if stdenv.hostPlatform.isLinux
-      then "linux"
-      else if stdenv.hostPlatform.isDarwin
-      then "macos"
-      else if stdenv.hostPlatform.isBSD
-      then "bsd"
-      else if stdenv.hostPlatform.isWindows
-      then "windows"
-      else throw "Unknown platform for higan: ${stdenv.hostPlatform.system}";
-  in ''
-    runHook preBuild
-
-    make -C higan-ui -j$NIX_BUILD_CORES \
-      compiler=${stdenv.cc.targetPrefix}c++ \
-      platform=${platform} \
-      openmp=true \
-      hiro=gtk3 \
-      build=accuracy \
-      local=false \
-      cores="cv fc gb gba md ms msx ngp pce sfc sg ws"
-
-    make -C icarus -j$NIX_BUILD_CORES \
-      compiler=${stdenv.cc.targetPrefix}c++ \
-      platform=${platform} \
-      openmp=true \
-      hiro=gtk3
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-  '' + (if stdenv.hostPlatform.isDarwin then ''
-    mkdir ${placeholder "out"}
-    mv higan/out/higan.app ${placeholder "out"}/
-    mv icarus/out/icarus.app ${placeholder "out"}/
-  '' else ''
-    install -d ${placeholder "out"}/bin
-    install higan-ui/out/higan -t ${placeholder "out"}/bin/
-    install icarus/out/icarus -t ${placeholder "out"}/bin/
-
-    install -d ${placeholder "out"}/share/applications
-    install higan-ui/resource/higan.desktop -t ${placeholder "out"}/share/applications/
-    install icarus/resource/icarus.desktop -t ${placeholder "out"}/share/applications/
-
-    install -d ${placeholder "out"}/share/pixmaps
-    install higan/higan/resource/higan.svg ${placeholder "out"}/share/pixmaps/higan-icon.svg
-    install higan/higan/resource/logo.png ${placeholder "out"}/share/pixmaps/higan-icon.png
-    install icarus/resource/icarus.svg ${placeholder "out"}/share/pixmaps/icarus-icon.svg
-    install icarus/resource/icarus.png ${placeholder "out"}/share/pixmaps/icarus-icon.png
-  '') + ''
-    install -d ${placeholder "out"}/share/higan
-    cp -rd extras/ higan/System/ ${placeholder "out"}/share/higan/
-
-    install -d ${placeholder "out"}/share/icarus
-    cp -rd icarus/Database icarus/Firmware ${placeholder "out"}/share/icarus/
-  '' + (
-    # A dirty workaround, suggested by @cpages:
-    # we create a first-run script to populate
-    # $HOME with all the stuff needed at runtime
+  buildPhase =
     let
-      dest = if stdenv.hostPlatform.isDarwin
-           then "\\$HOME/Library/Application Support/higan"
-           else "\\$HOME/higan";
-    in ''
-    mkdir -p ${placeholder "out"}/bin
-    cat <<EOF > ${placeholder "out"}/bin/higan-init.sh
-    #!${runtimeShell}
-
-    cp --recursive --update ${placeholder "out"}/share/higan/System/ "${dest}"/
-
-    EOF
-
-    chmod +x ${placeholder "out"}/bin/higan-init.sh
-  '') + ''
+      platform =
+        if stdenv.hostPlatform.isLinux then
+          "linux"
+        else if stdenv.hostPlatform.isDarwin then
+          "macos"
+        else if stdenv.hostPlatform.isBSD then
+          "bsd"
+        else if stdenv.hostPlatform.isWindows then
+          "windows"
+        else
+          throw "Unknown platform for higan: ${stdenv.hostPlatform.system}";
+    in
+    ''
+      runHook preBuild
+
+      make -C higan-ui -j$NIX_BUILD_CORES \
+        compiler=${stdenv.cc.targetPrefix}c++ \
+        platform=${platform} \
+        openmp=true \
+        hiro=gtk3 \
+        build=accuracy \
+        local=false \
+        cores="cv fc gb gba md ms msx ngp pce sfc sg ws"
+
+      make -C icarus -j$NIX_BUILD_CORES \
+        compiler=${stdenv.cc.targetPrefix}c++ \
+        platform=${platform} \
+        openmp=true \
+        hiro=gtk3
+
+      runHook postBuild
+    '';
 
-    runHook postInstall
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+
+    ''
+    + (
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir $out
+          mv higan/out/higan.app $out/
+          mv icarus/out/icarus.app $out/
+        ''
+      else
+        ''
+          installBin higan-ui/out/higan icarus/out/icarus
+
+          install -d $out/share/applications
+          install higan-ui/resource/higan.desktop -t $out/share/applications/
+          install icarus/resource/icarus.desktop -t $out/share/applications/
+
+          install -d $out/share/pixmaps
+          install higan/higan/resource/higan.svg $out/share/pixmaps/higan-icon.svg
+          install higan/higan/resource/logo.png $out/share/pixmaps/higan-icon.png
+          install icarus/resource/icarus.svg $out/share/pixmaps/icarus-icon.svg
+          install icarus/resource/icarus.png $out/share/pixmaps/icarus-icon.png
+        ''
+    )
+    + ''
+      install -d $out/share/higan
+      cp -rd extras/ higan/System/ $out/share/higan/
+
+      install -d $out/share/icarus
+      cp -rd icarus/Database icarus/Firmware $out/share/icarus/
+    ''
+    + (
+      # A dirty workaround, suggested by @cpages:
+      # we create a first-run script to populate
+      # $HOME with all the stuff needed at runtime
+      let
+        dest =
+          if stdenv.hostPlatform.isDarwin then
+            "\\$HOME/Library/Application Support/higan"
+          else
+            "\\$HOME/higan";
+      in
+      ''
+        mkdir -p $out/bin
+        cat <<EOF > $out/bin/higan-init.sh
+        #!${runtimeShell}
+
+        cp --recursive --update $out/share/higan/System/ "${dest}"/
+
+        EOF
+
+        chmod +x $out/bin/higan-init.sh
+      ''
+    )
+    + ''
+
+      runHook postInstall
+    '';
 
-  passthru.updateScript = unstableGitUpdater {};
+  passthru.updateScript = unstableGitUpdater { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/higan-emu/higan";
     description = "Open-source, cycle-accurate multi-system emulator";
     longDescription = ''
@@ -161,10 +183,11 @@ stdenv.mkDerivation (finalAttrs: {
       Neo Geo Pocket Color, WonderSwan, WonderSwan Color, SwanCrystal, Pocket
       Challenge V2.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
 # TODO: select between Qt and GTK3
+# TODO: call Darwin hackers to deal with respective problems
diff --git a/pkgs/by-name/hi/higan/patches/0001-include-cmath.patch b/pkgs/by-name/hi/higan/patches/0001-include-cmath.patch
new file mode 100644
index 000000000000..67644e656aa7
--- /dev/null
+++ b/pkgs/by-name/hi/higan/patches/0001-include-cmath.patch
@@ -0,0 +1,8 @@
+diff -Naur source-old/higan/fc/ppu/ppu.cpp source-new/higan/fc/ppu/ppu.cpp
+--- source-old/higan/fc/ppu/ppu.cpp	1969-12-31 21:00:01.000000000 -0300
++++ source-new/higan/fc/ppu/ppu.cpp	2021-09-29 22:23:19.107527772 -0300
+@@ -1,3 +1,4 @@
++#include <cmath>
+ #include <fc/fc.hpp>
+ 
+ namespace higan::Famicom {
diff --git a/pkgs/by-name/hi/higan/patches/0002-sips-to-png2icns.patch b/pkgs/by-name/hi/higan/patches/0002-sips-to-png2icns.patch
new file mode 100644
index 000000000000..0585c8a38c72
--- /dev/null
+++ b/pkgs/by-name/hi/higan/patches/0002-sips-to-png2icns.patch
@@ -0,0 +1,24 @@
+diff -Naur source-old/higan-ui/GNUmakefile source-new/higan-ui/GNUmakefile
+--- source-old/higan-ui/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/higan-ui/GNUmakefile	2021-09-29 22:35:35.744721052 -0300
+@@ -61,7 +61,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ endif
+ 
+ verbose: nall.verbose ruby.verbose hiro.verbose all;
+diff -Naur source-old/icarus/GNUmakefile source-new/icarus/GNUmakefile
+--- source-old/icarus/GNUmakefile	1969-12-31 21:00:01.000000000 -0300
++++ source-new/icarus/GNUmakefile	2021-09-29 22:35:53.639846113 -0300
+@@ -26,7 +26,7 @@
+ 	mkdir -p $(output.path)/$(name).app/Contents/Resources/
+ 	mv $(output.path)/$(name) $(output.path)/$(name).app/Contents/MacOS/$(name)
+ 	cp resource/$(name).plist $(output.path)/$(name).app/Contents/Info.plist
+-	sips -s format icns resource/$(name).png --out $(output.path)/$(name).app/Contents/Resources/$(name).icns
++	png2icns $(output.path)/$(name).app/Contents/Resources/$(name).icns resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose nall.verbose all;
