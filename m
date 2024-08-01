From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ccextractor: modernize
Date: Thu, 01 Aug 2024 21:35:45 +0000
Message-ID: <331615.patch.b546361c0024@nixpkgs.nixlore.dev>
In-Reply-To: <331615@nixpkgs.nixlore.dev>
References: <331615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331615/commits/b546361c0024f925c6691adaa063366f78515db3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccextractor/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
index 87cd3d6fc8ae..f1f0309e6b73 100644
--- a/pkgs/by-name/cc/ccextractor/package.nix
+++ b/pkgs/by-name/cc/ccextractor/package.nix
@@ -13,15 +13,15 @@
   ffmpeg_4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ccextractor";
   version = "0.93";
 
   src = fetchFromGitHub {
     owner = "CCExtractor";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-usVAKBkdd8uz9cD5eLd0hnwGonOJLscRdc+iWDlNXVc=";
+    repo = "ccextractor";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-usVAKBkdd8uz9cD5eLd0hnwGonOJLscRdc+iWDlNXVc=";
   };
 
   postPatch =
@@ -74,15 +74,15 @@ stdenv.mkDerivation rec {
       closed captions data. CCExtractor is portable, small, and very fast.
       It works on Linux, Windows, and OSX.
     '';
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     # undefined reference to `png_do_expand_palette_rgba8_neon'
     # undefined reference to `png_riffle_palette_neon'
     # undefined reference to `png_do_expand_palette_rgb8_neon'
     # undefined reference to `png_init_filter_functions_neon'
     # during Linking C executable ccextractor
     broken = stdenv.isAarch64;
-    license = licenses.gpl2Only;
+    license = lib.licenses.gpl2Only;
     maintainers = [ ];
     mainProgram = "ccextractor";
   };
-}
+})
