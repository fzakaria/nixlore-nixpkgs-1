From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] distrho: move to by-name
Date: Sat, 02 Nov 2024 16:26:30 +0000
Message-ID: <353163.patch.ab28c94a5bdf@nixpkgs.nixlore.dev>
In-Reply-To: <353163@nixpkgs.nixlore.dev>
References: <353163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353163/commits/ab28c94a5bdf7f9d72b910e0c966f036ff55e7e7
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/audio/distrho/default.nix | 98 ---------------------
 pkgs/by-name/di/distrho-ports/package.nix   | 98 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 98 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/audio/distrho/default.nix
 create mode 100644 pkgs/by-name/di/distrho-ports/package.nix

diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
deleted file mode 100644
index 1da0b6ee0d22..000000000000
--- a/pkgs/applications/audio/distrho/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ lib
-, stdenv
-, alsa-lib
-, fetchFromGitHub
-, fftwFloat
-, freetype
-, libGL
-, libX11
-, libXcursor
-, libXext
-, libXrender
-, meson
-, ninja
-, pkg-config
-}:
-
-let rpathLibs = [
-  fftwFloat
-];
-in
-stdenv.mkDerivation rec {
-  pname = "distrho-ports";
-  version = "2021-03-15";
-
-  src = fetchFromGitHub {
-    owner = "DISTRHO";
-    repo = "DISTRHO-Ports";
-    rev = version;
-    sha256 = "00fgqwayd20akww3n2imyqscmyrjyc9jj0ar13k9dhpaxqk2jxbf";
-  };
-
-  nativeBuildInputs = [ pkg-config meson ninja ];
-
-  buildInputs = rpathLibs ++ [
-    alsa-lib
-    freetype
-    libGL
-    libX11
-    libXcursor
-    libXext
-    libXrender
-  ];
-
-  postFixup = ''
-    for file in \
-      $out/lib/lv2/vitalium.lv2/vitalium.so \
-      $out/lib/vst/vitalium.so \
-      $out/lib/vst3/vitalium.vst3/Contents/x86_64-linux/vitalium.so
-    do
-      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $file)" $file
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "http://distrho.sourceforge.net/ports";
-    description = "Linux audio plugins and LV2 ports";
-    longDescription = ''
-      Includes:
-        arctican-function
-        arctican-pilgrim
-        dexed
-        drowaudio-distortion
-        drowaudio-distortionshaper
-        drowaudio-flanger
-        drowaudio-reverb
-        drowaudio-tremolo
-        drumsynth
-        easySSP
-        eqinox
-        HiReSam
-        juce-opl
-        klangfalter
-        LUFSMeter
-        LUFSMeter-Multi
-        luftikus
-        obxd
-        pitchedDelay
-        refine
-        stereosourceseparation
-        swankyamp
-        tal-dub-3
-        tal-filter
-        tal-filter-2
-        tal-noisemaker
-        tal-reverb
-        tal-reverb-2
-        tal-reverb-3
-        tal-vocoder-2
-        temper
-        vex
-        vitalium
-        wolpertinger
-    '';
-    license = with licenses; [ gpl2Only gpl3Only gpl2Plus lgpl2Plus lgpl3Only mit ];
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
new file mode 100644
index 000000000000..1da0b6ee0d22
--- /dev/null
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -0,0 +1,98 @@
+{ lib
+, stdenv
+, alsa-lib
+, fetchFromGitHub
+, fftwFloat
+, freetype
+, libGL
+, libX11
+, libXcursor
+, libXext
+, libXrender
+, meson
+, ninja
+, pkg-config
+}:
+
+let rpathLibs = [
+  fftwFloat
+];
+in
+stdenv.mkDerivation rec {
+  pname = "distrho-ports";
+  version = "2021-03-15";
+
+  src = fetchFromGitHub {
+    owner = "DISTRHO";
+    repo = "DISTRHO-Ports";
+    rev = version;
+    sha256 = "00fgqwayd20akww3n2imyqscmyrjyc9jj0ar13k9dhpaxqk2jxbf";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+
+  buildInputs = rpathLibs ++ [
+    alsa-lib
+    freetype
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXrender
+  ];
+
+  postFixup = ''
+    for file in \
+      $out/lib/lv2/vitalium.lv2/vitalium.so \
+      $out/lib/vst/vitalium.so \
+      $out/lib/vst3/vitalium.vst3/Contents/x86_64-linux/vitalium.so
+    do
+      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $file)" $file
+    done
+  '';
+
+  meta = with lib; {
+    homepage = "http://distrho.sourceforge.net/ports";
+    description = "Linux audio plugins and LV2 ports";
+    longDescription = ''
+      Includes:
+        arctican-function
+        arctican-pilgrim
+        dexed
+        drowaudio-distortion
+        drowaudio-distortionshaper
+        drowaudio-flanger
+        drowaudio-reverb
+        drowaudio-tremolo
+        drumsynth
+        easySSP
+        eqinox
+        HiReSam
+        juce-opl
+        klangfalter
+        LUFSMeter
+        LUFSMeter-Multi
+        luftikus
+        obxd
+        pitchedDelay
+        refine
+        stereosourceseparation
+        swankyamp
+        tal-dub-3
+        tal-filter
+        tal-filter-2
+        tal-noisemaker
+        tal-reverb
+        tal-reverb-2
+        tal-reverb-3
+        tal-vocoder-2
+        temper
+        vex
+        vitalium
+        wolpertinger
+    '';
+    license = with licenses; [ gpl2Only gpl3Only gpl2Plus lgpl2Plus lgpl3Only mit ];
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c64bfa6a756a..d2c274e980ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28582,8 +28582,6 @@ with pkgs;
 
   dirt = callPackage ../applications/audio/dirt { };
 
-  distrho = callPackage ../applications/audio/distrho { };
-
   dit = callPackage ../applications/editors/dit { };
 
   djvulibre = callPackage ../applications/misc/djvulibre { };
