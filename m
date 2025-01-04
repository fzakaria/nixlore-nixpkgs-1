From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wxSVG: refactor
Date: Sat, 04 Jan 2025 18:39:29 +0000
Message-ID: <370933.patch.8870a8b22ae5@nixpkgs.nixlore.dev>
In-Reply-To: <370933@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933/commits/8870a8b22ae538ed6afbcbbf9c1eeab2ff4b2902
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxSVG/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
index 6015d81cfb09..7897c22e7935 100644
--- a/pkgs/by-name/wx/wxSVG/package.nix
+++ b/pkgs/by-name/wx/wxSVG/package.nix
@@ -11,12 +11,12 @@
   wxGTK32,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wxsvg";
   version = "1.5.25";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/wxsvg/wxsvg/${version}/wxsvg-${version}.tar.bz2";
+    url = "mirror://sourceforge/project/wxsvg/wxsvg/${finalAttrs.version}/wxsvg-${finalAttrs.version}.tar.bz2";
     hash = "sha256-W/asaDG1S9Ga70jN6PoFctu2PzCu6dUyP2vms/MmU0s=";
   };
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://wxsvg.sourceforge.net/";
     description = "SVG manipulation library built with wxWidgets";
     mainProgram = "svgview";
@@ -49,8 +49,8 @@ stdenv.mkDerivation rec {
       wxSVG is C++ library to create, manipulate and render Scalable Vector
       Graphics (SVG) files with the wxWidgets toolkit.
     '';
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     inherit (wxGTK32.meta) platforms;
   };
-}
+})
