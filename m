From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octave: fix cross build
Date: Sun, 19 Jan 2025 11:23:09 +0000
Message-ID: <375025.patch.de1c0f43d48e@nixpkgs.nixlore.dev>
In-Reply-To: <375025@nixpkgs.nixlore.dev>
References: <375025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375025/commits/de1c0f43d48e9ba47557acc0ca625dca8501a473
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 204b96fb0712..f86785ac2887 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -106,11 +106,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-gJ+jmnrMhIFb9NxNLX5rIoznWgfzskE/MxOqjgqqMoc=";
   };
 
+  postPatch = ''
+    patchShebangs --build build-aux/*.pl
+  '';
+
   buildInputs =
     [
       readline
       ncurses
-      perl
       flex
       qhull
       graphicsmagick
@@ -157,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   nativeBuildInputs =
     [
+      perl
       pkg-config
       gfortran
       texinfo
