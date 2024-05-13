From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] eduke32: migrate to pkgs/by-name
Date: Mon, 13 May 2024 22:45:07 +0000
Message-ID: <311494.patch.b0887160e48a@nixpkgs.nixlore.dev>
In-Reply-To: <311494@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494/commits/b0887160e48a2d83eadc949e6af60cdc92f57f97
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed/eduke32/convert-bmp-to-png.diff        |  23 +++
 pkgs/by-name/ed/eduke32/package.nix           | 154 +++++++++++++++++
 pkgs/games/eduke32/convert-bmp-to-png.diff    |  23 ---
 pkgs/games/eduke32/default.nix                | 156 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 177 insertions(+), 183 deletions(-)
 create mode 100644 pkgs/by-name/ed/eduke32/convert-bmp-to-png.diff
 create mode 100644 pkgs/by-name/ed/eduke32/package.nix
 delete mode 100644 pkgs/games/eduke32/convert-bmp-to-png.diff
 delete mode 100644 pkgs/games/eduke32/default.nix

diff --git a/pkgs/by-name/ed/eduke32/convert-bmp-to-png.diff b/pkgs/by-name/ed/eduke32/convert-bmp-to-png.diff
new file mode 100644
index 000000000000..7d83ce4aabaf
--- /dev/null
+++ b/pkgs/by-name/ed/eduke32/convert-bmp-to-png.diff
@@ -0,0 +1,23 @@
+diff --git a/GNUmakefile b/GNUmakefile
+index f83f04d..25a4fa8 100644
+--- a/GNUmakefile
++++ b/GNUmakefile
+@@ -798,6 +798,9 @@ libklzw$(DLLSUFFIX): $(engine_src)/klzw.cpp
+ 	$(COMPILE_STATUS)
+ 	$(RECIPE_IF) $(COMPILER_C) -shared -fPIC $< -o $@ $(RECIPE_RESULT_COMPILE)
+ 
++%.png: %.bmp
++	gm convert $< $@
++
+ # to debug the tools link phase, make a copy of this rule explicitly replacing % with the name of a tool, such as kextract
+ %$(EXESUFFIX): $(tools_obj)/%.$o $(foreach i,tools $(tools_deps),$(call expandobjs,$i))
+ 	$(LINK_STATUS)
+@@ -880,7 +883,7 @@ $$($1_obj)/%.$$o: $$($1_rsrc)/%.c | $$($1_obj)
+ 	$$(call MKDIR,$$(dir $$@))
+ 	$$(RECIPE_IF) $$(COMPILER_C) $$($1_cflags) -c $$< -o $$@ $$(RECIPE_RESULT_COMPILE)
+ 
+-$$($1_obj)/%_banner.c: $$($1_rsrc)/%.bmp | $$($1_obj)
++$$($1_obj)/%_banner.c: $$($1_rsrc)/%.png | $$($1_obj)
+ 	echo "#include \"gtkpixdata_shim.h\"" > $$@
+ 	gdk-pixbuf-csource --extern --struct --raw --name=startbanner_pixdata $$^ | sed 's/load_inc//' >> $$@
+ 
diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
new file mode 100644
index 000000000000..7c0f05c79784
--- /dev/null
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -0,0 +1,154 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, makeWrapper
+, pkg-config
+, nasm
+, makeDesktopItem
+, copyDesktopItems
+, alsa-lib
+, flac
+, gtk2
+, libvorbis
+, libvpx
+, libGL
+, SDL2
+, SDL2_mixer
+, darwin
+, graphicsmagick
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) AGL Cocoa GLUT OpenGL;
+  wrapper = "eduke32-wrapper";
+  swWrapper = "voidsw-wrapper";
+
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "eduke32";
+  version = "0-unstable-2024-02-17";
+
+  src = fetchFromGitLab {
+    domain = "voidpoint.io";
+    owner = "terminx";
+    repo = "eduke32";
+    rev = "8afa42e388e0434b38979fdddc763363717a2727";
+    hash = "sha256-dyZ4JtDBxsTDe9uQDWxJe7M74X7m+5wpEHm+i+s9hwo=";
+  };
+
+  patches = [
+    # gdk-pixbuf-csource no longer supports bmp so convert to png
+    # patch GNUMakefile to use graphicsmagick to convert bmp -> png
+    ./convert-bmp-to-png.diff
+  ];
+
+  buildInputs = [
+    flac
+    libvorbis
+    libvpx
+    SDL2
+    SDL2_mixer
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    gtk2
+    libGL
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    AGL
+    Cocoa
+    GLUT
+    OpenGL
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    copyDesktopItems
+    graphicsmagick
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
+    nasm
+  ];
+
+  postPatch = ''
+    substituteInPlace source/imgui/src/imgui_impl_sdl2.cpp \
+      --replace-fail '#include <SDL.h>' '#include <SDL2/SDL.h>' \
+      --replace-fail '#include <SDL_syswm.h>' '#include <SDL2/SDL_syswm.h>' \
+      --replace-fail '#include <SDL_vulkan.h>' '#include <SDL2/SDL_vulkan.h>'
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    for f in glad.c glad_wgl.c ; do
+      substituteInPlace source/glad/src/$f \
+        --replace-fail libGL.so ${libGL}/lib/libGL.so
+    done
+  '';
+
+  makeFlags = [
+    "SDLCONFIG=${SDL2}/bin/sdl2-config"
+  ];
+
+  buildFlags = [
+    "duke3d"
+    "sw"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "eduke32";
+      icon = "eduke32";
+      exec = "${wrapper}";
+      comment = "Duke Nukem 3D port";
+      desktopName = "Enhanced Duke Nukem 3D";
+      genericName = "Duke Nukem 3D port";
+      categories = [ "Game" ];
+    })
+    (makeDesktopItem {
+      name = "voidsw";
+      icon = "voidsw";
+      exec = "${swWrapper}";
+      comment = "Shadow Warrior eduke32 source port";
+      desktopName = "VoidSW";
+      genericName = "Shadow Warrior source port";
+      categories = [ "Game" ];
+    })
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin eduke32 mapster32 voidsw wangulator
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
+      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
+      --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
+    makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
+      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
+      --add-flags '-g"$EDUKE32_DATA_DIR/SW.GRP"'
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    gm convert "./source/duke3d/rsrc/game_icon.ico[10]" $out/share/icons/hicolor/scalable/apps/eduke32.png
+    install -Dm644 ./source/sw/rsrc/game_icon.svg $out/share/icons/hicolor/scalable/apps/voidsw.svg
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
+    mkdir -p $out/Applications/Mapster32.app/Contents/MacOS
+    mkdir -p $out/Applications/VoidSW.app/Contents/MacOS
+    mkdir -p $out/Applications/Wangulator.app/Contents/MacOS
+
+    cp -r platform/Apple/bundles/EDuke32.app/* $out/Applications/EDuke32.app/
+    cp -r platform/Apple/bundles/Mapster32.app/* $out/Applications/Mapster32.app/
+    cp -r platform/Apple/bundles/VoidSW.app/* $out/Applications/VoidSW.app/
+    cp -r platform/Apple/bundles/Wangulator.app/* $out/Applications/Wangulator.app/
+
+    ln -sf $out/bin/eduke32 $out/Applications/EDuke32.app/Contents/MacOS/eduke32
+    ln -sf $out/bin/mapster32 $out/Applications/Mapster32.app/Contents/MacOS/mapster32
+    ln -sf $out/bin/voidsw $out/Applications/VoidSW.app/Contents/MacOS/voidsw
+    ln -sf $out/bin/wangulator $out/Applications/Wangulator.app/Contents/MacOS/wangulator
+  '' + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Enhanched port of Duke Nukem 3D for various platforms";
+    homepage = "http://eduke32.com";
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = with lib.maintainers; [ mikroskeem sander ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/games/eduke32/convert-bmp-to-png.diff b/pkgs/games/eduke32/convert-bmp-to-png.diff
deleted file mode 100644
index 7d83ce4aabaf..000000000000
--- a/pkgs/games/eduke32/convert-bmp-to-png.diff
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/GNUmakefile b/GNUmakefile
-index f83f04d..25a4fa8 100644
---- a/GNUmakefile
-+++ b/GNUmakefile
-@@ -798,6 +798,9 @@ libklzw$(DLLSUFFIX): $(engine_src)/klzw.cpp
- 	$(COMPILE_STATUS)
- 	$(RECIPE_IF) $(COMPILER_C) -shared -fPIC $< -o $@ $(RECIPE_RESULT_COMPILE)
- 
-+%.png: %.bmp
-+	gm convert $< $@
-+
- # to debug the tools link phase, make a copy of this rule explicitly replacing % with the name of a tool, such as kextract
- %$(EXESUFFIX): $(tools_obj)/%.$o $(foreach i,tools $(tools_deps),$(call expandobjs,$i))
- 	$(LINK_STATUS)
-@@ -880,7 +883,7 @@ $$($1_obj)/%.$$o: $$($1_rsrc)/%.c | $$($1_obj)
- 	$$(call MKDIR,$$(dir $$@))
- 	$$(RECIPE_IF) $$(COMPILER_C) $$($1_cflags) -c $$< -o $$@ $$(RECIPE_RESULT_COMPILE)
- 
--$$($1_obj)/%_banner.c: $$($1_rsrc)/%.bmp | $$($1_obj)
-+$$($1_obj)/%_banner.c: $$($1_rsrc)/%.png | $$($1_obj)
- 	echo "#include \"gtkpixdata_shim.h\"" > $$@
- 	gdk-pixbuf-csource --extern --struct --raw --name=startbanner_pixdata $$^ | sed 's/load_inc//' >> $$@
- 
diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
deleted file mode 100644
index c213a6317b10..000000000000
--- a/pkgs/games/eduke32/default.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, makeWrapper
-, pkg-config
-, nasm
-, makeDesktopItem
-, copyDesktopItems
-, alsa-lib
-, flac
-, gtk2
-, libvorbis
-, libvpx
-, libGL
-, SDL2
-, SDL2_mixer
-, AGL
-, Cocoa
-, GLUT
-, OpenGL
-, graphicsmagick
-}:
-
-let
-  wrapper = "eduke32-wrapper";
-  swWrapper = "voidsw-wrapper";
-
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "eduke32";
-  version = "0-unstable-2024-02-17";
-
-  src = fetchFromGitLab {
-    domain = "voidpoint.io";
-    owner = "terminx";
-    repo = "eduke32";
-    rev = "8afa42e388e0434b38979fdddc763363717a2727";
-    hash = "sha256-dyZ4JtDBxsTDe9uQDWxJe7M74X7m+5wpEHm+i+s9hwo=";
-  };
-
-  patches = [
-    # gdk-pixbuf-csource no longer supports bmp so convert to png
-    # patch GNUMakefile to use graphicsmagick to convert bmp -> png
-    ./convert-bmp-to-png.diff
-  ];
-
-  buildInputs = [
-    flac
-    libvorbis
-    libvpx
-    SDL2
-    SDL2_mixer
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    gtk2
-    libGL
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AGL
-    Cocoa
-    GLUT
-    OpenGL
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    copyDesktopItems
-    graphicsmagick
-  ] ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
-    nasm
-  ];
-
-  postPatch = ''
-    substituteInPlace source/imgui/src/imgui_impl_sdl2.cpp \
-      --replace-fail '#include <SDL.h>' '#include <SDL2/SDL.h>' \
-      --replace-fail '#include <SDL_syswm.h>' '#include <SDL2/SDL_syswm.h>' \
-      --replace-fail '#include <SDL_vulkan.h>' '#include <SDL2/SDL_vulkan.h>'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in glad.c glad_wgl.c ; do
-      substituteInPlace source/glad/src/$f \
-        --replace-fail libGL.so ${libGL}/lib/libGL.so
-    done
-  '';
-
-  makeFlags = [
-    "SDLCONFIG=${SDL2}/bin/sdl2-config"
-  ];
-
-  buildFlags = [
-    "duke3d"
-    "sw"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "eduke32";
-      icon = "eduke32";
-      exec = "${wrapper}";
-      comment = "Duke Nukem 3D port";
-      desktopName = "Enhanced Duke Nukem 3D";
-      genericName = "Duke Nukem 3D port";
-      categories = [ "Game" ];
-    })
-    (makeDesktopItem {
-      name = "voidsw";
-      icon = "voidsw";
-      exec = "${swWrapper}";
-      comment = "Shadow Warrior eduke32 source port";
-      desktopName = "VoidSW";
-      genericName = "Shadow Warrior source port";
-      categories = [ "Game" ];
-    })
-  ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin eduke32 mapster32 voidsw wangulator
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
-      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-      --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
-    makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
-      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-      --add-flags '-g"$EDUKE32_DATA_DIR/SW.GRP"'
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    gm convert "./source/duke3d/rsrc/game_icon.ico[10]" $out/share/icons/hicolor/scalable/apps/eduke32.png
-    install -Dm644 ./source/sw/rsrc/game_icon.svg $out/share/icons/hicolor/scalable/apps/voidsw.svg
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
-    mkdir -p $out/Applications/Mapster32.app/Contents/MacOS
-    mkdir -p $out/Applications/VoidSW.app/Contents/MacOS
-    mkdir -p $out/Applications/Wangulator.app/Contents/MacOS
-
-    cp -r platform/Apple/bundles/EDuke32.app/* $out/Applications/EDuke32.app/
-    cp -r platform/Apple/bundles/Mapster32.app/* $out/Applications/Mapster32.app/
-    cp -r platform/Apple/bundles/VoidSW.app/* $out/Applications/VoidSW.app/
-    cp -r platform/Apple/bundles/Wangulator.app/* $out/Applications/Wangulator.app/
-
-    ln -sf $out/bin/eduke32 $out/Applications/EDuke32.app/Contents/MacOS/eduke32
-    ln -sf $out/bin/mapster32 $out/Applications/Mapster32.app/Contents/MacOS/mapster32
-    ln -sf $out/bin/voidsw $out/Applications/VoidSW.app/Contents/MacOS/voidsw
-    ln -sf $out/bin/wangulator $out/Applications/Wangulator.app/Contents/MacOS/wangulator
-  '' + ''
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Enhanched port of Duke Nukem 3D for various platforms";
-    homepage = "http://eduke32.com";
-    license = with lib.licenses; [ gpl2Plus ];
-    maintainers = with lib.maintainers; [ mikroskeem sander ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d80d39bedd7..9d7f987e2f7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34970,10 +34970,6 @@ with pkgs;
 
   ecwolf = callPackage ../games/ecwolf { };
 
-  eduke32 = callPackage ../games/eduke32 {
-    inherit (darwin.apple_sdk.frameworks) AGL Cocoa GLUT OpenGL;
-  };
-
   egoboo = callPackage ../games/egoboo { };
 
   eidolon = callPackage ../games/eidolon { };
