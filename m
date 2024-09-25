From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leiningen: moved to by-name
Date: Wed, 25 Sep 2024 15:21:46 +0000
Message-ID: <344459.patch.09eeb3f9b85f@nixpkgs.nixlore.dev>
In-Reply-To: <344459@nixpkgs.nixlore.dev>
References: <344459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344459/commits/09eeb3f9b85fc33bf6e8ff4abf54517ba14cfa83
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leiningen/package.nix         | 77 +++++++++++++++++++
 .../build-managers/leiningen/default.nix      | 77 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 77 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/le/leiningen/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/leiningen/default.nix

diff --git a/pkgs/by-name/le/leiningen/package.nix b/pkgs/by-name/le/leiningen/package.nix
new file mode 100644
index 000000000000..04b81464ec0a
--- /dev/null
+++ b/pkgs/by-name/le/leiningen/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  coreutils,
+  jdk,
+  rlwrap,
+  gnupg,
+}:
+let
+  pname = "leiningen";
+  version = "2.11.2";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://codeberg.org/leiningen/leiningen/raw/tag/${version}/bin/lein-pkg";
+    hash = "sha256-KKGmJmjF9Ce0E6hnfjdq/6qZXwI7H80G4tTJisHfXz4=";
+  };
+
+  jarsrc = fetchurl {
+    url = "https://codeberg.org/leiningen/leiningen/releases/download/${version}/leiningen-${version}-standalone.jar";
+    hash = "sha256-fTGuI652npJ0OLDNVdFak+faurCf1PwVh3l5Fh4Qh3Q=";
+  };
+
+  JARNAME = "${pname}-${version}-standalone.jar";
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  propagatedBuildInputs = [ jdk ];
+
+  # the jar is not in share/java, because it's a standalone jar and should
+  # never be picked up by set-java-classpath.sh
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp -v $src $out/bin/lein
+    cp -v $jarsrc $out/share/$JARNAME
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    chmod +x $out/bin/lein
+    patchShebangs $out/bin/lein
+    substituteInPlace $out/bin/lein \
+      --replace 'LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar' "LEIN_JAR=$out/share/$JARNAME"
+    wrapProgram $out/bin/lein \
+      --prefix PATH ":" "${
+        lib.makeBinPath [
+          rlwrap
+          coreutils
+        ]
+      }" \
+      --set LEIN_GPG ${gnupg}/bin/gpg \
+      --set JAVA_CMD ${jdk}/bin/java
+
+    runHook postFixup
+  '';
+
+  meta = {
+    homepage = "https://leiningen.org/";
+    description = "Project automation for Clojure";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.epl10;
+    platforms = jdk.meta.platforms;
+    maintainers = with lib.maintainers; [ momeemt ];
+    mainProgram = "lein";
+  };
+}
diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
deleted file mode 100644
index 04b81464ec0a..000000000000
--- a/pkgs/development/tools/build-managers/leiningen/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  coreutils,
-  jdk,
-  rlwrap,
-  gnupg,
-}:
-let
-  pname = "leiningen";
-  version = "2.11.2";
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchurl {
-    url = "https://codeberg.org/leiningen/leiningen/raw/tag/${version}/bin/lein-pkg";
-    hash = "sha256-KKGmJmjF9Ce0E6hnfjdq/6qZXwI7H80G4tTJisHfXz4=";
-  };
-
-  jarsrc = fetchurl {
-    url = "https://codeberg.org/leiningen/leiningen/releases/download/${version}/leiningen-${version}-standalone.jar";
-    hash = "sha256-fTGuI652npJ0OLDNVdFak+faurCf1PwVh3l5Fh4Qh3Q=";
-  };
-
-  JARNAME = "${pname}-${version}-standalone.jar";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-  propagatedBuildInputs = [ jdk ];
-
-  # the jar is not in share/java, because it's a standalone jar and should
-  # never be picked up by set-java-classpath.sh
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-    cp -v $src $out/bin/lein
-    cp -v $jarsrc $out/share/$JARNAME
-
-    runHook postInstall
-  '';
-
-  fixupPhase = ''
-    runHook preFixup
-
-    chmod +x $out/bin/lein
-    patchShebangs $out/bin/lein
-    substituteInPlace $out/bin/lein \
-      --replace 'LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar' "LEIN_JAR=$out/share/$JARNAME"
-    wrapProgram $out/bin/lein \
-      --prefix PATH ":" "${
-        lib.makeBinPath [
-          rlwrap
-          coreutils
-        ]
-      }" \
-      --set LEIN_GPG ${gnupg}/bin/gpg \
-      --set JAVA_CMD ${jdk}/bin/java
-
-    runHook postFixup
-  '';
-
-  meta = {
-    homepage = "https://leiningen.org/";
-    description = "Project automation for Clojure";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.epl10;
-    platforms = jdk.meta.platforms;
-    maintainers = with lib.maintainers; [ momeemt ];
-    mainProgram = "lein";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..d4ea2151d321 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18104,8 +18104,6 @@ with pkgs;
 
   lcov = callPackage ../development/tools/analysis/lcov { };
 
-  leiningen = callPackage ../development/tools/build-managers/leiningen { };
-
   lemon = callPackage ../development/tools/parsing/lemon { };
 
   lenmus = callPackage ../applications/misc/lenmus { };
