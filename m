From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libass: enable libunibreak
Date: Fri, 11 Dec 2026 14:38:19 +0000
Message-ID: <600841.patch.8123876eb210@nixpkgs.nixlore.dev>
In-Reply-To: <600841@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841/commits/8123876eb210bc31e2229335a910dae28968a3d4
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ac1199162deb..4d0d51f1ea01 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -7,6 +7,7 @@
   freetype,
   fribidi,
   harfbuzz,
+  libunibreak,
   fontconfigSupport ? true,
   fontconfig ? null, # fontconfig support
   largeTilesSupport ? false, # Use larger tiles in the rasterizer
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
+    "--enable-libunibreak" # Ensure proper Unicode/CJK line-breaking support
     (lib.enableFeature fontconfigSupport "fontconfig")
     (lib.enableFeature largeTilesSupport "large-tiles")
   ];
@@ -43,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fribidi
     harfbuzz
+    libunibreak
   ]
   ++ lib.optional fontconfigSupport fontconfig;
 
