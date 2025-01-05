From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xmlformat: switch to someth2say's fork
Date: Sun, 05 Jan 2025 21:36:25 +0000
Message-ID: <371266.patch.8061d426132e@nixpkgs.nixlore.dev>
In-Reply-To: <371266@nixpkgs.nixlore.dev>
References: <371266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371266/commits/8061d426132e2742be812f5e91f75d380a751536
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index c42d0c60b7f6..817e3654385c 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -1,16 +1,18 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   perl,
 }:
 stdenv.mkDerivation rec {
   pname = "xmlformat";
-  version = "1.04";
+  version = "1.9-unstable-2021-09-15";
 
-  src = fetchurl {
-    url = "http://www.kitebird.com/software/xmlformat/xmlformat-${version}.tar.gz";
-    sha256 = "1vwgzn4ha0az7dx0cyc6dx5nywwrx9gxhyh08mvdcq27wjbh79vi";
+  src = fetchFromGitHub {
+    owner = "someth2say";
+    repo = "xmlformat";
+    rev = "15a22213b341ab2800806f052a32d29898fecaad";
+    hash = "sha256-XCjvGeMerSqyMaVEu6EvLuwgsOxZ/v6ahgFCbzRqC7w=";
   };
 
   buildInputs = [ perl ];
@@ -20,15 +22,14 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ./xmlformat.pl $out/bin/xmlformat
-    cp ./LICENSE $out/
+    cp bin/xmlformat.pl $out/bin/xmlformat
   '';
 
   meta = {
     description = "Configurable formatter (or 'pretty-printer') for XML documents";
     mainProgram = "xmlformat";
-    homepage = "http://www.kitebird.com/software/xmlformat/";
-    license = lib.licenses.bsd3;
+    homepage = "https://github.com/someth2say/xmlformat";
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
   };
 }
