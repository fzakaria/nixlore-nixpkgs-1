From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mfc465cncupswrapper: convert to fetchdeb
Date: Mon, 25 Nov 2024 23:30:14 +0000
Message-ID: <359152.patch.ed7d87240610@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/ed7d8724061046b87fde0ee0e53a17a1d9c6b8ad
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfc465cncupswrapper/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mf/mfc465cncupswrapper/package.nix b/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
index c64e48a86ce8..401433b61928 100644
--- a/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchurl
+, fetchdeb
 , dpkg
 , makeWrapper
 , coreutils
@@ -15,23 +15,21 @@ stdenv.mkDerivation rec {
   pname = "mfc465cncupswrapper";
   version = "1.0.1-1";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://download.brother.com/welcome/dlf006134/${pname}-${version}.i386.deb";
-    sha256 = "59a62ed3cf10f1565c08ace55832bd48bd5034f7067662870edf7ff3bf0cb76a";
+    hash = "sha256-xkqpHFGnoStXIHScSZG7ssM4V8mD6GsE/h95H1bDfc8=";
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
     lpr=${mfc465cnlpr}/usr/local/Brother/Printer/mfc465cn
     dir=$out/usr/local/Brother/Printer/mfc465cn
     interpreter=${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2
