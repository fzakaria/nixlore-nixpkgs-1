From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sweethome3d: format `linux.nix`
Date: Wed, 22 Jan 2025 06:57:49 +0000
Message-ID: <375760.patch.8cf2863ab8df@nixpkgs.nixlore.dev>
In-Reply-To: <375760@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760/commits/8cf2863ab8dfed80f696b9ce6b7081b846b60792
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sweethome3d/linux.nix | 241 ++++++++++---------
 1 file changed, 124 insertions(+), 117 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index 4c77d051d42c..af5fcdefa8a2 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -1,37 +1,42 @@
-{ lib
-, stdenv
-, fetchzip
-, fetchurl
-, makeWrapper
-, makeDesktopItem
-, jdk
-, ant
-, stripJavaArchivesHook
-, gtk3
-, gsettings-desktop-schemas
-, p7zip
-, autoPatchelfHook
-, libXxf86vm
-, libGL
-, copyDesktopItems
-
-, pname
-, version
-, src
-, meta
-, patches
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchurl,
+  makeWrapper,
+  makeDesktopItem,
+  jdk,
+  ant,
+  stripJavaArchivesHook,
+  gtk3,
+  gsettings-desktop-schemas,
+  p7zip,
+  autoPatchelfHook,
+  libXxf86vm,
+  libGL,
+  copyDesktopItems,
+
+  pname,
+  version,
+  src,
+  meta,
+  patches,
 }:
 
 let
 
   # TODO: Should we move this to `lib`? Seems like its would be useful in many cases.
-  extensionOf = filePath:
-    lib.concatStringsSep "." (lib.tail (lib.splitString "." (builtins.baseNameOf filePath)));
-
-  installIcons = iconName: icons: lib.concatStringsSep "\n" (lib.mapAttrsToList (size: iconFile: ''
-    mkdir -p "$out/share/icons/hicolor/${size}/apps"
-    ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
-  '') icons);
+  extensionOf =
+    filePath: lib.concatStringsSep "." (lib.tail (lib.splitString "." (builtins.baseNameOf filePath)));
+
+  installIcons =
+    iconName: icons:
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (size: iconFile: ''
+        mkdir -p "$out/share/icons/hicolor/${size}/apps"
+        ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
+      '') icons
+    );
 
   icons = {
     "32x32" = fetchurl {
@@ -43,92 +48,94 @@ let
       sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
     };
   };
-  
-
-  mkSweetHome3D =
-  { pname, version, src, meta }:
-  stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      meta
-      patches
-      ;
-
-    desktopItems = [
-      (makeDesktopItem {
-        name = "sweethome3d";
-        desktopName = "Sweet Home 3D";
-        icon = "sweethome3d";
-        comment = meta.description;
-        exec = meta.mainProgram;
-        genericName = "Computer Aided (Interior) Design";
-        categories = [
-          "Graphics"
-          "2DGraphics"
-          "3DGraphics"
-        ];
-      })
-    ];
-
-    postPatch = ''
-      addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
-      autoPatchelf lib
-
-      # Nix cannot see the runtime references to the paths we just patched in
-      # once they've been compressed into the .jar. Scan for and remember them
-      # as plain text so they don't get overlooked.
-      find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
-    '';
-
-    nativeBuildInputs = [
-      makeWrapper
-      autoPatchelfHook
-      stripJavaArchivesHook
-      copyDesktopItems
-    ];
-    buildInputs = [ ant jdk p7zip gtk3 gsettings-desktop-schemas libXxf86vm ];
-
-    # upstream targets Java 7 by default
-    env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
-
-    buildPhase = ''
-      runHook preBuild
-
-      ant furniture textures help
-      mkdir -p $out/share/{java,applications}
-      mv "build/"*.jar $out/share/java/.
-      ant
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp install/SweetHome3D-${version}.jar $out/share/java/.
-
-      ${installIcons "sweethome3d" icons}
-
-      makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
-        --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-        --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
-
-
-      # remember the store paths found inside the .jar libraries. note that
-      # which file they are in does not matter in particular, just that some
-      # file somewhere lists them in plain-text
-      mkdir -p $out/nix-support
-      cp .jar-paths $out/nix-support/depends
-
-      runHook postInstall
-    '';
-
-    dontStrip = true;
-  };
-in mkSweetHome3D {
-  inherit pname version src meta patches;
+
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    patches
+    ;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sweethome3d";
+      desktopName = "Sweet Home 3D";
+      icon = "sweethome3d";
+      comment = meta.description;
+      exec = meta.mainProgram;
+      genericName = "Computer Aided (Interior) Design";
+      categories = [
+        "Graphics"
+        "2DGraphics"
+        "3DGraphics"
+      ];
+    })
+  ];
+
+  postPatch = ''
+    addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
+    autoPatchelf lib
+
+    # Nix cannot see the runtime references to the paths we just patched in
+    # once they've been compressed into the .jar. Scan for and remember them
+    # as plain text so they don't get overlooked.
+    find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    stripJavaArchivesHook
+    copyDesktopItems
+  ];
+  buildInputs = [
+    ant
+    jdk
+    p7zip
+    gtk3
+    gsettings-desktop-schemas
+    libXxf86vm
+  ];
+
+  # upstream targets Java 7 by default
+  env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant furniture textures help
+    mkdir -p $out/share/{java,applications}
+    mv "build/"*.jar $out/share/java/.
+    ant
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp install/SweetHome3D-${version}.jar $out/share/java/.
+
+    ${installIcons "sweethome3d" icons}
+
+    makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+      --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+
+
+    # remember the store paths found inside the .jar libraries. note that
+    # which file they are in does not matter in particular, just that some
+    # file somewhere lists them in plain-text
+    mkdir -p $out/nix-support
+    cp .jar-paths $out/nix-support/depends
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
 }
