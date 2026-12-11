From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libass: enable libunibreak
Date: Fri, 11 Dec 2026 14:38:19 +0000
Message-ID: <600841.patch.e0388218ab3f@nixpkgs.nixlore.dev>
In-Reply-To: <600841@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841/commits/e0388218ab3f1507eb05a734c257b629adc50e97
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ac1199162deb..803faaa25db9 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -7,6 +7,8 @@
   freetype,
   fribidi,
   harfbuzz,
+  libunibreak,
+  libunibreakSupport ? true, # Ensure proper Unicode/CJK line-breaking support
   fontconfigSupport ? true,
   fontconfig ? null, # fontconfig support
   largeTilesSupport ? false, # Use larger tiles in the rasterizer
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
+    (lib.enableFeature libunibreakSupport "libunibreak")
     (lib.enableFeature fontconfigSupport "fontconfig")
     (lib.enableFeature largeTilesSupport "large-tiles")
   ];
@@ -43,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fribidi
     harfbuzz
+    libunibreak
   ]
   ++ lib.optional fontconfigSupport fontconfig;
 
