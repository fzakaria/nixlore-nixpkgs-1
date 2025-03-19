From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] croaring: 2.0.3 -> 4.3.1
Date: Wed, 19 Mar 2025 18:12:38 +0000
Message-ID: <391343.patch.64951237af91@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/64951237af914ada68a5fc6af77572f87dca1829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RoaringBitmap/CRoaring/compare/v2.0.3...v4.3.1
---
 pkgs/by-name/cr/croaring/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 70d6a6884709..fb32c80736b6 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -3,17 +3,18 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  cmocka,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "croaring";
-  version = "2.0.3";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "RoaringBitmap";
     repo = "CRoaring";
-    rev = "v${version}";
-    hash = "sha256-WaFyJ/6zstJ05e3vfrwhaZKQsjRAEvVTs688Hw0fr94=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c4o8AMCtDGLChXxJKJyxkWhuYu7axqLb2ce8IOGk920=";
   };
 
   # roaring.pc.in cannot handle absolute CMAKE_INSTALL_*DIRs, nor
@@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = [ cmocka ];
+
   doCheck = true;
 
   preConfigure = ''
@@ -37,14 +40,16 @@ stdenv.mkDerivation rec {
     } dependencies/.cache/cmocka
   '';
 
-  meta = with lib; {
+  cmakeFlags = [ (lib.cmakeBool "ROARING_USE_CPM" false) ];
+
+  meta = {
     description = "Compressed bitset library for C and C++";
-    homepage = "https://roaringbitmap.org/";
-    license = with licenses; [
+    homepage = "https://roaringbitmap.org";
+    license = with lib.licenses; [
       asl20
       mit
     ];
-    maintainers = [ maintainers.orivej ];
-    platforms = platforms.all;
+    maintainers = [ lib.maintainers.orivej ];
+    platforms = lib.platforms.all;
   };
-}
+})
