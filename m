From: "Jens Binkert" <ce2ca564-cdcd-41b1-b015-6d19edf15a71@8shield.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediathekview: build from source
Date: Tue, 23 Apr 2024 13:52:59 +0000
Message-ID: <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
In-Reply-To: <306292@nixpkgs.nixlore.dev>
References: <306292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292/commits/866e047b0b6bf3f8c79e36827419af6095ff293a
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mediathekview/default.nix           | 101 +++++++++++++-----
 .../mediathekview/pom-remove-javafx.patch     |  76 +++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 153 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/applications/video/mediathekview/pom-remove-javafx.patch

diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 6db16f1aec06..2721ac2a0911 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -1,49 +1,96 @@
-{ lib, stdenv, fetchurl, makeWrapper, libglvnd, libnotify, jre, zip }:
-
-stdenv.mkDerivation rec {
-  version = "14.0.0";
+{ lib, stdenv, fetchFromGitHub
+, makeShellWrapper, makeDesktopItem, copyDesktopItems, wrapGAppsHook
+, maven, jdk
+, libglvnd, libnotify, libXxf86vm
+}:
+let
+  mavenJdk = maven.override {
+    inherit jdk;
+  };
+in
+mavenJdk.buildMavenPackage rec {
   pname = "mediathekview";
-  src = fetchurl {
-    url = "https://download.mediathekview.de/stabil/MediathekView-${version}-linux.tar.gz";
-    sha256 = "sha256-vr0yqKVRodtXalHEIsm5gdEp9wPU9U5nnYhMk7IiPF4=";
+  version = "14.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mediathekview";
+    repo = "MediathekView";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wVISldd5kixrCVatqI+ZUamh23Kul1QaTk+TDk55NMI=";
   };
 
+  mvnParameters = toString [
+    "-Dorg.slf4j.simpleLogger.log.org.apache.maven.cli.transfer.Slf4jMavenTransferListener=warn"
+    "-Dmaven.test.skip=true"
+    {
+      x86_64-linux = "-Plinux_64bit";
+      aarch64-linux = "-Plinux_arm_64bit,!linux_64bit";
+    }.${stdenv.hostPlatform.system}
+  ];
 
-  nativeBuildInputs = [ makeWrapper zip ];
+  patches = [
+    # makes the mvnHash platform-independent
+    ./pom-remove-javafx.patch
+  ];
 
-  installPhase =
-  let
-    libraryPath = lib.strings.makeLibraryPath [ libglvnd libnotify ];
-  in
-  ''
-    runHook preInstall
+  mvnHash = "sha256-bXTrVGdjWWCi3pck9o8z6+Q7S2o3fH7R2jXu+gJ6Vzk=";
 
-    mkdir -p $out/{bin,lib}
+  nativeBuildInputs = [
+    wrapGAppsHook
+    copyDesktopItems
+    makeShellWrapper
+  ];
+
+  preBuild = ''
+    VERSION=${version}
+  '';
 
-    install -m644 MediathekView.jar $out/lib
+  installPhase = ''
+    runHook preInstall
 
-    makeWrapper ${jre}/bin/java $out/bin/mediathek \
-      --add-flags "-jar $out/lib/MediathekView.jar" \
-      --suffix LD_LIBRARY_PATH : "${libraryPath}"
+    mkdir -p $out/{bin,lib}
+    mkdir -p $out/share/icons/hicolor/512x512/apps
 
-    makeWrapper ${jre}/bin/java $out/bin/MediathekView \
-      --add-flags "-jar $out/lib/MediathekView.jar" \
-      --suffix LD_LIBRARY_PATH : "${libraryPath}"
+    install -m644 /build/source/target/MediathekView.jar $out/lib
+    cp ${src}/res/MediathekView.svg $out/share/icons/hicolor/512x512/apps/de.mediathekview.MediathekView.svg
 
-    makeWrapper ${jre}/bin/java $out/bin/MediathekView_ipv4 \
-      --add-flags "-Djava.net.preferIPv4Stack=true -jar $out/lib/MediathekView.jar" \
-      --suffix LD_LIBRARY_PATH : "${libraryPath}"
+    makeShellWrapper ${jdk}/bin/java $out/bin/MediathekView \
+      --add-flags "--enable-preview" \
+      --add-flags "-Dfile.encoding=UTF-8" \
+      --add-flags "-XX:+UseShenandoahGC" \
+      --add-flags "-XX:ShenandoahGCHeuristics=compact" \
+      --add-flags "-XX:+UseStringDeduplication" \
+      --add-flags "-XX:MaxRAMPercentage=50.0" \
+      --add-flags "--add-opens=javafx.base/com.sun.javafx.event=ALL-UNNAMED" \
+      --add-flags "--add-opens=java.desktop/sun.awt.X11=ALL-UNNAMED" \
+      --add-flags "-DexternalUpdateCheck" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libnotify libXxf86vm libglvnd ]}" \
+      --add-flags "-jar $out/lib/MediathekView.jar"
 
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "de.mediathekview.MediathekView.desktop";
+      desktopName = "MediathekView";
+      exec = "MediathekView";
+      icon = "de.mediathekview.MediathekView";
+      comment = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
+      categories = [ "AudioVideo" "Player" ];
+    })
+  ];
+
   meta = with lib; {
     description = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
     homepage = "https://mediathekview.de/";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
     mainProgram = "mediathek";
     maintainers = with maintainers; [ moredread ];
-    platforms = platforms.all;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode # deps
+    ];
   };
 }
diff --git a/pkgs/applications/video/mediathekview/pom-remove-javafx.patch b/pkgs/applications/video/mediathekview/pom-remove-javafx.patch
new file mode 100644
index 000000000000..4e63d943f453
--- /dev/null
+++ b/pkgs/applications/video/mediathekview/pom-remove-javafx.patch
@@ -0,0 +1,76 @@
+--- a/pom.xml	2024-04-23 14:53:48.739849731 +0200
++++ b/pom.xml	2024-04-29 22:36:46.090675157 +0200
+@@ -859,36 +859,6 @@
+                 <install4j.platform>linux</install4j.platform>
+             </properties>
+             <dependencies>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-base</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-controls</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-swing</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-fxml</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-graphics</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+             </dependencies>
+             <build>
+                 <plugins>
+@@ -938,36 +908,6 @@
+                 <install4j.platform>arm</install4j.platform>
+             </properties>
+             <dependencies>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-base</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-controls</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-swing</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-fxml</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+-                <dependency>
+-                    <groupId>org.openjfx</groupId>
+-                    <artifactId>javafx-graphics</artifactId>
+-                    <version>${javafx.version}</version>
+-                    <classifier>${javafx.platform}</classifier>
+-                </dependency>
+             </dependencies>
+             <build>
+                 <plugins>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5fd7bf1f458..47483a2bd76d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32897,7 +32897,9 @@ with pkgs;
   mediaelch-qt5 = libsForQt5.callPackage ../applications/misc/mediaelch { };
   mediaelch-qt6 = qt6Packages.callPackage ../applications/misc/mediaelch { };
 
-  mediathekview = callPackage ../applications/video/mediathekview { jre = temurin-bin-20; };
+  mediathekview = callPackage ../applications/video/mediathekview {
+    jdk = jdk20.override { enableJavaFX = true; };
+  };
 
   meteo = callPackage ../applications/networking/weather/meteo { };
 
