From: "backtail" <accounts@maxgenson.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs/midisnoop: init at master
Date: Wed, 02 Jul 2025 21:23:53 +0000
Message-ID: <421914.patch.e3cb53b18e15@nixpkgs.nixlore.dev>
In-Reply-To: <421914@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914/commits/e3cb53b18e15bc16a3807f97f725ec02df02b041
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial import of midisnoop, a simple MIDI monitor and prober.
It has been patched to work with modern RtMidi and Qt5.
---
 pkgs/applications/audio/midisnoop/default.nix | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/audio/midisnoop/default.nix

diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
new file mode 100644
index 000000000000..15dcf955a17a
--- /dev/null
+++ b/pkgs/applications/audio/midisnoop/default.nix
@@ -0,0 +1,68 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+pkgs.stdenv.mkDerivation {
+  pname = "midisnoop";
+  version = "master";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "surfacepatterns";
+    repo = "midisnoop";
+    rev = "master"; # This 'master' branch has not been updated in a long time (latest commit bc30f60 from 11 years ago).
+    sha256 = "sha256-XDpDfTq5sAHqeYk3j+HA9H0SGq5sawrLzdK2rqN9fv4="; # Will notify us if there is ever a change
+  };
+
+  # This ensures the compiler finds RtMidi.h
+  NIX_CFLAGS_COMPILE = "-I${pkgs.rtmidi}/include/rtmidi/";
+
+  postPatch = ''
+    echo "Applying sed patches to engine.cpp and engine.h..."
+    # Remove the WINDOWS_KS case
+    sed -i '/case RtMidi::WINDOWS_KS:/,+2d' src/engine.cpp
+
+    # Replace all instances of RtError with RtMidiError
+    sed -i 's/RtError/RtMidiError/g' src/engine.cpp
+
+    # Replace all instances of e.what() with e.getMessage()
+    # Convert the std::string result to QString for Qt compatibility.
+    sed -i 's/\.what()/\.getMessage()/g' src/engine.cpp
+    sed -i 's/\(e\.getMessage()\)/QString::fromStdString(\1)/g' src/engine.cpp
+
+    # Add #include <QObject> to engine.h at the very beginning of the file.
+    # This is critical for Q_OBJECT and other Qt macros to be defined correctly.
+    sed -i '1i#include <QObject>' src/engine.h
+
+    # Fix the shebang of the Python script to use the Nix-provided python3
+    echo "Fixing shebang for install/build-desktop-file..."
+    sed -i "1s|.*|#!${pkgs.python3}/bin/python3|" install/build-desktop-file
+  '';
+
+  buildInputs = with pkgs; [
+    libsForQt5.full
+    rtmidi
+    python313
+  ];
+
+  nativeBuildInputs = with pkgs; [
+    pkg-config
+    libsForQt5.qt5.wrapQtAppsHook
+  ];
+
+  configurePhase = ''
+    python3 configure --prefix=$out
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  meta = with pkgs.lib; {
+    description = "A simple MIDI monitor and prober";
+    homepage = "https://github.com/surfacepatterns/midisnoop"; # Corrected homepage to the GitHub repository
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..47c7e17b9bf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13091,6 +13091,8 @@ with pkgs;
 
   mixxx = qt6Packages.callPackage ../applications/audio/mixxx { };
 
+  midisnoop = callPackage ../applications/audio/midisnoop {};
+
   mldonkey = callPackage ../applications/networking/p2p/mldonkey {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
