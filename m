From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taktuk: cleanup
Date: Wed, 08 Jan 2025 11:23:04 +0000
Message-ID: <372102.patch.39be615ccd04@nixpkgs.nixlore.dev>
In-Reply-To: <372102@nixpkgs.nixlore.dev>
References: <372102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372102/commits/39be615ccd04d6e8b66e0043b5f209e9f19621f3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taktuk/package.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
index b9d7b8f773a3..bc4f95d1e4b3 100644
--- a/pkgs/by-name/ta/taktuk/package.nix
+++ b/pkgs/by-name/ta/taktuk/package.nix
@@ -1,23 +1,39 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  autoreconfHook,
+  fetchFromGitLab,
   perl,
+  buildPackages,
 }:
 
 stdenv.mkDerivation rec {
   version = "3.7.7";
   pname = "taktuk";
 
+  nativeBuildInputs = [
+    autoreconfHook
+    perl # pod2man pod2html
+  ];
+
   buildInputs = [ perl ];
 
-  src = fetchurl {
-    url = "https://gforge.inria.fr/frs/download.php/33412/${pname}-${version}.tar.gz";
-    sha256 = "0w0h3ynlcxvq2nzm8hkj20g0805ww3vkw53g0qwj7wvp7p3gcvnr";
+  src = fetchFromGitLab {
+    domain = "gitlab.inria.fr";
+    owner = "taktuk";
+    repo = "taktuk";
+    rev = "dcd763e389a414f540b43674cbc63752176f1ce3"; # does not tag releases
+    hash = "sha256-CerOBn1VDiKFLaW2WXv6wLxfcqy1H3dlF70lrequbog=";
   };
 
   preBuild = ''
-    substituteInPlace ./taktuk --replace "/usr/bin/perl" "${perl}/bin/perl"
+    substituteInPlace ./taktuk --replace-fail "/usr/bin/perl" "${lib.getExe buildPackages.perl}"
+  '';
+
+  enableParallelBuilding = true;
+
+  preFixup = ''
+    substituteInPlace ./taktuk --replace-fail "${lib.getExe buildPackages.perl}" "/usr/bin/env perl"
   '';
 
   meta = {
@@ -31,7 +47,8 @@ stdenv.mkDerivation rec {
       network to transport commands and perform I/Os multiplexing. It doesn't
       require any specific software on the nodes thanks to a self-propagation
       algorithm.'';
-    homepage = "http://taktuk.gforge.inria.fr/";
+    homepage = "https://taktuk.gitlabpages.inria.fr/";
+    changelog = "https://gitlab.inria.fr/taktuk/taktuk/-/blob/HEAD/ChangeLog";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.bzizou ];
     platforms = lib.platforms.linux;
