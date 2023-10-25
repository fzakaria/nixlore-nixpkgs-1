From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] crossfire-gridarta: init at 2025-03
Date: Wed, 25 Oct 2023 01:30:45 +0000
Message-ID: <263261.patch.0ed5dec69fd5@nixpkgs.nixlore.dev>
In-Reply-To: <263261@nixpkgs.nixlore.dev>
References: <263261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263261/commits/0ed5dec69fd5a9a8c03a8d36e0d6f35117263e94
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the editor for Crossfire map and archetype data. A patch is applied to
build under gradle8, since gradle5 is no longer in nixpkgs.
---
 .../crossfire-gridarta/gridarta-gradle8.patch | 94 +++++++++++++++++++
 .../by-name/cr/crossfire-gridarta/package.nix | 45 +++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/cr/crossfire-gridarta/gridarta-gradle8.patch
 create mode 100644 pkgs/by-name/cr/crossfire-gridarta/package.nix

diff --git a/pkgs/by-name/cr/crossfire-gridarta/gridarta-gradle8.patch b/pkgs/by-name/cr/crossfire-gridarta/gridarta-gradle8.patch
new file mode 100644
index 000000000000..44d3b2b35483
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-gridarta/gridarta-gradle8.patch
@@ -0,0 +1,94 @@
+From ac157ff74befe799185b521861afb398849059eb Mon Sep 17 00:00:00 2001
+From: Rebecca Kelly <bk@ancilla.ca>
+Date: Sat, 19 Apr 2025 10:21:29 -0400
+Subject: [PATCH] Updates for Gradle 5 -> 8
+
+---
+ build.gradle               | 4 ++++
+ src/atrinik/build.gradle   | 4 ++--
+ src/crossfire/build.gradle | 5 +++--
+ src/daimonin/build.gradle  | 4 ++--
+ 4 files changed, 11 insertions(+), 6 deletions(-)
+
+diff --git a/build.gradle b/build.gradle
+index c12d39555..b663f645a 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -28,6 +28,10 @@ allprojects {
+     repositories {
+         maven {
+             url "$rootDir/repo"
++            metadataSources {
++              mavenPom()
++              artifact()
++            }
+         }
+     }
+ }
+diff --git a/src/atrinik/build.gradle b/src/atrinik/build.gradle
+index 866597237..6b2249ef3 100644
+--- a/src/atrinik/build.gradle
++++ b/src/atrinik/build.gradle
+@@ -69,14 +69,14 @@ task configureCreateEditorJar {
+ task createEditorJar(type: Jar, dependsOn: assemble) {
+     description = 'Creates the AtrinikEditor.jar archive.'
+     dependsOn configureCreateEditorJar
+-    baseName = applicationName
++    archiveBaseName = applicationName
+     manifest.attributes 'Main-Class': mainClassName
+     manifest.attributes 'SplashScreen-Image': 'icons/CFIntro.gif'
+     from sourceSets.main.output
+     licenseFiles().each {
+         from it
+     }
+-    inputs.files configurations.runtime
++    inputs.files configurations.runtimeClasspath
+ }
+
+ task preparePublish {
+diff --git a/src/crossfire/build.gradle b/src/crossfire/build.gradle
+index 64075aee9..c465cc4e2 100644
+--- a/src/crossfire/build.gradle
++++ b/src/crossfire/build.gradle
+@@ -69,14 +69,15 @@ task configureCreateEditorJar {
+ task createEditorJar(type: Jar, dependsOn: assemble) {
+     description = 'Creates the CrossfireEditor.jar archive.'
+     dependsOn configureCreateEditorJar
+-    baseName = applicationName
++    archiveBaseName = applicationName
+     manifest.attributes 'Main-Class': mainClassName
+     manifest.attributes 'SplashScreen-Image': 'icons/CFIntro.gif'
+     from sourceSets.main.output
+     licenseFiles().each {
+         from it
+     }
+-    inputs.files configurations.runtime
++    inputs.files configurations.runtimeClasspath
++    duplicatesStrategy = DuplicatesStrategy.EXCLUDE
+ }
+
+ task preparePublish {
+diff --git a/src/daimonin/build.gradle b/src/daimonin/build.gradle
+index f825896fe..153e83209 100644
+--- a/src/daimonin/build.gradle
++++ b/src/daimonin/build.gradle
+@@ -69,14 +69,14 @@ task configureCreateEditorJar {
+ task createEditorJar(type: Jar, dependsOn: assemble) {
+     description = 'Creates the DaimoninEditor.jar archive.'
+     dependsOn configureCreateEditorJar
+-    baseName = applicationName
++    archiveBaseName = applicationName
+     manifest.attributes 'Main-Class': mainClassName
+     manifest.attributes 'SplashScreen-Image': 'icons/CFIntro.gif'
+     from sourceSets.main.output
+     licenseFiles().each {
+         from it
+     }
+-    inputs.files configurations.runtime
++    inputs.files configurations.runtimeClasspath
+ }
+
+ task preparePublish {
+--
+2.47.2
+
diff --git a/pkgs/by-name/cr/crossfire-gridarta/package.nix b/pkgs/by-name/cr/crossfire-gridarta/package.nix
new file mode 100644
index 000000000000..110157709340
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-gridarta/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  jre,
+  gradle,
+}:
+
+stdenv.mkDerivation rec {
+  name = "crossfire-gridarta";
+  version = "2025-03";
+
+  src = builtins.fetchGit {
+    url = "https://git.code.sf.net/p/gridarta/gridarta";
+    rev = "e4aad7e53c596e87b91f850aac8fea8dfa17ff71";
+    submodules = true;
+    shallow = true;
+  };
+
+  nativeBuildInputs = [ jre gradle makeWrapper ];
+
+  patches = [ ./gridarta-gradle8.patch ];
+
+  buildPhase = ''
+    gradle :src:crossfire:createEditorJar
+  '';
+
+  installPhase = ''
+    mkdir -pv $out/share/java $out/bin
+    cp src/crossfire/build/libs/CrossfireEditor.jar $out/share/java/
+
+    makeWrapper ${jre}/bin/java $out/bin/crossfire-gridarta \
+      --add-flags "-jar $out/share/java/CrossfireEditor.jar" \
+      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=on' \
+      --set _JAVA_AWT_WM_NONREPARENTING 1
+  '';
+
+  meta = with lib; {
+    description = "Map and archetype editor for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ed5c45486bd..51e57404e3e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17240,6 +17240,7 @@ with pkgs;
 
   crossfire-arch = callPackage ../by-name/cr/crossfire-arch/package.nix { };
   crossfire-client = callPackage ../by-name/cr/crossfire-client/package.nix { };
+  crossfire-gridarta = callPackage ../by-name/cr/crossfire-gridarta/package.nix { };
   crossfire-jxclient = callPackage ../by-name/cr/crossfire-jxclient/package.nix { };
   crossfire-maps = callPackage ../by-name/cr/crossfire-maps/package.nix { };
   crossfire-server = callPackage ../by-name/cr/crossfire-server/package.nix { };
