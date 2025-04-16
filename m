From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkflashtool: 5.1 -> 6.1
Date: Wed, 16 Apr 2025 17:13:34 +0000
Message-ID: <399264.patch.f6cee2bd06cf@nixpkgs.nixlore.dev>
In-Reply-To: <399264@nixpkgs.nixlore.dev>
References: <399264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399264/commits/f6cee2bd06cf951dcf6ccf6b20c4dfbf73bd6c72
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkflashtool/package.nix | 27 +++++++++----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/rk/rkflashtool/package.nix b/pkgs/by-name/rk/rkflashtool/package.nix
index edece60a45b3..dabb652d8a9d 100644
--- a/pkgs/by-name/rk/rkflashtool/package.nix
+++ b/pkgs/by-name/rk/rkflashtool/package.nix
@@ -3,38 +3,31 @@
   stdenv,
   fetchurl,
   libusb1,
+  pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rkflashtool";
-  version = "5.1";
+  version = "6.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/rkflashtool/rkflashtool-${version}-src.tar.bz2";
-    sha256 = "0dbp1crw7pjav9gffrnskhkf0gxlj4xgp65clqhvfmv32460xb9c";
-  };
-
-  versionh = fetchurl {
-    url = "mirror://sourceforge/rkflashtool/version.h";
-    sha256 = "1mkcy3yyfaddhzg524hjnhvmwdmdfzbavib8d9p5y38pcqy8xgdp";
+    url = "mirror://sourceforge/rkflashtool/rkflashtool-${finalAttrs.version}-src.tar.bz2";
+    hash = "sha256-K8DsWAyqeQsK7mNDiKkRCkKbr0uT/yxPzj2atYP1Ezk=";
   };
 
   buildInputs = [ libusb1 ];
-
-  preBuild = ''
-    cp $versionh version.h
-  '';
+  nativeBuildInputs = [ pkg-config ];
 
   installPhase = ''
     mkdir -p $out/bin
     cp rkunpack rkcrc rkflashtool rkparameters rkparametersblock rkunsign rkmisc $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://sourceforge.net/projects/rkflashtool/";
     description = "Tools for flashing Rockchip devices";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
   };
-}
+})
