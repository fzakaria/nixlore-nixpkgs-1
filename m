From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tuxguitar: 1.5.5 -> 1.6.4; move to pkgs/by-name
Date: Mon, 07 Oct 2024 06:45:54 +0000
Message-ID: <347022.patch.51475bd9d35a@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022/commits/51475bd9d35a0f7b9cb40c7dce573996b0bbe9d7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/music/tuxguitar/default.nix       | 81 -------------------
 pkgs/by-name/tu/tuxguitar/package.nix         | 69 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 69 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/applications/editors/music/tuxguitar/default.nix
 create mode 100644 pkgs/by-name/tu/tuxguitar/package.nix

diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
deleted file mode 100644
index aec5f0999dd9..000000000000
--- a/pkgs/applications/editors/music/tuxguitar/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  swt,
-  jre,
-  makeWrapper,
-  alsa-lib,
-  jack2,
-  fluidsynth,
-  libpulseaudio,
-  nixosTests,
-}:
-
-let
-  metadata =
-    assert stdenv.hostPlatform.system == "i686-linux" || stdenv.hostPlatform.system == "x86_64-linux";
-    if stdenv.hostPlatform.system == "i686-linux" then
-      {
-        arch = "x86";
-        sha256 = "sha256-k4FQrt72VNb5FdYMzxskcVhKlvx8MZelUlLCItxDB7c=";
-      }
-    else
-      {
-        arch = "x86_64";
-        sha256 = "sha256-mj5wVQlY2xFzdulvMdb5Qb5HGwr7RElzIkpOLjaAfGA=";
-      };
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.5";
-  pname = "tuxguitar";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/tuxguitar/tuxguitar-${finalAttrs.version}-linux-${metadata.arch}.tar.gz";
-    sha256 = metadata.sha256;
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r dist lib share $out/
-    cp tuxguitar.sh $out/bin/tuxguitar
-
-    ln -s $out/dist $out/bin/dist
-    ln -s $out/lib $out/bin/lib
-    ln -s $out/share $out/bin/share
-
-    wrapProgram $out/bin/tuxguitar \
-      --set JAVA "${jre}/bin/java" \
-      --prefix LD_LIBRARY_PATH : "$out/lib/:${
-        lib.makeLibraryPath [
-          swt
-          alsa-lib
-          jack2
-          fluidsynth
-          libpulseaudio
-        ]
-      }" \
-      --prefix CLASSPATH : "${swt}/jars/swt.jar:$out/lib/tuxguitar.jar:$out/lib/itext.jar"
-  '';
-
-  passthru.tests = {
-    nixos = nixosTests.tuxguitar;
-  };
-
-  meta = {
-    description = "Multitrack guitar tablature editor";
-    longDescription = ''
-      TuxGuitar is a multitrack guitar tablature editor and player written
-      in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
-    '';
-    homepage = "http://www.tuxguitar.com.ar/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.lgpl2;
-    maintainers = with lib.maintainers; [ ardumont ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
new file mode 100644
index 000000000000..d3399471a75a
--- /dev/null
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  swt,
+  jre,
+  makeWrapper,
+  alsa-lib,
+  jack2,
+  fluidsynth,
+  libpulseaudio,
+  lilv,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.6.4";
+  pname = "tuxguitar";
+
+  src = fetchurl {
+    url = "https://github.com/helge17/tuxguitar/releases/download/${finalAttrs.version}/tuxguitar-${finalAttrs.version}-linux-swt-amd64.tar.gz";
+    hash = "sha256-FD1+7jV69E9AfTczjD6DOGD+pPlscg4o8A9ADBUM9B4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r dist lib share $out/
+    cp tuxguitar.sh $out/bin/tuxguitar
+
+    ln -s $out/dist $out/bin/dist
+    ln -s $out/lib $out/bin/lib
+    ln -s $out/share $out/bin/share
+
+    wrapProgram $out/bin/tuxguitar \
+      --set JAVA "${jre}/bin/java" \
+      --prefix LD_LIBRARY_PATH : "$out/lib/:${
+        lib.makeLibraryPath [
+          swt
+          alsa-lib
+          jack2
+          fluidsynth
+          libpulseaudio
+          lilv
+        ]
+      }" \
+      --prefix CLASSPATH : "${swt}/jars/swt.jar:$out/lib/tuxguitar.jar:$out/lib/itext.jar"
+  '';
+
+  passthru.tests = {
+    nixos = nixosTests.tuxguitar;
+  };
+
+  meta = {
+    description = "Multitrack guitar tablature editor";
+    longDescription = ''
+      TuxGuitar is a multitrack guitar tablature editor and player written
+      in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
+    '';
+    homepage = "http://www.tuxguitar.com.ar/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.lgpl2;
+    maintainers = with lib.maintainers; [ ardumont ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d21ffc081ef..0bd2f1cd14aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33078,11 +33078,6 @@ with pkgs;
 
   tuxedo-rs = callPackage ../os-specific/linux/tuxedo-rs { };
 
-  tuxguitar = callPackage ../applications/editors/music/tuxguitar {
-    jre = jre8;
-    swt = swt_jdk8;
-  };
-
   twmn = libsForQt5.callPackage ../applications/misc/twmn { };
 
   testssl = callPackage ../applications/networking/testssl { };
