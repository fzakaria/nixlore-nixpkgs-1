From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] dump1090: 9.0 -> 10.0.1
Date: Wed, 19 Mar 2025 18:13:00 +0000
Message-ID: <391343.patch.5b4e5e9338ee@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/5b4e5e9338eea3e617aa7c9721c224edaae4b5d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flightaware/dump1090/compare/v9.0...v10.0.1
---
 pkgs/by-name/du/dump1090/package.nix | 28 ++++++++++------------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/du/dump1090/package.nix b/pkgs/by-name/du/dump1090/package.nix
index d61dbe92411e..f5617b57a5ef 100644
--- a/pkgs/by-name/du/dump1090/package.nix
+++ b/pkgs/by-name/du/dump1090/package.nix
@@ -13,25 +13,17 @@
   soapysdr-with-plugins,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dump1090";
-  version = "9.0";
+  version = "10.0.1";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "dump1090";
-    rev = "v${version}";
-    sha256 = "sha256-rc4mg+Px+0p2r38wxIah/rHqWjHSU0+KCPgqj/Gl3oo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-un2AK5RNkdQSWNbgbrn5K4eZXQdDOgUEzkcoLUVZ+sY=";
   };
 
-  patches = [
-    # GCC 14 fix, remove when included in release
-    (fetchpatch {
-      url = "https://github.com/flightaware/dump1090/commit/eb08fd7fce8d133b0e7a0d45d0cb9423b09ddc55.patch";
-      hash = "sha256-le9rDeU4+r2kROjCuqt0cSN4pPkwfiD4YTdM9qFeYyQ=";
-    })
-  ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -46,7 +38,7 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration -Wno-int-conversion -Wno-unknown-warning-option";
 
   buildFlags = [
-    "DUMP1090_VERSION=${version}"
+    "DUMP1090_VERSION=${finalAttrs.version}"
     "showconfig"
     "dump1090"
     "view1090"
@@ -64,11 +56,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple Mode S decoder for RTLSDR devices";
     homepage = "https://github.com/flightaware/dump1090";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ earldouglas ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ earldouglas ];
   };
-}
+})
