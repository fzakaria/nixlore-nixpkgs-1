From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: Fix packaging issues
Date: Fri, 28 Feb 2025 12:46:34 +0000
Message-ID: <385790.patch.3c7045c28ab1@nixpkgs.nixlore.dev>
In-Reply-To: <385790@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790/commits/3c7045c28ab1523ad8e66e91e71adacc2c4d2597
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. openmsx extracted so fluidsynth can read the midi files
2. move opensfx to the officially supported baseset folder
3. have openttd use fluidsynth directly, volume controls now work
4. run nixfmt on file
---
 pkgs/games/openttd/default.nix | 53 +++++++++++-----------------------
 1 file changed, 17 insertions(+), 36 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 47e607e42159..1f797e5fbc7a 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -22,9 +22,9 @@
   withOpenSFX ? true,
   withOpenMSX ? true,
   withFluidSynth ? true,
-  audioDriver ? "alsa",
   fluidsynth,
   soundfont-fluid,
+  soundfont-name ? "FluidR3_GM2-2",
   libsndfile,
   flac,
   libogg,
@@ -34,10 +34,7 @@
   pulseaudio,
   alsa-lib,
   libjack2,
-  procps,
-  writeScriptBin,
   makeWrapper,
-  runtimeShell,
 }:
 
 let
@@ -55,13 +52,6 @@ let
     url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
     sha256 = "sha256-Cgrg2m+uTODFg39mKgX+hE8atV7v5bVyZd716vSZB8M=";
   };
-
-  playmidi = writeScriptBin "playmidi" ''
-    #!${runtimeShell}
-    trap "${procps}/bin/pkill fluidsynth" EXIT
-    ${fluidsynth}/bin/fluidsynth -a ${audioDriver} -i ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $*
-  '';
-
 in
 stdenv.mkDerivation rec {
   pname = "openttd";
@@ -119,34 +109,25 @@ stdenv.mkDerivation rec {
 
   prefixKey = "--prefix-dir=";
 
-  configureFlags = [
-    "--without-liblzo2"
-  ];
-
-  postInstall = ''
-    ${lib.optionalString withOpenGFX ''
-      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
-    ''}
-
-    mkdir -p $out/share/games/openttd/data
+  configureFlags = [ "--without-liblzo2" ];
 
-    ${lib.optionalString withOpenSFX ''
-      cp ${opensfx}/*.tar $out/share/games/openttd/data
-    ''}
-
-    mkdir $out/share/games/openttd/baseset/openmsx
-
-    ${lib.optionalString withOpenMSX ''
-      cp ${openmsx}/*.tar $out/share/games/openttd/baseset/openmsx
-    ''}
-
-    ${lib.optionalString withFluidSynth ''
-      wrapProgram $out/bin/openttd \
-        --add-flags -m \
-        --add-flags extmidi:cmd=${playmidi}/bin/playmidi
-    ''}
+  postPatch = ''
+    substituteInPlace src/music/fluidsynth.cpp \
+      --replace-fail "/usr/share/soundfonts/default.sf2" \
+                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
   '';
 
+  postInstall =
+    lib.optionalString withOpenGFX ''
+      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
+    ''
+    + lib.optionalString withOpenSFX ''
+      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
+    ''
+    + lib.optionalString withOpenMSX ''
+      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
+    '';
+
   meta = with lib; {
     description = ''Open source clone of the Microprose game "Transport Tycoon Deluxe"'';
     mainProgram = "openttd";
