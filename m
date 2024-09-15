From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dsp: move to by-name
Date: Sun, 15 Sep 2024 01:39:18 +0000
Message-ID: <341949.patch.133ffec0f79b@nixpkgs.nixlore.dev>
In-Reply-To: <341949@nixpkgs.nixlore.dev>
References: <341949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341949/commits/133ffec0f79b797682c0b5ea0ba5a9e25ab6b6af
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsp/package.nix  | 54 ++++++++++++++++++++++++++++++++
 pkgs/tools/audio/dsp/default.nix | 53 -------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ds/dsp/package.nix
 delete mode 100644 pkgs/tools/audio/dsp/default.nix

diff --git a/pkgs/by-name/ds/dsp/package.nix b/pkgs/by-name/ds/dsp/package.nix
new file mode 100644
index 000000000000..2201fa3d3d30
--- /dev/null
+++ b/pkgs/by-name/ds/dsp/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  fftw,
+  zita-convolver,
+  fftwFloat,
+  libsndfile,
+  ffmpeg,
+  alsa-lib,
+  libao,
+  libmad,
+  ladspaH,
+  libtool,
+  libpulseaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dsp";
+  version = "1.9";
+
+  src = fetchFromGitHub {
+    owner = "bmc0";
+    repo = "dsp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-S1pzVQ/ceNsx0vGmzdDWw2TjPVLiRgzR4edFblWsekY=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fftw
+    zita-convolver
+    fftwFloat
+    libsndfile
+    ffmpeg
+    alsa-lib
+    libao
+    libmad
+    ladspaH
+    libtool
+    libpulseaudio
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bmc0/dsp";
+    description = "Audio processing program with an interactive mode";
+    license = licenses.isc;
+    maintainers = with maintainers; [ aaronjheng ];
+    platforms = platforms.linux;
+    mainProgram = "dsp";
+  };
+})
diff --git a/pkgs/tools/audio/dsp/default.nix b/pkgs/tools/audio/dsp/default.nix
deleted file mode 100644
index f827e281681b..000000000000
--- a/pkgs/tools/audio/dsp/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, fftw
-, zita-convolver
-, fftwFloat
-, libsndfile
-, ffmpeg
-, alsa-lib
-, libao
-, libmad
-, ladspaH
-, libtool
-, libpulseaudio
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dsp";
-  version = "1.9";
-
-  src = fetchFromGitHub {
-    owner = "bmc0";
-    repo = "dsp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-S1pzVQ/ceNsx0vGmzdDWw2TjPVLiRgzR4edFblWsekY=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    fftw
-    zita-convolver
-    fftwFloat
-    libsndfile
-    ffmpeg
-    alsa-lib
-    libao
-    libmad
-    ladspaH
-    libtool
-    libpulseaudio
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/bmc0/dsp";
-    description = "Audio processing program with an interactive mode";
-    license = licenses.isc;
-    maintainers = with maintainers; [ aaronjheng ];
-    platforms = platforms.linux;
-    mainProgram = "dsp";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ead8073181cb..181a36794301 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7157,8 +7157,6 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  dsp = callPackage ../tools/audio/dsp { };
-
   dirdiff = callPackage ../tools/text/dirdiff { };
 
   dwdiff = callPackage ../applications/misc/dwdiff { };
