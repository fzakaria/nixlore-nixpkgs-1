From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluidsynth: Migrate to by-name
Date: Mon, 31 Mar 2025 01:44:09 +0000
Message-ID: <394762.patch.d8537961e2d1@nixpkgs.nixlore.dev>
In-Reply-To: <394762@nixpkgs.nixlore.dev>
References: <394762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394762/commits/d8537961e2d11eb07ffcd771ff29e48705b08fb5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix toplevel entry
---
 .../applications/audio/fluidsynth/default.nix | 37 -------------------
 pkgs/by-name/fl/fluidsynth/package.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +++-
 3 files changed, 43 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/audio/fluidsynth/default.nix
 create mode 100644 pkgs/by-name/fl/fluidsynth/package.nix

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
deleted file mode 100644
index f0aab08ffb7f..000000000000
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, buildPackages, pkg-config, cmake
-, alsa-lib, glib, libjack2, libsndfile, libpulseaudio
-, AppKit, AudioUnit, CoreAudio, CoreMIDI, CoreServices
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fluidsynth";
-  version = "2.4.3";
-
-  src = fetchFromGitHub {
-    owner = "FluidSynth";
-    repo = "fluidsynth";
-    rev = "v${version}";
-    hash = "sha256-LaJcWrHgt/RzlDQmpzOjF/9ugD5d+8XWRt7pU3SM5Rk=";
-  };
-
-  outputs = [ "out" "dev" "man" ];
-
-  nativeBuildInputs = [ buildPackages.stdenv.cc pkg-config cmake ];
-
-  buildInputs = [ glib libsndfile libjack2 ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib libpulseaudio ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AppKit AudioUnit CoreAudio CoreMIDI CoreServices ];
-
-  cmakeFlags = [
-    "-Denable-framework=off"
-  ];
-
-  meta = with lib; {
-    description = "Real-time software synthesizer based on the SoundFont 2 specifications";
-    homepage    = "https://www.fluidsynth.org";
-    license     = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.unix;
-    mainProgram = "fluidsynth";
-  };
-}
diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
new file mode 100644
index 000000000000..f0aab08ffb7f
--- /dev/null
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub, buildPackages, pkg-config, cmake
+, alsa-lib, glib, libjack2, libsndfile, libpulseaudio
+, AppKit, AudioUnit, CoreAudio, CoreMIDI, CoreServices
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fluidsynth";
+  version = "2.4.3";
+
+  src = fetchFromGitHub {
+    owner = "FluidSynth";
+    repo = "fluidsynth";
+    rev = "v${version}";
+    hash = "sha256-LaJcWrHgt/RzlDQmpzOjF/9ugD5d+8XWRt7pU3SM5Rk=";
+  };
+
+  outputs = [ "out" "dev" "man" ];
+
+  nativeBuildInputs = [ buildPackages.stdenv.cc pkg-config cmake ];
+
+  buildInputs = [ glib libsndfile libjack2 ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib libpulseaudio ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AppKit AudioUnit CoreAudio CoreMIDI CoreServices ];
+
+  cmakeFlags = [
+    "-Denable-framework=off"
+  ];
+
+  meta = with lib; {
+    description = "Real-time software synthesizer based on the SoundFont 2 specifications";
+    homepage    = "https://www.fluidsynth.org";
+    license     = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ lovek323 ];
+    platforms   = platforms.unix;
+    mainProgram = "fluidsynth";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1380301c9be..5fe1724cf7b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12920,8 +12920,12 @@ with pkgs;
     hamlib = hamlib_4;
   };
 
-  fluidsynth = callPackage ../applications/audio/fluidsynth {
-    inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreAudio CoreMIDI CoreServices;
+  fluidsynth = callPackage ../by-name/fl/fluidsynth/package.nix {
+  AppKit       = darwin.apple_sdk.frameworks.AppKit;
+  AudioUnit    = darwin.apple_sdk.frameworks.AudioUnit;
+  CoreAudio    = darwin.apple_sdk.frameworks.CoreAudio;
+  CoreMIDI     = darwin.apple_sdk.frameworks.CoreMIDI;
+  CoreServices = darwin.apple_sdk.frameworks.CoreServices;
   };
 
   fmit = libsForQt5.callPackage ../applications/audio/fmit { };
