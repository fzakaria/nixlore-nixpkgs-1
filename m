From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] mfc9140cdncupswrapper: convert to fetchdeb
Date: Mon, 25 Nov 2024 23:30:18 +0000
Message-ID: <359152.patch.6751d403f116@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/6751d403f11625b7c71bead8c87d8a9637b517b8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix b/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
index c38b52618651..225b3a73f8a2 100644
--- a/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchurl
+, fetchdeb
 , dpkg
 , makeWrapper
 , coreutils
@@ -15,23 +15,21 @@ stdenv.mkDerivation rec {
   pname = "mfc9140cdncupswrapper";
   version = "1.1.4-0";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://download.brother.com/welcome/dlf100407/${pname}-${version}.i386.deb";
-    sha256 = "18aramgqgra1shdhsa75i0090hk9i267gvabildwsk52kq2b96c6";
+    hash = "sha256-ZZPDfIKdfEFBRSzUxOu/wIl5b+hh+b+bFb1wKXLZr3U=";
   };
 
-  unpackPhase = ''
-    dpkg-deb -x $src $out
-  '';
-
   nativeBuildInputs = [
-    dpkg
     makeWrapper
   ];
 
   dontBuild = true;
 
   installPhase = ''
+    mkdir -p $out
+    cp -r . $out/.
+
     lpr=${mfc9140cdnlpr}/opt/brother/Printers/mfc9140cdn
     dir=$out/opt/brother/Printers/mfc9140cdn
 
