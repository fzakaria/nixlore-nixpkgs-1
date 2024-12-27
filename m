From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Fri, 27 Dec 2024 04:28:51 +0000
Message-ID: <368376.rc1898236926@nixpkgs.nixlore.dev>
In-Reply-To: <368376.rc1898184594@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev> <368376.rc1898184594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#discussion_r1898236926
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

ok looking at the bundle in `oct/Makefile_unix` it seems to export `LDFLAGS`

```
export LDFLAGS := -L$(shell $(MKOCTFILE) -p LIBDIR) $(FLIBS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FFTW_LIBS)
```
and thru some experimentation when `LDFLAGS` are set I guess that overrides the flags used by `mkoctfile` because
```
make -f Makefile_unix comp_atrousfilterbank_td.oct
mkoctfile -strip -I../src/modules/libltfat/include -DNDEBUG -L../lib -lltfat comp_atrousfilterbank_td.cc
mkoctfile: stripping disabled on this platform
ld: library not found for -loctinterp
```
but just can comment out `LDFLAGS` in the makefile and then the command succeeds.

so this seems like an upstream issue.
