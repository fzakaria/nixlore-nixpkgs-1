From: "roconnor" <roconnor@r6.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecm: 7.0.4 -> 7.0.6
Date: Sat, 28 Dec 2024 22:22:32 +0000
Message-ID: <368938.patch.c1c2771ac6ce@nixpkgs.nixlore.dev>
In-Reply-To: <368938@nixpkgs.nixlore.dev>
References: <368938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368938/commits/c1c2771ac6ce7235a8c3e264a60ad72550704d23
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

INRIA seems to have moved from gforge to gitlab, so sources have been updated.

I also updated the license which was changed to gpl3 sometime ago.
The commit message says gpl3 or later, but the text of the COPYING does not.
I'm going with gpl3Only as gitlab says when viewing

    https://gitlab.inria.fr/zimmerma/ecm/-/blob/master/COPYING
---
 pkgs/by-name/ec/ecm/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
index e8c0ce289dc8..93d7b56c0d35 100644
--- a/pkgs/by-name/ec/ecm/package.nix
+++ b/pkgs/by-name/ec/ecm/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "ecm";
-  version = "7.0.4";
+  version = "7.0.6";
   name = "${pname}-${version}";
 in
 
@@ -16,10 +16,16 @@ stdenv.mkDerivation {
   inherit name;
 
   src = fetchurl {
-    url = "http://gforge.inria.fr/frs/download.php/file/36224/ecm-${version}.tar.gz";
-    sha256 = "0hxs24c2m3mh0nq1zz63z3sb7dhy1rilg2s1igwwcb26x3pb7xqc";
+    url = "https://gitlab.inria.fr/zimmerma/ecm/uploads/ad3e5019fef98819ceae58b78f4cce93/ecm-${version}.tar.gz";
+    hash = "sha256-fSDs5hq2ogrYXywYBkyr133Eapb/iUtSINuxbkZm6KU=";
   };
 
+  postPatch = ''
+    patchShebangs test.ecmfactor
+    patchShebangs test.ecm
+    substituteInPlace test.ecm --replace /bin/rm rm
+  '';
+
   # See https://trac.sagemath.org/ticket/19233
   configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-asm-redc";
 
@@ -33,8 +39,8 @@ stdenv.mkDerivation {
   meta = {
     description = "Elliptic Curve Method for Integer Factorization";
     mainProgram = "ecm";
-    license = lib.licenses.gpl2Plus;
-    homepage = "http://ecm.gforge.inria.fr/";
+    license = lib.licenses.gpl3Only;
+    homepage = "https://gitlab.inria.fr/zimmerma/ecm";
     maintainers = [ lib.maintainers.roconnor ];
     platforms = with lib.platforms; linux ++ darwin;
   };
