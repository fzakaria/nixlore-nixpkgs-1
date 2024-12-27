From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Fri, 27 Dec 2024 05:30:26 +0000
Message-ID: <368376.rc1898269588@nixpkgs.nixlore.dev>
In-Reply-To: <368376.rc1898184594@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev> <368376.rc1898184594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#discussion_r1898269588
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (
>        else
>          preBuild;
>  
> +    # Add Octave's shared objects to ld library path for some packages which
> +    # need to link their C/C++/Fortran code against Octave's internals.
> +    LD_LIBRARY_PATH = lib.makeLibraryPath nativeBuildInputs';
> +

ok -- sorry for all the posts. I just realized that can use `patches` in the octave builder adding `-L$(mkoctfile -p OCTLIBDIR)` to `LDFLAGS` in the makefile is sufficient.

should file an issue: https://github.com/ltfat/ltfat/issues

don't clobber ldflags.diff
```diffdiff --git a/pkgs/development/octave-modules/ltfat/default.nix b/pkgs/development/octave-modules/ltfat/default.nix
index 43fe020b322a..c5c48e0dc5e0 100644
--- a/pkgs/development/octave-modules/ltfat/default.nix
+++ b/pkgs/development/octave-modules/ltfat/default.nix
@@ -32,6 +32,11 @@ buildOctavePackage rec {
     jdk
   ];
 
+  patches = [
+    # add OCTLIBDIR to ldflags
+    ./octlibdir-ldflags.diff
+  ];
+
   meta = with lib; {
     name = "The Large Time-Frequency Analysis Toolbox";
     homepage = "https://octave.sourceforge.io/ltfat/index.html";
diff --git a/pkgs/development/octave-modules/ltfat/octlibdir-ldflags.diff b/pkgs/development/octave-modules/ltfat/octlibdir-ldflags.diff
new file mode 100644
index 000000000000..c73f5701b8a9
--- /dev/null
+++ b/pkgs/development/octave-modules/ltfat/octlibdir-ldflags.diff
@@ -0,0 +1,13 @@
+diff --git a/oct/Makefile_unix b/oct/Makefile_unix
+index 21e026b..c9d767a 100644
+--- a/oct/Makefile_unix
++++ b/oct/Makefile_unix
+@@ -36,7 +36,7 @@ endif
+ export CXXFLAGS := $(shell $(MKOCTFILE) -p CXXFLAGS) -std=gnu++11 -Wall -DLTFAT_LARGEARRAYS $(OPTCXXFLAGS)
+ # export is necessary, otherwise LFLAGS won't have any effect
+ # at least on Windows and on Mac
+-export LDFLAGS := -L$(shell $(MKOCTFILE) -p LIBDIR) $(FLIBS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FFTW_LIBS) 
++export LDFLAGS := -L$(shell $(MKOCTFILE) -p LIBDIR) -L$(shell $(MKOCTFILE) -p OCTLIBDIR) $(FLIBS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FFTW_LIBS)
+ undefine LFLAGS
+ unexport LFLAGS
+ 

```
