From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] helm: move to by-name
Date: Tue, 22 Oct 2024 10:31:30 +0000
Message-ID: <350450.patch.e70cc55de82c@nixpkgs.nixlore.dev>
In-Reply-To: <350450@nixpkgs.nixlore.dev>
References: <350450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350450/commits/e70cc55de82c0550a59346a19871fd6ae2a95b7e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/helm/default.nix | 75 ------------------------
 pkgs/by-name/he/helm/package.nix         | 75 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/audio/helm/default.nix
 create mode 100644 pkgs/by-name/he/helm/package.nix

diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
deleted file mode 100644
index b6331fd21392..000000000000
--- a/pkgs/applications/audio/helm/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, fetchpatch
-, xorg
-, freetype
-, alsa-lib
-, curl
-, libjack2
-, lv2
-, pkg-config
-, libGLU
-, libGL
-}:
-
-  stdenv.mkDerivation {
-  version = "0.9.0";
-  pname = "helm";
-
-  src = fetchFromGitHub {
-    owner = "mtytel";
-    repo = "helm";
-    rev = "927d2ed27f71a735c3ff2a1226ce3129d1544e7e";
-    sha256 = "17ys2vvhncx9i3ydg3xwgz1d3gqv4yr5mqi7vr0i0ca6nad6x3d4";
-  };
-
-  buildInputs = [
-    xorg.libX11 xorg.libXcomposite xorg.libXcursor xorg.libXext
-    xorg.libXinerama xorg.libXrender xorg.libXrandr
-    freetype alsa-lib curl libjack2 libGLU libGL lv2
-  ];
-  nativeBuildInputs = [ pkg-config ];
-
-  CXXFLAGS = "-DHAVE_LROUND";
-  enableParallelBuilding = true;
-  makeFlags = [ "DESTDIR=$(out)" ];
-
-  patches = [
-    # gcc9 compatibility https://github.com/mtytel/helm/pull/233
-    (fetchpatch {
-      url = "https://github.com/mtytel/helm/commit/cb611a80bd5a36d31bfc31212ebbf79aa86c6f08.patch";
-      sha256 = "1i2289srcfz17c3zzab6f51aznzdj62kk53l4afr32bkjh9s4ixk";
-    })
-  ];
-
-  prePatch = ''
-    sed -i 's|usr/||g' Makefile
-    sed -i "s|/usr/share/|$out/share/|" src/common/load_save.cpp
-  '';
-
-  meta = with lib; {
-    homepage = "http://tytel.org/helm";
-    description = "Free, cross-platform, polyphonic synthesizer";
-    longDescription = ''
-      A free, cross-platform, polyphonic synthesizer.
-      Features:
-        32 voice polyphony
-        Interactive visual interface
-        Powerful modulation system with live visual feedback
-        Dual oscillators with cross modulation and up to 15 oscillators each
-        Unison and Harmony mode for oscillators
-        Oscillator feedback and saturation for waveshaping
-        12 different waveforms
-        7 filter types with keytracking
-        2 monophonic and 1 polyphonic LFO
-        Step sequencer
-        Lots of modulation sources including polyphonic aftertouch
-        Simple arpeggiator
-        Effects: Formant filter, stutter, delay
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-    mainProgram = "helm";
-  };
-}
diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
new file mode 100644
index 000000000000..b6331fd21392
--- /dev/null
+++ b/pkgs/by-name/he/helm/package.nix
@@ -0,0 +1,75 @@
+{ lib, stdenv
+, fetchFromGitHub
+, fetchpatch
+, xorg
+, freetype
+, alsa-lib
+, curl
+, libjack2
+, lv2
+, pkg-config
+, libGLU
+, libGL
+}:
+
+  stdenv.mkDerivation {
+  version = "0.9.0";
+  pname = "helm";
+
+  src = fetchFromGitHub {
+    owner = "mtytel";
+    repo = "helm";
+    rev = "927d2ed27f71a735c3ff2a1226ce3129d1544e7e";
+    sha256 = "17ys2vvhncx9i3ydg3xwgz1d3gqv4yr5mqi7vr0i0ca6nad6x3d4";
+  };
+
+  buildInputs = [
+    xorg.libX11 xorg.libXcomposite xorg.libXcursor xorg.libXext
+    xorg.libXinerama xorg.libXrender xorg.libXrandr
+    freetype alsa-lib curl libjack2 libGLU libGL lv2
+  ];
+  nativeBuildInputs = [ pkg-config ];
+
+  CXXFLAGS = "-DHAVE_LROUND";
+  enableParallelBuilding = true;
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  patches = [
+    # gcc9 compatibility https://github.com/mtytel/helm/pull/233
+    (fetchpatch {
+      url = "https://github.com/mtytel/helm/commit/cb611a80bd5a36d31bfc31212ebbf79aa86c6f08.patch";
+      sha256 = "1i2289srcfz17c3zzab6f51aznzdj62kk53l4afr32bkjh9s4ixk";
+    })
+  ];
+
+  prePatch = ''
+    sed -i 's|usr/||g' Makefile
+    sed -i "s|/usr/share/|$out/share/|" src/common/load_save.cpp
+  '';
+
+  meta = with lib; {
+    homepage = "http://tytel.org/helm";
+    description = "Free, cross-platform, polyphonic synthesizer";
+    longDescription = ''
+      A free, cross-platform, polyphonic synthesizer.
+      Features:
+        32 voice polyphony
+        Interactive visual interface
+        Powerful modulation system with live visual feedback
+        Dual oscillators with cross modulation and up to 15 oscillators each
+        Unison and Harmony mode for oscillators
+        Oscillator feedback and saturation for waveshaping
+        12 different waveforms
+        7 filter types with keytracking
+        2 monophonic and 1 polyphonic LFO
+        Step sequencer
+        Lots of modulation sources including polyphonic aftertouch
+        Simple arpeggiator
+        Effects: Formant filter, stutter, delay
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+    mainProgram = "helm";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7f8ed8d05a5..1933e118859d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37087,8 +37087,6 @@ with pkgs;
 
   hck = callPackage ../tools/text/hck { };
 
-  helm = callPackage ../applications/audio/helm { };
-
   helmfile = callPackage ../applications/networking/cluster/helmfile { };
 
   helmfile-wrapped = callPackage ../applications/networking/cluster/helmfile {
