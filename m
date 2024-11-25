From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] mfc5890cnlpr: convert to fetchdeb
Date: Mon, 25 Nov 2024 23:30:15 +0000
Message-ID: <359152.patch.ddc67e29e2bf@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/ddc67e29e2bfdce19d44a575c821b751aa19de05
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfc5890cnlpr/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mf/mfc5890cnlpr/package.nix b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
index 7878d77afc04..63cad94718b1 100644
--- a/pkgs/by-name/mf/mfc5890cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
@@ -1,7 +1,7 @@
 { stdenv
 , a2ps
 , lib
-, fetchurl
+, fetchdeb
 , dpkg
 , makeWrapper
 , coreutils
@@ -16,23 +16,21 @@ stdenv.mkDerivation rec {
   pname = "mfc5890cnlpr";
   version = "1.1.2-2";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://download.brother.com/welcome/dlf006168/${pname}-${version}.i386.deb";
-    sha256 = "119h3s1p9pv83mrfv6cmxpc0v33xf8c9nw5clj9yafv3aizxy6dp";
+    hash = "sha256-8vm1rLqTzcsVVg9JvtQ5T8SiRV9LAccWDGIn0s9QhsE=";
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
     dir=$out/usr/local/Brother/Printer/mfc5890cn
 
     patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $dir/lpd/brmfc5890cnfilter
