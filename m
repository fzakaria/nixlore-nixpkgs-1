From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {yoda,lhapdf,fastnlo-toolkit}: fix and enable strictDeps
Date: Fri, 20 Dec 2024 00:46:33 +0000
Message-ID: <366449.c2556030710@nixpkgs.nixlore.dev>
In-Reply-To: <366449@nixpkgs.nixlore.dev>
References: <366449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366449#issuecomment-2556030710
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to move around more inputs to make python bindings build:
```diff
diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index d43cc2698c1b..db79f1be9f83 100644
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
@@ -35,25 +34,18 @@ stdenv.mkDerivation rec {
     ./yoda2_support.patch
   ];
 
-  buildInputs =
-    [
-      boost
-      gfortran
-      gfortran.cc.lib
-      lhapdf
-      yoda
-    ]
-    ++ lib.optional withPython python
-    ++ lib.optional (withPython && python.isPy3k) ncurses;
+  nativeBuildInputs = [
+    lhapdf
+    yoda
+  ] ++ lib.optional withPython python;
+  buildInputs = [
+    boost
+    lhapdf
+    yoda
+  ] ++ lib.optional withPython python ++ lib.optional (withPython && python.isPy3k) ncurses;
 
-  propagatedBuildInputs =
-    [
-      zlib
-    ]
-    ++ lib.optional withPython [
-      swig
-      python.pkgs.distutils
-    ];
+  propagatedNativeBuildInputs = lib.optional withPython [ swig ];
+  propagatedBuildInputs = [ zlib ] ++ lib.optional withPython [ python.pkgs.distutils ];
 
   preConfigure = ''
     substituteInPlace ./fastnlotoolkit/Makefile.in \
@@ -64,9 +56,7 @@ stdenv.mkDerivation rec {
     chmod +x check/fnlo-tk-stattest.pl.in
   '';
 
-  configureFlags = [
-    "--with-yoda=${yoda}"
-  ] ++ lib.optional withPython "--enable-pyext";
+  configureFlags = [ "--with-yoda=${yoda}" ] ++ lib.optional withPython "--enable-pyext";
 
   enableParallelBuilding = true;
 
@@ -84,6 +74,8 @@ stdenv.mkDerivation rec {
   # Use a workaround from https://github.com/swig/swig/issues/1538
   env.CXXFLAGS = "-D_LIBCPP_ENABLE_CXX17_REMOVED_FEATURES";
 
+  strictDeps = true;
+
   meta = with lib; {
     homepage = "http://fastnlo.hepforge.org";
     description = "Fast pQCD calculations for hadron-induced processes";
```
