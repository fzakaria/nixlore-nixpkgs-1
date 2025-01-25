From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmpk: 0.8.8 -> 0.9.1
Date: Sat, 25 Jan 2025 09:55:21 +0000
Message-ID: <376633.patch.f7f9e973fd33@nixpkgs.nixlore.dev>
In-Reply-To: <376633@nixpkgs.nixlore.dev>
References: <376633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376633/commits/f7f9e973fd3356fc8eb110090155e46585136bfe
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmpk/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vm/vmpk/package.nix b/pkgs/by-name/vm/vmpk/package.nix
index 2920105542cc..3804ea818abf 100644
--- a/pkgs/by-name/vm/vmpk/package.nix
+++ b/pkgs/by-name/vm/vmpk/package.nix
@@ -4,36 +4,35 @@
   fetchurl,
   cmake,
   pkg-config,
-  qt5,
-  libsForQt5,
+  qt6,
+  qt6Packages,
   docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vmpk";
-  version = "0.8.8";
+  version = "0.9.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-+NjTcszb1KXGynIcCf4IEDvN4f8pgXtR1TksxGR5ZHQ=";
+    hash = "sha256-O/uIg1Wq6Hwt7J5AkoXQshBhrKrQdfVTbb8qr7ttSNw=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt5.qttools
+    qt6.qttools
     docbook-xsl-nons
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.drumstick
-    qt5.qtx11extras
+    qt6Packages.drumstick
   ];
 
   postInstall = ''
     # vmpk drumstickLocales looks here:
-    ln -s ${libsForQt5.drumstick}/share/drumstick $out/share/
+    ln -s ${qt6Packages.drumstick}/share/drumstick $out/share/
   '';
 
   meta = with lib; {
