From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] theforceengine: 1.09.540 -> 1.10.000
Date: Sat, 20 Jul 2024 19:21:57 +0000
Message-ID: <328725.patch.03df011c3b28@nixpkgs.nixlore.dev>
In-Reply-To: <328725@nixpkgs.nixlore.dev>
References: <328725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328725/commits/03df011c3b284e45d3395197505c552a39f06a6a
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/theforceengine/default.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/theforceengine/default.nix b/pkgs/games/theforceengine/default.nix
index 8695045d3528..4b66b253f9e0 100644
--- a/pkgs/games/theforceengine/default.nix
+++ b/pkgs/games/theforceengine/default.nix
@@ -9,17 +9,23 @@
 , alsa-lib
 , cmake
 , pkg-config
+, zenity
 }:
-
+let
+  # package depends on SDL2main static library
+  SDL2' = SDL2.override {
+    withStatic = true;
+  };
+in
 stdenv.mkDerivation rec {
   pname = "theforceengine";
-  version = "1.09.540";
+  version = "1.10.000";
 
   src = fetchFromGitHub {
     owner = "luciusDXL";
     repo = "TheForceEngine";
     rev = "v${version}";
-    sha256 = "sha256-s54X6LZdk7daIlQPHyRBxc8MLS6bzkkypi4m1m+xK80=";
+    hash = "sha256-oEcjHb6HY5qxKuPoNBuobPbdi39hUUWtKSb7FbAfEpc=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +34,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    SDL2
+    SDL2'
     SDL2_image
     rtaudio
     rtmidi
@@ -39,7 +45,12 @@ stdenv.mkDerivation rec {
   prePatch = ''
     # use nix store path instead of hardcoded /usr/share for support data
     substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
-      --replace "/usr/share" "$out/share"
+      --replace-fail "/usr/share" "$out/share"
+
+    # use zenity from nix store
+    substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
+      --replace-fail "check_program(\"zenity\")" "check_program(\"${lib.getExe zenity}\")" \
+      --replace-fail "flags(flag::has_zenity) ? \"zenity\"" "flags(flag::has_zenity) ? \"${lib.getExe zenity}\""
   '';
 
   meta = with lib; {
