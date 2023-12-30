From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] yourkit-java: move to by-name
Date: Sat, 30 Dec 2023 23:21:34 +0000
Message-ID: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/9b6920dedf226a15afd54174711dc5c433ddc1ee
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yourkit-java/forbid-desktop-item-creation | 16 ++++
 pkgs/by-name/yo/yourkit-java/package.nix      | 84 +++++++++++++++++++
 .../tools/yourkit-java/default.nix            | 84 -------------------
 .../yourkit-java/forbid-desktop-item-creation | 16 ----
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 101 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/yo/yourkit-java/forbid-desktop-item-creation
 create mode 100644 pkgs/by-name/yo/yourkit-java/package.nix
 delete mode 100644 pkgs/development/tools/yourkit-java/default.nix
 delete mode 100644 pkgs/development/tools/yourkit-java/forbid-desktop-item-creation

diff --git a/pkgs/by-name/yo/yourkit-java/forbid-desktop-item-creation b/pkgs/by-name/yo/yourkit-java/forbid-desktop-item-creation
new file mode 100644
index 000000000000..df068b97d194
--- /dev/null
+++ b/pkgs/by-name/yo/yourkit-java/forbid-desktop-item-creation
@@ -0,0 +1,16 @@
+CONFIG_DIR=$YS/config
+if [ ! -d $CONFIG_DIR ]; then
+    mkdir -p $CONFIG_DIR
+fi
+
+REGISTRY=$CONFIG_DIR/registry8.xml
+if [ ! -e $REGISTRY ]; then
+    cat >$REGISTRY <<EOF
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<registry8>
+  <desktop-file.created>
+    <boolean value="true"/>
+  </desktop-file.created>
+</registry8>
+EOF
+fi
diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
new file mode 100644
index 000000000000..e2763df5463b
--- /dev/null
+++ b/pkgs/by-name/yo/yourkit-java/package.nix
@@ -0,0 +1,84 @@
+{ fetchzip
+, lib
+, stdenv
+, copyDesktopItems
+, imagemagick
+, makeDesktopItem
+, jre
+}:
+let
+  vPath = v: lib.elemAt (lib.splitString "-" v) 0;
+
+  arch = let inherit (stdenv.targetPlatform) system;
+         in if system == "x86_64-linux" then "x64"
+            else if system == "aarch64=linux" then "arm64"
+            else throw "Unsupported system";
+
+  version = "2023.9-b103";
+
+  desktopItem = makeDesktopItem {
+    name = "YourKit Java Profiler";
+    desktopName = "YourKit Java Profiler " + version;
+    type = "Application";
+    exec = "yourkit-java-profiler %f";
+    icon = "yourkit-java-profiler";
+    categories = [ "Development" "Java" "Profiling" ];
+    terminal = false;
+    startupWMClass = "YourKit Java Profiler";
+  };
+in
+stdenv.mkDerivation rec {
+  inherit version;
+
+  pname = "yourkit-java";
+
+  src = fetchzip {
+    url = "https://download.yourkit.com/yjp/${vPath version}/YourKit-JavaProfiler-${version}-${arch}.zip";
+    hash = "sha256-fJk39cQEU924FViCwTcISIyhiwJEviVeqxLiNQifRis=";
+  };
+
+  nativeBuildInputs = [ copyDesktopItems imagemagick ];
+
+  buildInputs = [ jre ];
+
+  desktopItems = [ desktopItem ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -pr bin lib license.html license-redist.txt probes samples $out
+    cp ${./forbid-desktop-item-creation} $out/bin/forbid-desktop-item-creation
+    for i in attach integrate; do
+        sed -i -e 's|profiler.sh|yourkit-java-profiler|' $out/bin/$i.sh
+    done
+    for i in attach integrate profiler; do
+        mv $out/bin/$i.sh $out/bin/yourkit-java-$i
+    done
+    mkdir -p $out/share/icons
+    convert $out/bin/profiler.ico\[0] \
+            -size 256x256 \
+            $out/share/icons/yourkit-java-profiler.png
+    rm $out/bin/profiler.ico
+    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jre}/bin/java|' \
+        $out/bin/yourkit-java-profiler
+    # Use our desktop item, which will be purged when this package
+    # gets removed
+    sed -i -e "/^YD=/isource $out/bin/forbid-desktop-item-creation\\
+        " \
+        $out/bin/yourkit-java-profiler
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
+    homepage = "https://www.yourkit.com";
+    changelog = "https://www.yourkit.com/changes/";
+    license = licenses.unfree;
+    mainProgram = "yourkit-java-profiler";
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = with maintainers; [ herberteuler ];
+  };
+}
diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
deleted file mode 100644
index e2763df5463b..000000000000
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ fetchzip
-, lib
-, stdenv
-, copyDesktopItems
-, imagemagick
-, makeDesktopItem
-, jre
-}:
-let
-  vPath = v: lib.elemAt (lib.splitString "-" v) 0;
-
-  arch = let inherit (stdenv.targetPlatform) system;
-         in if system == "x86_64-linux" then "x64"
-            else if system == "aarch64=linux" then "arm64"
-            else throw "Unsupported system";
-
-  version = "2023.9-b103";
-
-  desktopItem = makeDesktopItem {
-    name = "YourKit Java Profiler";
-    desktopName = "YourKit Java Profiler " + version;
-    type = "Application";
-    exec = "yourkit-java-profiler %f";
-    icon = "yourkit-java-profiler";
-    categories = [ "Development" "Java" "Profiling" ];
-    terminal = false;
-    startupWMClass = "YourKit Java Profiler";
-  };
-in
-stdenv.mkDerivation rec {
-  inherit version;
-
-  pname = "yourkit-java";
-
-  src = fetchzip {
-    url = "https://download.yourkit.com/yjp/${vPath version}/YourKit-JavaProfiler-${version}-${arch}.zip";
-    hash = "sha256-fJk39cQEU924FViCwTcISIyhiwJEviVeqxLiNQifRis=";
-  };
-
-  nativeBuildInputs = [ copyDesktopItems imagemagick ];
-
-  buildInputs = [ jre ];
-
-  desktopItems = [ desktopItem ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -pr bin lib license.html license-redist.txt probes samples $out
-    cp ${./forbid-desktop-item-creation} $out/bin/forbid-desktop-item-creation
-    for i in attach integrate; do
-        sed -i -e 's|profiler.sh|yourkit-java-profiler|' $out/bin/$i.sh
-    done
-    for i in attach integrate profiler; do
-        mv $out/bin/$i.sh $out/bin/yourkit-java-$i
-    done
-    mkdir -p $out/share/icons
-    convert $out/bin/profiler.ico\[0] \
-            -size 256x256 \
-            $out/share/icons/yourkit-java-profiler.png
-    rm $out/bin/profiler.ico
-    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jre}/bin/java|' \
-        $out/bin/yourkit-java-profiler
-    # Use our desktop item, which will be purged when this package
-    # gets removed
-    sed -i -e "/^YD=/isource $out/bin/forbid-desktop-item-creation\\
-        " \
-        $out/bin/yourkit-java-profiler
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
-    homepage = "https://www.yourkit.com";
-    changelog = "https://www.yourkit.com/changes/";
-    license = licenses.unfree;
-    mainProgram = "yourkit-java-profiler";
-    platforms = platforms.linux;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    maintainers = with maintainers; [ herberteuler ];
-  };
-}
diff --git a/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation b/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
deleted file mode 100644
index df068b97d194..000000000000
--- a/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
+++ /dev/null
@@ -1,16 +0,0 @@
-CONFIG_DIR=$YS/config
-if [ ! -d $CONFIG_DIR ]; then
-    mkdir -p $CONFIG_DIR
-fi
-
-REGISTRY=$CONFIG_DIR/registry8.xml
-if [ ! -e $REGISTRY ]; then
-    cat >$REGISTRY <<EOF
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<registry8>
-  <desktop-file.created>
-    <boolean value="true"/>
-  </desktop-file.created>
-</registry8>
-EOF
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2f78f44448b..9737efae23b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20451,7 +20451,7 @@ with pkgs;
 
   yodl = callPackage ../development/tools/misc/yodl { };
 
-  yourkit-java = callPackage ../development/tools/yourkit-java {
+  yourkit-java = callPackage ../by-name/yo/yourkit-java/package.nix {
     jre = jdk17;
   };
 
