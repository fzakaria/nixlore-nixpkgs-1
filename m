From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sweethome3d: add darwin support
Date: Wed, 22 Jan 2025 06:57:48 +0000
Message-ID: <375760.patch.2104422985fa@nixpkgs.nixlore.dev>
In-Reply-To: <375760@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760/commits/2104422985fa1b000e838ad0ffba3597f6af4032
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/sweethome3d/build-xml.patch          |  15 +++
 .../misc/sweethome3d/config.patch             |  13 +++
 pkgs/applications/misc/sweethome3d/darwin.nix |  55 +++++++++
 .../applications/misc/sweethome3d/default.nix |  61 ++++++++++
 pkgs/applications/misc/sweethome3d/linux.nix  | 110 +++++++++---------
 5 files changed, 200 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/applications/misc/sweethome3d/build-xml.patch
 create mode 100644 pkgs/applications/misc/sweethome3d/config.patch
 create mode 100644 pkgs/applications/misc/sweethome3d/darwin.nix
 create mode 100644 pkgs/applications/misc/sweethome3d/default.nix

diff --git a/pkgs/applications/misc/sweethome3d/build-xml.patch b/pkgs/applications/misc/sweethome3d/build-xml.patch
new file mode 100644
index 000000000000..133fe07d49d9
--- /dev/null
+++ b/pkgs/applications/misc/sweethome3d/build-xml.patch
@@ -0,0 +1,15 @@
+--- /build.xml
++++ /build.xml
+@@ -1134,6 +1134,12 @@
+       <arg value="${javaHome_macosx_arm64}/legal"/>
+       <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home"/>
+     </exec>
++    <!-- Fix permissions -->
++    <exec executable="chmod" failonerror="yes">
++      <arg value="-R"/>
++      <arg value="u+w"/>
++      <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal"/>
++    </exec>
+     <!-- Remove legal files not exported by jpackage -->
+     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.jcmd"/>
+     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.internal.vm.compiler"/>
diff --git a/pkgs/applications/misc/sweethome3d/config.patch b/pkgs/applications/misc/sweethome3d/config.patch
new file mode 100644
index 000000000000..3ecfe923414d
--- /dev/null
+++ b/pkgs/applications/misc/sweethome3d/config.patch
@@ -0,0 +1,13 @@
+--- "a/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
++++ "b/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
+@@ -6,6 +6,10 @@
+ 
+ [JavaOptions]
+ java-options=-Xmx2000m
++java-options=--add-opens=java.desktop/java.awt=ALL-UNNAMED
++java-options=--add-opens=java.desktop/sun.awt=ALL-UNNAMED
++java-options=--add-opens=java.desktop/com.apple.eio=ALL-UNNAMED
++java-options=--add-opens=java.desktop/com.apple.eawt=ALL-UNNAMED
+ java-options=-Djava.library.path=$APPDIR
+ java-options=-Djogamp.gluegen.UseTempJarCache=false
+ java-options=-Djava.locale.providers=COMPAT,SPI
diff --git a/pkgs/applications/misc/sweethome3d/darwin.nix b/pkgs/applications/misc/sweethome3d/darwin.nix
new file mode 100644
index 000000000000..9903a858487c
--- /dev/null
+++ b/pkgs/applications/misc/sweethome3d/darwin.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchurl,
+  makeBinaryWrapper,
+  zulu,
+  ant,
+  darwin,
+
+  pname,
+  version,
+  src,
+  meta,
+  patches,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    meta
+    patches
+    ;
+
+  nativeBuildInputs = [
+    darwin.autoSignDarwinBinariesHook
+    makeBinaryWrapper
+    ant
+  ];
+  buildInputs = [
+    zulu
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant macosxBundle -DjavaHome_macosx_arm64=${zulu.home}/zulu-${lib.versions.major zulu.version}.jdk/Contents/Home
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv "install/macosx/SweetHome3D-${finalAttrs.version}/Sweet Home 3D.app" $out/Applications
+    makeWrapper "$out/Applications/Sweet Home 3D.app/Contents/MacOS/SweetHome3D" $out/bin/sweethome3d
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+})
diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
new file mode 100644
index 000000000000..17291bdc2cce
--- /dev/null
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchzip,
+  stdenv,
+  callPackage,
+}:
+
+let
+  pname = "sweethome3d";
+  version = "7.5";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/sweethome3d/SweetHome3D-${version}-src.zip";
+    hash = "sha256-+rAhq5sFXC34AMYCcdAYZzrUa3LDy4S5Zid4DlEVvTQ=";
+  };
+
+  patches = [
+    ./build-xml.patch
+    ./config.patch
+  ];
+
+  meta = {
+    homepage = "https://www.sweethome3d.com/index.jsp";
+    description = "Design and visualize your future home";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      edwtjo
+      DimitarNestorov
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "sweethome3d";
+  };
+in
+{
+  application =
+    if stdenv.hostPlatform.isDarwin then
+      callPackage ./darwin.nix {
+        inherit
+          pname
+          version
+          src
+          meta
+          patches
+          ;
+      }
+    else
+      callPackage ./linux.nix {
+        inherit
+          pname
+          version
+          src
+          meta
+          patches
+          ;
+      };
+}
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index 0016e7ab4fec..4c77d051d42c 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -13,6 +13,13 @@
 , autoPatchelfHook
 , libXxf86vm
 , libGL
+, copyDesktopItems
+
+, pname
+, version
+, src
+, meta
+, patches
 }:
 
 let
@@ -26,20 +33,44 @@ let
     ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
   '') icons);
 
-  mkSweetHome3D =
-  { pname, module, version, src, license, description, desktopName, icons }:
-
-  stdenv.mkDerivation rec {
-    inherit pname version src description;
-    exec = lib.toLower module;
-    sweethome3dItem = makeDesktopItem {
-      inherit exec desktopName;
-      name = pname;
-      icon = pname;
-      comment =  description;
-      genericName = "Computer Aided (Interior) Design";
-      categories = [ "Graphics" "2DGraphics" "3DGraphics" ];
+  icons = {
+    "32x32" = fetchurl {
+      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
+      sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
     };
+    "48x48" = fetchurl {
+      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
+      sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
+    };
+  };
+  
+
+  mkSweetHome3D =
+  { pname, version, src, meta }:
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      patches
+      ;
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "sweethome3d";
+        desktopName = "Sweet Home 3D";
+        icon = "sweethome3d";
+        comment = meta.description;
+        exec = meta.mainProgram;
+        genericName = "Computer Aided (Interior) Design";
+        categories = [
+          "Graphics"
+          "2DGraphics"
+          "3DGraphics"
+        ];
+      })
+    ];
 
     postPatch = ''
       addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
@@ -51,7 +82,12 @@ let
       find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
     '';
 
-    nativeBuildInputs = [ makeWrapper autoPatchelfHook stripJavaArchivesHook ];
+    nativeBuildInputs = [
+      makeWrapper
+      autoPatchelfHook
+      stripJavaArchivesHook
+      copyDesktopItems
+    ];
     buildInputs = [ ant jdk p7zip gtk3 gsettings-desktop-schemas libXxf86vm ];
 
     # upstream targets Java 7 by default
@@ -72,16 +108,14 @@ let
       runHook preInstall
 
       mkdir -p $out/bin
-      cp install/${module}-${version}.jar $out/share/java/.
-
-      ${installIcons pname icons}
+      cp install/SweetHome3D-${version}.jar $out/share/java/.
 
-      cp "${sweethome3dItem}/share/applications/"* $out/share/applications
+      ${installIcons "sweethome3d" icons}
 
-      makeWrapper ${jdk}/bin/java $out/bin/$exec \
+      makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
         --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-        --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/${module}-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+        --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
 
 
       # remember the store paths found inside the .jar libraries. note that
@@ -94,39 +128,7 @@ let
     '';
 
     dontStrip = true;
-
-    meta = {
-      homepage = "http://www.sweethome3d.com/index.jsp";
-      inherit description;
-      inherit license;
-      maintainers = [ lib.maintainers.edwtjo ];
-      platforms = lib.platforms.linux;
-      mainProgram = exec;
-    };
-  };
-in {
-
-  application = mkSweetHome3D rec {
-    pname = lib.toLower module + "-application";
-    version = "7.5";
-    module = "SweetHome3D";
-    description = "Design and visualize your future home";
-    license = lib.licenses.gpl2Plus;
-    src = fetchzip {
-      url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      hash = "sha256-+rAhq5sFXC34AMYCcdAYZzrUa3LDy4S5Zid4DlEVvTQ=";
-    };
-    desktopName = "Sweet Home 3D";
-    icons = {
-      "32x32" = fetchurl {
-        url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
-        sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
-      };
-      "48x48" = fetchurl {
-        url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
-        sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
-      };
-    };
   };
-
+in mkSweetHome3D {
+  inherit pname version src meta patches;
 }
