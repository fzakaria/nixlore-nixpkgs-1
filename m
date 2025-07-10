From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] game-music-emu: clean up
Date: Thu, 10 Jul 2025 14:44:45 +0000
Message-ID: <424068.patch.f6d4925c420b@nixpkgs.nixlore.dev>
In-Reply-To: <424068@nixpkgs.nixlore.dev>
References: <424068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424068/commits/f6d4925c420b0c409cc5e63210508a9c84691b8e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/game-music-emu/package.nix | 29 ++++++----------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index 6ba407e98e85..c15807fdcbc8 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -3,41 +3,28 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  removeReferencesTo,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.6.3";
   pname = "game-music-emu";
 
   src = fetchFromGitHub {
     owner = "libgme";
     repo = "game-music-emu";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-XmPcFfKsEe07hH7f0xMs9hRJshOO/p58Zm9fYsmCCoA=";
   };
 
-  cmakeFlags = [ "-DENABLE_UBSAN=OFF" ];
-  nativeBuildInputs = [
-    cmake
-    removeReferencesTo
-  ];
+  nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
 
-  # It used to reference it, in the past, but thanks to the postFixup hook, now
-  # it doesn't.
-  disallowedReferences = [ stdenv.cc.cc ];
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/lib/libgme.so)"
-  '';
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/libgme/game-music-emu/wiki";
     description = "Collection of video game music file emulators";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ];
   };
-}
+})
