From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] bsnes-hd: use `apple-sdk_11`
Date: Sat, 02 Nov 2024 12:08:48 +0000
Message-ID: <353102.patch.700f9e5039cf@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/700f9e5039cf0b90f0744233a36ede6c890dd680
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/bsnes/bsnes-hd/default.nix | 7 ++-----
 pkgs/top-level/all-packages.nix                        | 2 +-
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
index 046192df920f..eeaa642f1c21 100644
--- a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
+++ b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
@@ -6,12 +6,9 @@
 , SDL2
 , gtk3, gtksourceview3
 , alsa-lib, libao, openal, libpulseaudio
-, libicns, makeWrapper, darwin
+, libicns, makeWrapper, apple-sdk_11
 }:
 
-let
-  inherit (darwin.apple_sdk_11_0.frameworks) Cocoa OpenAL;
-in
 stdenv.mkDerivation {
   pname = "bsnes-hd";
   version = "10.6-beta";
@@ -52,7 +49,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ SDL2 libao ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 libXv udev gtk3 gtksourceview3 alsa-lib openal libpulseaudio ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa OpenAL ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ad9d8ae468b..04ebdb0c4130 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1440,7 +1440,7 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/BSNES
 
-  bsnes-hd = darwin.apple_sdk_11_0.callPackage ../applications/emulators/bsnes/bsnes-hd { };
+  bsnes-hd = callPackage ../applications/emulators/bsnes/bsnes-hd { };
 
   ### APPLICATIONS/EMULATORS/DOLPHIN-EMU
 
