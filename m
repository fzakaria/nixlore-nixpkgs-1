From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxguitar: 1.5.5 -> 1.6.3
Date: Mon, 22 Jul 2024 11:25:14 +0000
Message-ID: <329133.patch.8f9dbd094b32@nixpkgs.nixlore.dev>
In-Reply-To: <329133@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133/commits/8f9dbd094b32c667c0d51c7850b8794ffdbe9803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/music/tuxguitar/default.nix       | 66 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  5 +-
 2 files changed, 42 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
index a602de8a37b7..097be065950d 100644
--- a/pkgs/applications/editors/music/tuxguitar/default.nix
+++ b/pkgs/applications/editors/music/tuxguitar/default.nix
@@ -1,34 +1,50 @@
-{ lib, stdenv, fetchurl, swt, jre, makeWrapper, alsa-lib, jack2, fluidsynth, libpulseaudio, nixosTests }:
-
-let metadata = assert stdenv.hostPlatform.system == "i686-linux" || stdenv.hostPlatform.system == "x86_64-linux";
-  if stdenv.hostPlatform.system == "i686-linux" then
-    { arch = "x86"; sha256 = "sha256-k4FQrt72VNb5FdYMzxskcVhKlvx8MZelUlLCItxDB7c="; }
-  else
-    { arch = "x86_64"; sha256 = "sha256-mj5wVQlY2xFzdulvMdb5Qb5HGwr7RElzIkpOLjaAfGA="; };
-in stdenv.mkDerivation rec {
-  version = "1.5.5";
+{ autoPatchelfHook,
+  alsa-lib,
+  fetchurl,
+  fluidsynth,
+  jack2,
+  jre,
+  lib,
+  lilv,
+  makeWrapper,
+  nixosTests,
+  qt5,
+  stdenvNoCC,
+  suil,
+}:
+
+stdenvNoCC.mkDerivation rec {
   pname = "tuxguitar";
+  version = "1.6.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}-linux-${metadata.arch}.tar.gz";
-    sha256 = metadata.sha256;
+    url = "https://github.com/helge17/tuxguitar/releases/download/${version}/tuxguitar-${version}-linux-swt-amd64.tar.gz";
+    hash = "sha256-eO2U6FFTOz2sR/ZN2Amui2DsWMGcfFkFJ3Lhgzyr6aM=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fluidsynth
+    jack2
+    lilv
+    qt5.qtbase
+    suil
+  ];
+
+  dontWrapQtApps = true;
 
   installPhase = ''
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
-      --prefix LD_LIBRARY_PATH : "$out/lib/:${lib.makeLibraryPath [ swt alsa-lib jack2 fluidsynth libpulseaudio ]}" \
-      --prefix CLASSPATH : "${swt}/jars/swt.jar:$out/lib/tuxguitar.jar:$out/lib/itext.jar"
+    mkdir -p $out/bin $out/share/tuxguitar
+
+    cp -r * $out/share/tuxguitar
+
+    makeWrapper $out/share/tuxguitar/tuxguitar.sh $out/bin/tuxguitar \
+      --prefix PATH : ${lib.makeBinPath [ jre ]}
   '';
 
   passthru.tests = { inherit (nixosTests) tuxguitar; };
@@ -39,7 +55,7 @@ in stdenv.mkDerivation rec {
       TuxGuitar is a multitrack guitar tablature editor and player written
       in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
     '';
-    homepage = "http://www.tuxguitar.com.ar/";
+    homepage = "https://github.com/helge17/tuxguitar";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.lgpl2;
     maintainers = [ maintainers.ardumont ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec449d917a51..68449d817db5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33022,10 +33022,7 @@ with pkgs;
 
   tuxedo-rs = callPackage ../os-specific/linux/tuxedo-rs { };
 
-  tuxguitar = callPackage ../applications/editors/music/tuxguitar {
-    jre = jre8;
-    swt = swt_jdk8;
-  };
+  tuxguitar = callPackage ../applications/editors/music/tuxguitar { };
 
   twmn = libsForQt5.callPackage ../applications/misc/twmn { };
 
