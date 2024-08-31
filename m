From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6Packages.drumstick: 2.9.0 -> 2.9.1
Date: Sat, 31 Aug 2024 07:02:01 +0000
Message-ID: <338563.patch.f8bca49147e4@nixpkgs.nixlore.dev>
In-Reply-To: <338563@nixpkgs.nixlore.dev>
References: <338563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338563/commits/f8bca49147e4d8f897097e1af21efd6c3ddb33af
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/drumstick/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/drumstick/default.nix b/pkgs/development/libraries/drumstick/default.nix
index 5f1867cd5a2e..3f2b1ba026ab 100644
--- a/pkgs/development/libraries/drumstick/default.nix
+++ b/pkgs/development/libraries/drumstick/default.nix
@@ -15,6 +15,7 @@
   libpulseaudio,
   qtbase,
   qtsvg,
+  qtwayland,
   sonivox,
   qt5compat ? null,
 }:
@@ -24,11 +25,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "drumstick";
-  version = "2.9.0";
+  version = "2.9.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/drumstick/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-p0N8EeCtVEPCGzPwiRxPdI1XT5XQ5pcKYEDJXbYYTrM=";
+    hash = "sha256-U5Cm9pTDxC8NzyQfjaC/eBBDUWELV4jq4ov4QGefM9g=";
   };
 
   patches = [ ./drumstick-plugins.patch ];
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     qtbase
     qtsvg
+    qtwayland
     sonivox
   ] ++ lib.optionals isQt6 [ qt5compat ];
 
