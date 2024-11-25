From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] mfc5890cncupswrapper: convert to fetchdeb
Date: Mon, 25 Nov 2024 23:30:16 +0000
Message-ID: <359152.patch.e02a8d775ff3@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/e02a8d775ff315e91dfe7b54822fb9c210f3d9a8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfc5890cncupswrapper/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix b/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
index 2b265498ac6d..6782ba1d2b67 100644
--- a/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchurl
+, fetchdeb
 , dpkg
 , makeWrapper
 , coreutils
@@ -15,23 +15,21 @@ stdenv.mkDerivation rec {
   pname = "mfc5890cncupswrapper";
   version = "1.1.2-2";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://download.brother.com/welcome/dlf006170/${pname}-${version}.i386.deb";
-    hash = "sha256-UOCwzB09/a1/2rliY+hTrslSvO5ztVj51auisPx7OIQ=";
+    hash = "sha256-phXfjaN8vFZiL4yNtjdd1D8p/TVvaYC6/nCK6OgSJFM=";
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
     lpr=${mfc5890cnlpr}/usr/local/Brother/Printer/mfc5890cn
     dir=$out/usr/local/Brother/Printer/mfc5890cn
 
