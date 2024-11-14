From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bluej: move to pkgs/by-name
Date: Thu, 14 Nov 2024 21:58:56 +0000
Message-ID: <356009.patch.780c0bbdeaed@nixpkgs.nixlore.dev>
In-Reply-To: <356009@nixpkgs.nixlore.dev>
References: <356009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356009/commits/780c0bbdeaedec7976ccdd73083f57d174dc3e73
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/bluej/default.nix | 48 -------------------
 pkgs/by-name/bl/bluej/package.nix           | 53 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  7 ---
 3 files changed, 53 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/editors/bluej/default.nix
 create mode 100644 pkgs/by-name/bl/bluej/package.nix

diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
deleted file mode 100644
index 802bc15fc583..000000000000
--- a/pkgs/applications/editors/bluej/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, stdenv, fetchurl, openjdk, glib, dpkg, wrapGAppsHook3 }:
-
-stdenv.mkDerivation rec {
-  pname = "bluej";
-  version = "5.2.0";
-
-  src = fetchurl {
-    # We use the deb here. First instinct might be to go for the "generic" JAR
-    # download, but that is actually a graphical installer that is much harder
-    # to unpack than the deb.
-    url = "https://www.bluej.org/download/files/BlueJ-linux-${builtins.replaceStrings ["."] [""] version}.deb";
-    sha256 = "sha256-sOT86opMa9ytxJlfURIsD06HiP+j+oz3lQ0DqmLV1wE=";
-  };
-
-  nativeBuildInputs = [ dpkg wrapGAppsHook3 ];
-  buildInputs = [ glib ];
-
-  dontWrapGApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r usr/* $out
-
-    rm -r $out/share/bluej/jdk
-    rm -r $out/share/bluej/javafx
-    rm -r $out/share/bluej/javafx-*.jar
-
-    makeWrapper ${openjdk}/bin/java $out/bin/bluej \
-      "''${gappsWrapperArgs[@]}" \
-      --add-flags "-Dawt.useSystemAAFontSettings=on -Xmx512M \
-                   --add-opens javafx.graphics/com.sun.glass.ui=ALL-UNNAMED \
-                   -cp $out/share/bluej/boot.jar bluej.Boot"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Simple integrated development environment for Java";
-    homepage = "https://www.bluej.org/";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.gpl2ClasspathPlus;
-    mainProgram = "bluej";
-    maintainers = with maintainers; [ chvp ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
new file mode 100644
index 000000000000..0f7d43717e23
--- /dev/null
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -0,0 +1,53 @@
+{ lib, stdenv, fetchurl, openjdk17, openjfx17, glib, dpkg, wrapGAppsHook3 }:
+let
+  openjdk = openjdk17.override {
+      enableJavaFX = true;
+      openjfx_jdk = openjfx17.override { withWebKit = true; };
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "bluej";
+  version = "5.2.0";
+
+  src = fetchurl {
+    # We use the deb here. First instinct might be to go for the "generic" JAR
+    # download, but that is actually a graphical installer that is much harder
+    # to unpack than the deb.
+    url = "https://www.bluej.org/download/files/BlueJ-linux-${builtins.replaceStrings ["."] [""] version}.deb";
+    sha256 = "sha256-sOT86opMa9ytxJlfURIsD06HiP+j+oz3lQ0DqmLV1wE=";
+  };
+
+  nativeBuildInputs = [ dpkg wrapGAppsHook3 ];
+  buildInputs = [ glib ];
+
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out
+
+    rm -r $out/share/bluej/jdk
+    rm -r $out/share/bluej/javafx
+    rm -r $out/share/bluej/javafx-*.jar
+
+    makeWrapper ${openjdk}/bin/java $out/bin/bluej \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "-Dawt.useSystemAAFontSettings=on -Xmx512M \
+                   --add-opens javafx.graphics/com.sun.glass.ui=ALL-UNNAMED \
+                   -cp $out/share/bluej/boot.jar bluej.Boot"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Simple integrated development environment for Java";
+    homepage = "https://www.bluej.org/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.gpl2ClasspathPlus;
+    mainProgram = "bluej";
+    maintainers = with maintainers; [ chvp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89a2923133ad..db4cc3be9740 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13596,13 +13596,6 @@ with pkgs;
     gtk = gtk3;
   };
 
-  bluej = callPackage ../applications/editors/bluej {
-    openjdk = openjdk17.override {
-      enableJavaFX = true;
-      openjfx_jdk = openjfx17.override { withWebKit = true; };
-    };
-  };
-
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans { };
 
   bottles = callPackage ../applications/misc/bottles/fhsenv.nix { };
