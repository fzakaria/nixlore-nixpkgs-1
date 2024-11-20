From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fltk: do not propagate fontconfig
Date: Wed, 20 Nov 2024 05:04:42 +0000
Message-ID: <357470.c2487459718@nixpkgs.nixlore.dev>
In-Reply-To: <357470@nixpkgs.nixlore.dev>
References: <357470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357470#issuecomment-2487459718
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the build failure is unrelated.

`logs/octavePackages.fits-x86_64-linux.log`
```
Sourcing write-required-octave-packages-hook.sh
Using writeRequiredOctavePackagesPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vxfmb12gnn2l03cmhs2aam1ldw4z33kg-fits-1.0.7.tar.gz
source root is fits-1.0.7
setting SOURCE_DATE_EPOCH to timestamp 1434021578 of file fits-1.0.7/src/save_fits_image_multi_ext.cc
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
save_fits_image_multi_ext.cc: In function 'octave_value_list Fsave_fits_image_multi_ext(const octave_value_list&, int)':
save_fits_image_multi_ext.cc:140:60: error: passing 'const NDArray' as 'this' argument discards qualifiers [-fpermissive]
  140 |     double * datap = const_cast<double*>( image.fortran_vec() );
      |                                           ~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Array-util.h:31,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/MSparse.h:31,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/MatrixType.h:33,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/mx-base.h:33,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Matrix.h:34,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/oct.h:33,
                 from save_fits_image_multi_ext.cc:19:
/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Array.h:666:20: note:   in call to 'T* Array<T, Alloc>::fortran_vec() [with T = double; Alloc = std::allocator<double>]'
  666 |   OCTARRAY_API T * fortran_vec ();
      |                    ^~~~~~~~~~~
save_fits_image.cc: In function 'octave_value_list Fsave_fits_image(const octave_value_list&, int)':
save_fits_image.cc:132:58: error: passing 'const NDArray' as 'this' argument discards qualifiers [-fpermissive]
  132 |   double * datap = const_cast<double*>( image.fortran_vec() );
      |                                         ~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Array-util.h:31,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/MSparse.h:31,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/MatrixType.h:33,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/mx-base.h:33,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Matrix.h:34,
                 from /nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/oct.h:33,
                 from save_fits_image.cc:19:
/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/../octave/Array.h:666:20: note:   in call to 'T* Array<T, Alloc>::fortran_vec() [with T = double; Alloc = std::allocator<double>]'
  666 |   OCTARRAY_API T * fortran_vec ();
      |                    ^~~~~~~~~~~
make: *** [Makefile:9: save_fits_image_multi_ext.oct] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:9: save_fits_image.oct] Error 1
make: Entering directory '/nix/store/glafhb9rjhjaqw2rsvgy5ixf6rsa5dr0-octave-9.2.0-fits-1.0.7/fits-1.0.7/src'
mkoctfile --verbose -Wall -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include -L/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/lib -lcfitsio read_fits_image.cc
mkoctfile --verbose -Wall -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include -L/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/lib -lcfitsio save_fits_image.cc
g++ -c  -fPIC -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/.. -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include  -pthread -fopenmp -g -O2  -Wall  -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include  read_fits_image.cc -o /build/oct-U1UdgV.o
g++ -c  -fPIC -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/.. -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include  -pthread -fopenmp -g -O2  -Wall  -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include  save_fits_image.cc -o /build/oct-SQ6FyX.o
mkoctfile --verbose -Wall -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include -L/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/lib -lcfitsio save_fits_image_multi_ext.cc
g++ -c  -fPIC -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/.. -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include  -pthread -fopenmp -g -O2  -Wall  -I/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/include  save_fits_image_multi_ext.cc -o /build/oct-JVCuLW.o
g++ -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave/.. -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include/octave-9.2.0/octave -I/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/include  -pthread -fopenmp -g -O2  -Wall -o read_fits_image.oct  /build/oct-U1UdgV.o   -L/nix/store/4wxzzyxdd8spr7frzkm64i94qbnlqpcx-cfitsio-4.4.1/lib -lcfitsio -shared -Wl,-Bsymbolic  -L/nix/store/kbq045vksc38ks3m16vf6qhi8kmaw3bv-octave-9.2.0/lib -shared -Wl,-Bsymbolic   
make: Leaving directory '/nix/store/glafhb9rjhjaqw2rsvgy5ixf6rsa5dr0-octave-9.2.0-fits-1.0.7/fits-1.0.7/src'

error: pkg: error running 'make' for the fits package
error: called from
    configure_make at line 117 column 9
    build at line 79 column 7
    pkg at line 744 column 7
```
