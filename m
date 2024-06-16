From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] MIDIVisualizer: rename to midivisualizer
Date: Sun, 16 Jun 2024 15:43:09 +0000
Message-ID: <320297.patch.e63cb4ed39f0@nixpkgs.nixlore.dev>
In-Reply-To: <320297@nixpkgs.nixlore.dev>
References: <320297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320297/commits/e63cb4ed39f0ba732663f51ae4a4837e0bfdb8d7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/midi-visualizer/default.nix         | 75 -------------------
 .../audio/midivisualizer/default.nix          | 75 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 77 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/audio/midi-visualizer/default.nix
 create mode 100644 pkgs/applications/audio/midivisualizer/default.nix

diff --git a/pkgs/applications/audio/midi-visualizer/default.nix b/pkgs/applications/audio/midi-visualizer/default.nix
deleted file mode 100644
index a7a8843f46e6..000000000000
--- a/pkgs/applications/audio/midi-visualizer/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, libX11
-, glfw
-, makeWrapper
-, libXrandr
-, libXinerama
-, libXcursor
-, gtk3
-, ffmpeg-full
-, AppKit
-, Carbon
-, Cocoa
-, CoreAudio
-, CoreMIDI
-, CoreServices
-, Kernel
-}:
-
-stdenv.mkDerivation rec {
-  pname = "MIDIVisualizer";
-  version = "7.0";
-
-  src = fetchFromGitHub {
-    owner = "kosua20";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-wfPSPH+E9cErVvfJZqHttFtjiUYJopM/u6w6NpRHifE=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config makeWrapper];
-
-  buildInputs = [
-    glfw
-    ffmpeg-full
-  ] ++ lib.optionals stdenv.isLinux [
-    libX11
-    libXrandr
-    libXinerama
-    libXcursor
-    gtk3
-  ] ++ lib.optionals stdenv.isDarwin [
-    AppKit
-    Carbon
-    Cocoa
-    CoreAudio
-    CoreMIDI
-    CoreServices
-    Kernel
-  ];
-
-  installPhase = if stdenv.isDarwin then ''
-    mkdir -p $out/Applications $out/bin
-    cp -r MIDIVisualizer.app $out/Applications/
-    ln -s ../Applications/MIDIVisualizer.app/Contents/MacOS/MIDIVisualizer $out/bin/
-  '' else ''
-    mkdir -p $out/bin
-    cp MIDIVisualizer $out/bin
-
-    wrapProgram $out/bin/MIDIVisualizer \
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS"
-  '';
-
-  meta = with lib; {
-    description = "Small MIDI visualizer tool, using OpenGL";
-    mainProgram = "MIDIVisualizer";
-    homepage = "https://github.com/kosua20/MIDIVisualizer";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.ericdallo ];
-  };
-}
diff --git a/pkgs/applications/audio/midivisualizer/default.nix b/pkgs/applications/audio/midivisualizer/default.nix
new file mode 100644
index 000000000000..10a2a5de6a09
--- /dev/null
+++ b/pkgs/applications/audio/midivisualizer/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libX11
+, glfw
+, makeWrapper
+, libXrandr
+, libXinerama
+, libXcursor
+, gtk3
+, ffmpeg-full
+, AppKit
+, Carbon
+, Cocoa
+, CoreAudio
+, CoreMIDI
+, CoreServices
+, Kernel
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "midivisualizer";
+  version = "7.0";
+
+  src = fetchFromGitHub {
+    owner = "kosua20";
+    repo = "MIDIVisualizer";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-wfPSPH+E9cErVvfJZqHttFtjiUYJopM/u6w6NpRHifE=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config makeWrapper];
+
+  buildInputs = [
+    glfw
+    ffmpeg-full
+  ] ++ lib.optionals stdenv.isLinux [
+    libX11
+    libXrandr
+    libXinerama
+    libXcursor
+    gtk3
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    Carbon
+    Cocoa
+    CoreAudio
+    CoreMIDI
+    CoreServices
+    Kernel
+  ];
+
+  installPhase = if stdenv.isDarwin then ''
+    mkdir -p $out/Applications $out/bin
+    cp -r MIDIVisualizer.app $out/Applications/
+    ln -s ../Applications/MIDIVisualizer.app/Contents/MacOS/MIDIVisualizer $out/bin/
+  '' else ''
+    mkdir -p $out/bin
+    cp MIDIVisualizer $out/bin
+
+    wrapProgram $out/bin/MIDIVisualizer \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS"
+  '';
+
+  meta = with lib; {
+    description = "Small MIDI visualizer tool, using OpenGL";
+    mainProgram = "MIDIVisualizer";
+    homepage = "https://github.com/kosua20/MIDIVisualizer";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.ericdallo ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d7cf6ef30692..89847ae14fe9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -821,6 +821,7 @@ mapAliases ({
   meme = meme-image-generator; # Added 2021-04-21
   mess = throw "'mess' has been renamed to/replaced by 'mame'"; # Converted to throw 2023-09-10
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
+  MIDIVisualizer = midivisualizer; # Added 2024-06-12
   migraphx = throw "'migraphx' has been replaced with 'rocmPackages.migraphx'"; # Added 2023-10-08
   minishift = throw "'minishift' has been removed as it was discontinued upstream. Use 'crc' to setup a microshift cluster instead"; # Added 2023-12-30
   miopen = throw "'miopen' has been replaced with 'rocmPackages.miopen'"; # Added 2023-10-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d12ff3f330ba..3eb1cf82f925 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23296,7 +23296,7 @@ with pkgs;
 
   micropython = callPackage ../development/interpreters/micropython { };
 
-  MIDIVisualizer = darwin.apple_sdk_11_0.callPackage ../applications/audio/midi-visualizer {
+  midivisualizer = darwin.apple_sdk_11_0.callPackage ../applications/audio/midivisualizer {
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa Carbon CoreAudio CoreMIDI CoreServices Kernel;
   };
 
