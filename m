From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xearch: refactor
Date: Sun, 09 Mar 2025 23:30:18 +0000
Message-ID: <388565.patch.8eee198e3cc4@nixpkgs.nixlore.dev>
In-Reply-To: <388565@nixpkgs.nixlore.dev>
References: <388565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388565/commits/8eee198e3cc461ea84ef1d860684dd477a217e77
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xearth/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index 080fc275d137..af1efc08bded 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -14,17 +14,16 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://xearth.org/${pname}-${version}.tar.gz";
-    sha256 = "bcb1407cc35b3f6dd3606b2c6072273b6a912cbd9ed1ae22fb2d26694541309c";
+    hash = "sha256-vLFAfMNbP23TYGssYHInO2qRLL2e0a4i+y0maUVBMJw=";
   };
 
-  postPatch = ''
-    sed -i '48i #include <stdlib.h>' gifout.c
-  '';
+  postPatch = "sed -i '48i #include <stdlib.h>' gifout.c";
 
   nativeBuildInputs = [
     imake
     gccmakedep
   ];
+
   buildInputs = [
     libXt
     libXext
@@ -35,12 +34,13 @@ stdenv.mkDerivation rec {
     "BINDIR=bin"
     "MANDIR=man/man1"
   ];
+
   installTargets = [
     "install"
     "install.man"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "sets the X root window to an image of the Earth";
     mainProgram = "xearth";
     homepage = "https://xearth.org";
@@ -49,13 +49,12 @@ stdenv.mkDerivation rec {
       correctly shaded for the current position of the Sun.
       By default, xearth updates the displayed image every  five  minutes.
     '';
-    maintainers = [ maintainers.mafo ];
+    maintainers = with lib.maintainers; [ mafo ];
     license = {
       fullName = "xearth license";
       url = "https://xearth.org/copyright.html";
       free = true;
     };
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-
 }
