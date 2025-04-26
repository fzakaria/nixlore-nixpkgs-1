From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theforceengine: modernize
Date: Sat, 26 Apr 2025 12:53:43 +0000
Message-ID: <402017.patch.0567223d2d5c@nixpkgs.nixlore.dev>
In-Reply-To: <402017@nixpkgs.nixlore.dev>
References: <402017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402017/commits/0567223d2d5c81fef663af8c93c244597a95cf38
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theforceengine/package.nix | 27 ++++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
index ef3e677bc65b..27ae223d3616 100644
--- a/pkgs/by-name/th/theforceengine/package.nix
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2_classic,
+  SDL2,
   SDL2_image,
+  libX11,
   rtaudio,
   rtmidi,
   glew,
@@ -14,20 +15,14 @@
   zenity,
   withEditor ? true,
 }:
-let
-  # package depends on SDL2main static library
-  SDL2' = SDL2_classic.override {
-    withStatic = true;
-  };
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "theforceengine";
   version = "1.22.300";
 
   src = fetchFromGitHub {
     owner = "luciusDXL";
     repo = "TheForceEngine";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-m/VNlcuvpJkcfTpL97gCUTQtdAWqimVrhU0qLj0Erck=";
   };
 
@@ -37,13 +32,15 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    SDL2'
+    SDL2
     SDL2_image
+    libX11
     rtaudio
     rtmidi
     glew
     alsa-lib
     angelscript
+    zenity
   ];
 
   hardeningDisable = [ "format" ];
@@ -63,12 +60,12 @@ stdenv.mkDerivation rec {
       --replace-fail "flags(flag::has_zenity) ? \"zenity\"" "flags(flag::has_zenity) ? \"${lib.getExe zenity}\""
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Modern \"Jedi Engine\" replacement supporting Dark Forces, mods, and in the future, Outlaws";
     mainProgram = "theforceengine";
     homepage = "https://theforceengine.github.io";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ devusb ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ devusb ];
+    platforms = lib.platforms.linux;
   };
-}
+})
