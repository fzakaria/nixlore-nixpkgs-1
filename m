From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] netbeans: moved to by-name
Date: Sun, 04 Aug 2024 06:10:59 +0000
Message-ID: <332171.patch.3f286091233c@nixpkgs.nixlore.dev>
In-Reply-To: <332171@nixpkgs.nixlore.dev>
References: <332171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332171/commits/3f286091233c67bb53d816bc2a7d73a104497574
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/netbeans/default.nix | 75 -------------------
 pkgs/by-name/ne/netbeans/package.nix          | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 75 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/applications/editors/netbeans/default.nix
 create mode 100644 pkgs/by-name/ne/netbeans/package.nix

diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
deleted file mode 100644
index df5fbc3fcae3..000000000000
--- a/pkgs/applications/editors/netbeans/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, which, unzip, libicns, imagemagick
-, jdk, perl
-}:
-
-let
-  version = "22";
-  desktopItem = makeDesktopItem {
-    name = "netbeans";
-    exec = "netbeans";
-    comment = "Integrated Development Environment";
-    desktopName = "Apache NetBeans IDE";
-    genericName = "Integrated Development Environment";
-    categories = [ "Development" ];
-    icon = "netbeans";
-  };
-in
-stdenv.mkDerivation {
-  pname = "netbeans";
-  inherit version;
-  src = fetchurl {
-    url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
-    hash = "sha256-uuzC2iiTSn3czWod3aBbNh8mVM5bCvmjKUl0ptNdm3M=";
-  };
-
-  buildCommand = ''
-    # Unpack and perform some path patching.
-    unzip $src
-    patchShebangs .
-
-    rm netbeans/bin/*.exe
-
-    # Copy to installation directory and create a wrapper capable of starting
-    # it.
-    mkdir -pv $out/bin
-    cp -a netbeans $out
-    makeWrapper $out/netbeans/bin/netbeans $out/bin/netbeans \
-      --prefix PATH : ${lib.makeBinPath [ jdk which ]} \
-      --prefix JAVA_HOME : ${jdk.home} \
-      --add-flags "--jdkhome ${jdk.home} \
-      -J-Dawt.useSystemAAFontSettings=on -J-Dswing.aatext=true"
-
-    # Extract pngs from the Apple icon image and create
-    # the missing ones from the 1024x1024 image.
-    icns2png --extract $out/netbeans/nb/netbeans.icns
-    for size in 16 24 32 48 64 128 256 512 1024; do
-      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
-      if [ -e netbeans_"$size"x"$size"x32.png ]
-      then
-        mv netbeans_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
-      else
-        convert -resize "$size"x"$size" netbeans_1024x1024x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
-      fi
-    done;
-
-    # Create desktop item, so we can pick it from the KDE/GNOME menu
-    mkdir -pv $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
-  '';
-
-  nativeBuildInputs = [ makeWrapper unzip ];
-  buildInputs = [ perl libicns imagemagick ];
-
-  meta = {
-    description = "Integrated development environment for Java, C, C++ and PHP";
-    homepage = "https://netbeans.apache.org/";
-    license = lib.licenses.asl20;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    maintainers = with lib.maintainers; [ sander rszibele kashw2 ];
-    platforms = lib.platforms.unix;
-    mainProgram = "netbeans";
-  };
-}
diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
new file mode 100644
index 000000000000..cfd9e0ae7d46
--- /dev/null
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -0,0 +1,75 @@
+{ lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, which, unzip, libicns, imagemagick
+, jdk17, perl
+}:
+
+let
+  version = "22";
+  desktopItem = makeDesktopItem {
+    name = "netbeans";
+    exec = "netbeans";
+    comment = "Integrated Development Environment";
+    desktopName = "Apache NetBeans IDE";
+    genericName = "Integrated Development Environment";
+    categories = [ "Development" ];
+    icon = "netbeans";
+  };
+in
+stdenv.mkDerivation {
+  pname = "netbeans";
+  inherit version;
+  src = fetchurl {
+    url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
+    hash = "sha256-uuzC2iiTSn3czWod3aBbNh8mVM5bCvmjKUl0ptNdm3M=";
+  };
+
+  buildCommand = ''
+    # Unpack and perform some path patching.
+    unzip $src
+    patchShebangs .
+
+    rm netbeans/bin/*.exe
+
+    # Copy to installation directory and create a wrapper capable of starting
+    # it.
+    mkdir -pv $out/bin
+    cp -a netbeans $out
+    makeWrapper $out/netbeans/bin/netbeans $out/bin/netbeans \
+      --prefix PATH : ${lib.makeBinPath [ jdk17 which ]} \
+      --prefix JAVA_HOME : ${jdk17.home} \
+      --add-flags "--jdkhome ${jdk17.home} \
+      -J-Dawt.useSystemAAFontSettings=on -J-Dswing.aatext=true"
+
+    # Extract pngs from the Apple icon image and create
+    # the missing ones from the 1024x1024 image.
+    icns2png --extract $out/netbeans/nb/netbeans.icns
+    for size in 16 24 32 48 64 128 256 512 1024; do
+      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
+      if [ -e netbeans_"$size"x"$size"x32.png ]
+      then
+        mv netbeans_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
+      else
+        convert -resize "$size"x"$size" netbeans_1024x1024x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
+      fi
+    done;
+
+    # Create desktop item, so we can pick it from the KDE/GNOME menu
+    mkdir -pv $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+  '';
+
+  nativeBuildInputs = [ makeWrapper unzip ];
+  buildInputs = [ perl libicns imagemagick ];
+
+  meta = {
+    description = "Integrated development environment for Java, C, C++ and PHP";
+    homepage = "https://netbeans.apache.org/";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ sander rszibele kashw2 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "netbeans";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f8b3ffc2685..f772af07afc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31836,10 +31836,6 @@ with pkgs;
 
   nanorc = callPackage ../applications/editors/nano/nanorc { };
 
-  netbeans = callPackage ../applications/editors/netbeans {
-    jdk = jdk17;
-  };
-
   netcoredbg = callPackage ../development/tools/misc/netcoredbg { };
 
   ncdu = callPackage ../tools/misc/ncdu {
