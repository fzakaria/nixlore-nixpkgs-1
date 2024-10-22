From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkwave: use desktopToDarwinBundle
Date: Tue, 22 Oct 2024 14:15:56 +0000
Message-ID: <350494.patch.8e10a518ef76@nixpkgs.nixlore.dev>
In-Reply-To: <350494@nixpkgs.nixlore.dev>
References: <350494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350494/commits/8e10a518ef7614779a6db04e6cd6c2a4ce4a88d7
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has the primary benefit of preventing the name of the wrapper
from leaking into the UI and process info (see #60260 for more info).
---
 .../science/electronics/gtkwave/default.nix       | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/gtkwave/default.nix b/pkgs/applications/science/electronics/gtkwave/default.nix
index 5649b6bb5a77..1c4a27a2e83c 100644
--- a/pkgs/applications/science/electronics/gtkwave/default.nix
+++ b/pkgs/applications/science/electronics/gtkwave/default.nix
@@ -12,6 +12,7 @@
 , tk
 , wrapGAppsHook3
 , xz
+, desktopToDarwinBundle
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +24,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-XalIY/suXYjMAZ4r/cZ2AiOYETiUtYXYZOEcqDQbJNg=";
   };
 
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    pkg-config wrapGAppsHook3
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
   buildInputs = [ bzip2 glib gperf gtk3 judy tcl tk xz ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;
 
@@ -42,6 +47,14 @@ stdenv.mkDerivation rec {
     "--enable-gtk3"
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv $out/bin/.gtkwave-wrapped $out/Applications/GTKWave.app/Contents/MacOS/.gtkwave-wrapped
+    makeWrapper $out/Applications/GTKWave.app/Contents/MacOS/.gtkwave-wrapped $out/Applications/GTKWave.app/Contents/MacOS/GTKWave \
+      --inherit-argv0 \
+      "''${gappsWrapperArgs[@]}"
+    ln -sf $out/Applications/GTKWave.app/Contents/MacOS/GTKWave $out/bin/gtkwave
+  '';
+
   meta = {
     description = "VCD/Waveform viewer for Unix and Win32";
     homepage = "https://gtkwave.sourceforge.net";
