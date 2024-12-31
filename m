From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashlink: fix build with gcc-14
Date: Tue, 31 Dec 2024 22:17:07 +0000
Message-ID: <369800.patch.852dc77915d6@nixpkgs.nixlore.dev>
In-Reply-To: <369800@nixpkgs.nixlore.dev>
References: <369800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369800/commits/852dc77915d6310d97a3a359b6c5a0fbdf5d1610
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashlink/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index 3e5e4809da86..42b45b119165 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -1,6 +1,8 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, cmake
+, ninja
 , libGL
 , libGLU
 , libpng
@@ -12,7 +14,6 @@
 , pcre
 , SDL2
 , sqlite
-, getconf
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-rXw56zoFpLMzz8U3RHWGBF0dUFCUTjXShUEhzp2Qc5g=";
   };
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  # incompatible pointer type error: const char ** -> const void **
+  postPatch = ''
+    substituteInPlace libs/sqlite/sqlite.c \
+     --replace-warn \
+       "sqlite3_prepare16_v2(db->db, sql, -1, &r->r, &tl)" \
+       "sqlite3_prepare16_v2(db->db, sql, -1, &r->r, (const void**)&tl)"
+  '';
 
   buildInputs = [
     libGL
@@ -42,7 +49,7 @@ stdenv.mkDerivation rec {
     sqlite
   ];
 
-  nativeBuildInputs = [ getconf ];
+  nativeBuildInputs = [ cmake ninja ];
 
   # append default installPhase with library install for haxe
   postInstall = let
@@ -50,11 +57,7 @@ stdenv.mkDerivation rec {
   in ''
     mkdir -p "${haxelibPath}"
     echo -n "${version}" > "${haxelibPath}/../.current"
-    cp -r other/haxelib/* "${haxelibPath}"
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
+    cp -r ../other/haxelib/* "${haxelibPath}"
   '';
 
   meta = with lib; {
