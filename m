From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Mon, 15 Jul 2024 18:08:21 +0000
Message-ID: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to use `mpi4py` as a dependency for a certain Python package, and I encountered a segmentation fault (the details of it don't matter now). I then read the expression of `mpi4py`:

https://github.com/NixOS/nixpkgs/blob/be6ca51c35ce13ea1b8365aa95946f3643b58db2/pkgs/development/python-modules/mpi4py/default.nix

And it is very weird! Since when do we need to run `setup.py` like that as if it's the dawn of Nixpkgs? Also, the build log reflects there's a build error which is ignored. Quoting part of [the latest build log from Hydra](https://cache.nixos.org/log/syd7advz9p0kgqzzswh41sl1bca3yd8f-python3.12-mpi4py-3.1.6.drv):

```
checking for library 'lmpe' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -llmpe -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -llmpe: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
building 'mpe' dylib library
creating build/temp.linux-x86_64-cpython-312
creating build/temp.linux-x86_64-cpython-312/src
creating build/temp.linux-x86_64-cpython-312/src/lib-pmpi
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c src/lib-pmpi/mpe.c -o build/temp.linux-x86_64-cpython-312/src/lib-pmpi/mpe.o
creating build/lib.linux-x86_64-cpython-312/mpi4py/lib-pmpi
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -Wl,--no-as-needed build/temp.linux-x86_64-cpython-312/src/lib-pmpi/mpe.o -o build/lib.linux-x86_64-cpython-312/mpi4py/lib-pmpi/libmpe.so
checking for library 'vt-mpi' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt-mpi -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt-mpi: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
checking for library 'vt.mpi' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt.mpi -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt.mpi: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
building 'vt' dylib library
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c src/lib-pmpi/vt.c -o build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -Wl,--no-as-needed build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt.o -o build/lib.linux-x86_64-cpython-312/mpi4py/lib-pmpi/libvt.so
checking for library 'vt-mpi' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt-mpi -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt-mpi: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
checking for library 'vt.mpi' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt.mpi -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt.mpi: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
building 'vt-mpi' dylib library
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c src/lib-pmpi/vt-mpi.c -o build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt-mpi.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -Wl,--no-as-needed build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt-mpi.o -o build/lib.linux-x86_64-cpython-312/mpi4py/lib-pmpi/libvt-mpi.so
checking for library 'vt-hyb' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt-hyb -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt-hyb: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
checking for library 'vt.ompi' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -lvt.ompi -o _configtest
/nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lvt.ompi: No such file or directory
collect2: error: ld returned 1 exit status
failure.
removing: _configtest.c _configtest.o
building 'vt-hyb' dylib library
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -c src/lib-pmpi/vt-hyb.c -o build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt-hyb.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -Wl,--no-as-needed build/temp.linux-x86_64-cpython-312/src/lib-pmpi/vt-hyb.o -o build/lib.linux-x86_64-cpython-312/mpi4py/lib-pmpi/libvt-hyb.so
running build_ext
MPI configuration: [mpi] from 'mpi.cfg'
MPI C compiler:    /nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc
MPI C++ compiler:  /nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicxx
MPI F compiler:    /nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpifort
MPI F90 compiler:  /nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpif90
MPI F77 compiler:  /nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpif77
checking for dlopen() availability ...
checking for header 'dlfcn.h' ...
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
success!
checking for library 'dl' ...
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
gcc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -ldl -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'dlopen' ...
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
gcc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -ldl -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
building 'mpi4py.dl' extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -DHAVE_DLFCN_H=1 -DHAVE_DLOPEN=1 -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c src/dynload.c -o build/temp.linux-x86_64-cpython-312/src/dynload.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib build/temp.linux-x86_64-cpython-312/src/dynload.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -ldl -o build/lib.linux-x86_64-cpython-312/mpi4py/dl.cpython-312-x86_64-linux-gnu.so
checking for MPI compile and link ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for missing MPI functions/symbols ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
checking for function 'MPI_Type_create_f90_integer' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Type_create_f90_real' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Type_create_f90_complex' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Status_c2f' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Status_f2c' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc _configtest.o -L/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -Lbuild/temp.linux-x86_64-cpython-312 -Wl,--enable-new-dtags,-rpath,/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for symbol 'MPI_LB' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
In file included from _configtest.c:2:
_configtest.c: In function ‘main’:
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/include/mpi.h:330:65: error: static assertion failed: "MPI_LB was removed in MPI-3.0.  Use MPI_Type_create_resized instead."
  330 | #define THIS_SYMBOL_WAS_REMOVED_IN_MPI30(symbol, new_symbol) 0; _Static_assert(0, #symbol " was removed in MPI-3.0.  Use " #new_symbol " instead.")
      |                                                                 ^~~~~~~~~~~~~~
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/include/mpi.h:1156:24: note: in expansion of macro ‘THIS_SYMBOL_WAS_REMOVED_IN_MPI30’
 1156 | #        define MPI_LB THIS_SYMBOL_WAS_REMOVED_IN_MPI30(MPI_LB, MPI_Type_create_resized);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
_configtest.c:5:23: note: in expansion of macro ‘MPI_LB’
    5 |   MPI_Datatype s; s = MPI_LB; (void)s;
      |                       ^~~~~~
failure.
removing: _configtest.c _configtest.o
checking for symbol 'MPI_UB' ...
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36/include -fPIC -I/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/include/python3.12 -c _configtest.c -o _configtest.o
In file included from _configtest.c:2:
_configtest.c: In function ‘main’:
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/include/mpi.h:330:65: error: static assertion failed: "MPI_UB was removed in MPI-3.0.  Use MPI_Type_create_resized instead."
  330 | #define THIS_SYMBOL_WAS_REMOVED_IN_MPI30(symbol, new_symbol) 0; _Static_assert(0, #symbol " was removed in MPI-3.0.  Use " #new_symbol " instead.")
      |                                                                 ^~~~~~~~~~~~~~
/nix/store/4hw0zym4ly57jflgvhq4f5mzhj5kwkff-openmpi-4.1.6-dev/include/mpi.h:1155:24: note: in expansion of macro ‘THIS_SYMBOL_WAS_REMOVED_IN_MPI30’
 1155 | #        define MPI_UB THIS_SYMBOL_WAS_REMOVED_IN_MPI30(MPI_UB, MPI_Type_create_resized);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
_configtest.c:5:23: note: in expansion of macro ‘MPI_UB’
    5 |   MPI_Datatype s; s = MPI_UB; (void)s;
      |                       ^~~~~~
failure.
```

## Description of changes

This PR packages mpi4py in 2024 standards, updates it so no errors appear in the build, and enables tests in h5py.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327444
base-commit: 506413910e33863f6c5358c40bca2ed53b3ab597
