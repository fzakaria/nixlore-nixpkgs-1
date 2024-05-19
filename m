From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 13:00:43 +0000
Message-ID: <312887.patch.b07af52964f4@nixpkgs.nixlore.dev>
In-Reply-To: <312887@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887/commits/b07af52964f42be9b7a1dab4348f1f8f168d72fa
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/java.nix                     |  2 ++
 pkgs/by-name/ho/hookLibJvm/hook.sh                  | 13 +++++++++++++
 pkgs/by-name/ho/hookLibJvm/package.nix              |  1 +
 .../compilers/adoptopenjdk-bin/jdk-darwin-base.nix  |  7 +++++++
 .../compilers/adoptopenjdk-bin/jdk-linux-base.nix   |  7 ++++++-
 pkgs/development/compilers/openjdk/21.nix           |  7 ++++++-
 pkgs/development/compilers/openjdk/22.nix           |  7 ++++++-
 7 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ho/hookLibJvm/hook.sh
 create mode 100644 pkgs/by-name/ho/hookLibJvm/package.nix

diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
index 784add809682..03744dae49ff 100644
--- a/nixos/modules/programs/java.nix
+++ b/nixos/modules/programs/java.nix
@@ -61,6 +61,8 @@ in
       };
     };
 
+    environment.pathsToLink = [ "/lib/jvm" ];
+
     environment.systemPackages = [ cfg.package ];
 
     environment.shellInit = ''
diff --git a/pkgs/by-name/ho/hookLibJvm/hook.sh b/pkgs/by-name/ho/hookLibJvm/hook.sh
new file mode 100644
index 000000000000..f3ac0209f66b
--- /dev/null
+++ b/pkgs/by-name/ho/hookLibJvm/hook.sh
@@ -0,0 +1,13 @@
+# shellcheck shell=bash
+
+postInstallHooks+=(libJvm)
+
+libJvm() {
+    if [ "${dontLibJvm-}" = 1 ]; then return; fi
+
+    if [ ! -d "${!outputBin:?}" ]; then return; fi
+
+    base="/lib/jvm"
+    mkdir -p "${!outputBin:?}${base}"
+    ln -fs "${!outputBin:?}" "${!outputBin:?}${base}/${name}"
+}
diff --git a/pkgs/by-name/ho/hookLibJvm/package.nix b/pkgs/by-name/ho/hookLibJvm/package.nix
new file mode 100644
index 000000000000..2c3e38ce3fde
--- /dev/null
+++ b/pkgs/by-name/ho/hookLibJvm/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "hook-lib-jvm"; } ./hook.sh
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
index 68d33b657c68..18b374cc6eb1 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
@@ -4,6 +4,7 @@
 , lib, stdenv
 , fetchurl
 , setJavaClassPath
+, hookLibJvm
 }:
 
 assert (stdenv.isDarwin && stdenv.isx86_64);
@@ -19,10 +20,14 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
     inherit (sourcePerArch.${cpuName}) url sha256;
   };
 
+  nativeBuildInputs = [ hookLibJvm ];
+
   # See: https://github.com/NixOS/patchelf/issues/10
   dontStrip = 1;
 
   installPhase = ''
+    runHook preInstall
+
     cd ..
 
     mv $sourceRoot $out
@@ -47,6 +52,8 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
     cat <<EOF >> $out/nix-support/setup-hook
     if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
     EOF
+
+    runHook postInstall
   '';
 
   # FIXME: use multiple outputs or return actual JRE package
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index 712efc2f6e4b..23a4a11892b9 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -20,6 +20,7 @@
 , cairo
 , glib
 , gtk3
+, hookLibJvm
 }:
 
 let
@@ -56,12 +57,14 @@ let result = stdenv.mkDerivation rec {
     zlib
   ] ++ lib.optional stdenv.isAarch32 libffi;
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper hookLibJvm ];
 
   # See: https://github.com/NixOS/patchelf/issues/10
   dontStrip = 1;
 
   installPhase = ''
+    runHook preInstall
+
     cd ..
 
     mv $sourceRoot $out
@@ -98,6 +101,8 @@ let result = stdenv.mkDerivation rec {
         wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
       fi
     done
+
+    runHook postInstall
   '';
 
   preFixup = ''
diff --git a/pkgs/development/compilers/openjdk/21.nix b/pkgs/development/compilers/openjdk/21.nix
index 623ac281acf7..bab119d12118 100644
--- a/pkgs/development/compilers/openjdk/21.nix
+++ b/pkgs/development/compilers/openjdk/21.nix
@@ -4,6 +4,7 @@
 , libXi, libXinerama, libXcursor, libXrandr, fontconfig, openjdk21-bootstrap
 , ensureNewerSourcesForZipFilesHook
 , setJavaClassPath
+, hookLibJvm
 # TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
 # which should be fixable, this is a no-rebuild workaround for GHC.
 , headless ? stdenv.targetPlatform.isGhcjs
@@ -32,7 +33,7 @@ let
       hash = "sha256-fA8nRWBuTL87S8mwapmNfCPPQoI2aKHjbHJ6PDN3khs=";
     };
 
-    nativeBuildInputs = [ pkg-config autoconf unzip ensureNewerSourcesForZipFilesHook ];
+    nativeBuildInputs = [ pkg-config autoconf unzip ensureNewerSourcesForZipFilesHook hookLibJvm ];
     buildInputs = [
       cpio file which zip perl zlib cups freetype alsa-lib libjpeg giflib
       libpng zlib lcms2 libX11 libICE libXrender libXext libXtst libXt libXtst
@@ -114,6 +115,8 @@ let
     buildFlags = [ "images" ];
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/lib
 
       mv build/*/images/jdk $out/lib/openjdk
@@ -139,6 +142,8 @@ let
       ''}
 
       ln -s $out/lib/openjdk/bin $out/bin
+
+      runHook postInstall
     '';
 
     preFixup = ''
diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
index bef62b6755a2..9c80e9e87ca0 100644
--- a/pkgs/development/compilers/openjdk/22.nix
+++ b/pkgs/development/compilers/openjdk/22.nix
@@ -34,6 +34,7 @@
 , openjdk22-bootstrap
 , ensureNewerSourcesForZipFilesHook
 , setJavaClassPath
+, hookLibJvm
   # TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
   # which should be fixable, this is a no-rebuild workaround for GHC.
 , headless ? stdenv.targetPlatform.isGhcjs
@@ -67,7 +68,7 @@ let
       hash = "sha256-itjvIedPwJl/l3a2gIVpNMs1zkbrjioVqbCj1Z1nCJE=";
     };
 
-    nativeBuildInputs = [ pkg-config autoconf unzip ensureNewerSourcesForZipFilesHook ];
+    nativeBuildInputs = [ pkg-config autoconf unzip ensureNewerSourcesForZipFilesHook hookLibJvm ];
     buildInputs = [
       cpio
       file
@@ -185,6 +186,8 @@ let
     buildFlags = [ "images" ];
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/lib
 
       mv build/*/images/jdk $out/lib/openjdk
@@ -210,6 +213,8 @@ let
       ''}
 
       ln -s $out/lib/openjdk/bin $out/bin
+
+      runHook postInstall
     '';
 
     preFixup = ''
