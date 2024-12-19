From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fastnlo-toolkit: fix and enable strictDeps
Date: Thu, 19 Dec 2024 07:48:26 +0000
Message-ID: <366449.patch.5b93a4e3759d@nixpkgs.nixlore.dev>
In-Reply-To: <366449@nixpkgs.nixlore.dev>
References: <366449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366449/commits/5b93a4e3759db4699c15ccbd4cef636017a95840
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove the currently unused gfortran inputs.

Co-Authored-By: veprbl <veprbl@gmail.com>
---
 pkgs/by-name/fa/fastnlo-toolkit/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index d43cc2698c1b..77c605f5d363 100644
--- a/pkgs/by-name/fa/fastnlo-toolkit/package.nix
+++ b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   boost,
-  gfortran,
   lhapdf,
   ncurses,
   perl,
@@ -35,23 +34,26 @@ stdenv.mkDerivation rec {
     ./yoda2_support.patch
   ];
 
+  nativeBuildInputs = [
+    lhapdf # lhapdf-config
+    yoda # yoda-config
+  ] ++ lib.optional withPython python;
+
   buildInputs =
     [
       boost
-      gfortran
-      gfortran.cc.lib
       lhapdf
       yoda
     ]
     ++ lib.optional withPython python
     ++ lib.optional (withPython && python.isPy3k) ncurses;
 
+  propagatedNativeBuildInputs = lib.optional withPython [ swig ];
   propagatedBuildInputs =
     [
       zlib
     ]
     ++ lib.optional withPython [
-      swig
       python.pkgs.distutils
     ];
 
@@ -68,6 +70,8 @@ stdenv.mkDerivation rec {
     "--with-yoda=${yoda}"
   ] ++ lib.optional withPython "--enable-pyext";
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   doCheck = true;
