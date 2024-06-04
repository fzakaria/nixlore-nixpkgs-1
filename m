From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csound-plugins: init at 1.0.2
Date: Tue, 04 Jun 2024 09:44:55 +0000
Message-ID: <317155.patch.9a590f86e428@nixpkgs.nixlore.dev>
In-Reply-To: <317155@nixpkgs.nixlore.dev>
References: <317155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155/commits/9a590f86e4286c4e8ed6940de175403907c61602
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some features which were previously built in to Csound have been moved
to an external plugins repository.

Examples of removed functionality includes the Jacko opcodes, FLTK,
and the virtual MIDI keyboard.

This patch allows the lost opcodes to be used again.
---
 pkgs/applications/audio/csound/default.nix |  14 +--
 pkgs/by-name/cs/csound-plugins/package.nix | 133 +++++++++++++++++++++
 2 files changed, 137 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/cs/csound-plugins/package.nix

diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
index ccaacf189fae..12c524fbcc80 100644
--- a/pkgs/applications/audio/csound/default.nix
+++ b/pkgs/applications/audio/csound/default.nix
@@ -9,12 +9,7 @@
 , libjack2 ? null
 , liblo ? null
 , ladspa-sdk ? null
-, fluidsynth ? null
-# , gmm ? null  # opcodes don't build with gmm 5.1
-, eigen ? null
 , curl ? null
-, tcltk ? null
-, fltk ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -36,14 +31,13 @@ stdenv.mkDerivation rec {
     ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin";
 
   nativeBuildInputs = [ cmake flex bison gettext ];
-  buildInputs = [ libsndfile libsamplerate boost ]
+  buildInputs = [ libsndfile libsamplerate boost curl ]
     ++ lib.optionals stdenv.isDarwin [
       Accelerate AudioUnit CoreAudio CoreMIDI portaudio
-    ] ++ lib.optionals stdenv.isLinux (builtins.filter (optional: optional != null) [
+    ] ++ lib.optionals stdenv.isLinux [
       alsa-lib libpulseaudio libjack2
-      liblo ladspa-sdk fluidsynth eigen
-      curl tcltk fltk
-    ]);
+      liblo ladspa-sdk
+    ];
 
   postInstall = lib.optional stdenv.isDarwin ''
     mkdir -p $out/Library/Frameworks
diff --git a/pkgs/by-name/cs/csound-plugins/package.nix b/pkgs/by-name/cs/csound-plugins/package.nix
new file mode 100644
index 000000000000..faad0bc70b8f
--- /dev/null
+++ b/pkgs/by-name/cs/csound-plugins/package.nix
@@ -0,0 +1,133 @@
+{ lib, stdenv, fetchFromGitHub, cmake, gettext, runCommand
+, csound
+, eigen
+, faust2
+, fltk
+, fluidsynth
+, gmm
+, hdf5
+, lame
+, libjack2
+, libpng
+, libwebsockets
+, openssl
+, python3
+, wiiuse
+
+# Flags to enable/disable building of opcodes
+, enableChua ? !stdenv.hostPlatform.isAarch32
+, enableFaust ? !stdenv.hostPlatform.isAarch
+, enableFluid ? true
+, enableHdf5 ? !stdenv.hostPlatform.isAarch
+, enableImage ? true
+, enableJack ? stdenv.isLinux
+, enableLinearAlgebra ? !stdenv.hostPlatform.isAarch32
+, enableMp3out ? true
+, enablePython ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
+, enableWebsocket ? true
+, enableFltk ? stdenv.isLinux
+, enableWiimote ? true
+}:
+
+assert enableChua -> eigen != null;
+assert enableFaust -> faust2 != null;
+assert enableFluid -> fluidsynth != null;
+assert enableHdf5 -> hdf5 != null;
+assert enableImage -> libpng != null;
+assert enableJack -> libjack2 != null;
+assert enableLinearAlgebra -> gmm != null;
+assert enableMp3out -> lame != null;
+assert enablePython -> python3 != null;
+assert enableWebsocket -> (libwebsockets != null && openssl != null);
+assert enableFltk -> fltk != null;
+assert enableWiimote -> wiiuse != null;
+
+let
+  inherit (lib) cmakeBool concatLists optional optionals optionalAttrs;
+
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "csound-plugins";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "csound";
+    repo = "plugins";
+    rev = finalAttrs.version;
+    hash = "sha256-bbcL+5WIFUb0Tps5jeMTOhnDRA3cm52B/yY/W6s9nA0=";
+  };
+
+  cmakeFlags = [
+    (cmakeBool "BUILD_ABLETON_LINK_OPCODES"   false)
+    (cmakeBool "BUILD_CUDA_OPCODES"           false)
+    (cmakeBool "BUILD_CHUA_OPCODES"           enableChua)
+    (cmakeBool "BUILD_FAUST_OPCODES"          enableFaust)
+    (cmakeBool "BUILD_FLUID_OPCODES"          enableFluid)
+    (cmakeBool "BUILD_HDF5_OPCODES"           enableHdf5)
+    (cmakeBool "BUILD_IMAGE_OPCODES"          enableImage)
+    (cmakeBool "BUILD_JACK_OPCODES"           enableJack)
+    (cmakeBool "BUILD_LINEAR_ALGEBRA_OPCODES" enableLinearAlgebra)
+    (cmakeBool "BUILD_MP3OUT_OPCODE"          enableMp3out)
+    (cmakeBool "BUILD_OPENCL_OPCODES"         false)
+    (cmakeBool "BUILD_P5GLOVE_OPCODES"        false)
+    (cmakeBool "BUILD_PYTHON_OPCODES"         enablePython)
+    (cmakeBool "BUILD_STK_OPCODES"            false)
+    (cmakeBool "BUILD_WEBSOCKET_OPCODE"       enableWebsocket)
+    (cmakeBool "USE_FLTK"                     enableFltk)
+    (cmakeBool "BUILD_WIIMOTE_OPCODES"        enableWiimote)
+  ];
+
+  nativeBuildInputs = [ cmake gettext ] ++ optional enablePython python3;
+  buildInputs = concatLists [
+    [ csound ]
+    (optional enableChua eigen)
+    (optional enableFaust faust2)
+    (optional enableFluid fluidsynth)
+    (optional enableHdf5 hdf5)
+    (optional enableImage libpng)
+    (optional enableJack libjack2)
+    (optional enableLinearAlgebra gmm)
+    (optional enableMp3out lame)
+    (optionals enableWebsocket [ libwebsockets openssl ])
+    (optional enableFltk fltk)
+    (optional enableWiimote wiiuse)
+  ];
+
+  passthru.tests = optionalAttrs (stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+    opcodes = runCommand "${finalAttrs.pname}-opcodes-test" {
+      plugins = finalAttrs.finalPackage;
+      nativeBuildInputs = [ csound ];
+      assertOpcodes = concatLists [
+        (optional enableChua "chuap")
+        (optional enableFaust "faustgen")
+        (optional enableFluid "fluidInfo")
+        (optional enableHdf5 "hdf5write")
+        (optional enableImage "imageload")
+        (optionals enableJack [ "JackoInit" "jacktransport" ])
+        (optional enableLinearAlgebra "la_i_vr_create")
+        (optional enableMp3out "mp3out")
+        (optional enablePython "pyinit")
+        (optional enableWebsocket "websocket")
+        (optionals enableFltk [ "FLpanel" "FLvkeybd" ])
+        (optional enableWiimote "wiiconnect")
+      ];
+    } ''
+      export OPCODE6DIR=$plugins/lib/csound/plugins-6.0
+      export OPCODE6DIR64=$plugins/lib/csound/plugins64-6.0
+
+      csound -z >& opcodes || true
+
+      for opcode in $assertOpcodes; do
+        echo "Checking for $opcode opcode"
+        grep -F "$opcode" opcodes >> $out
+      done
+    '';
+  };
+
+  meta = with lib; {
+    description = "Additional opcodes for Csound";
+    homepage = "https://csound.com/";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ marcweber rvl ];
+    platforms = platforms.linux;
+  };
+})
