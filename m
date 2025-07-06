From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: fix broken
Date: Sun, 06 Jul 2025 23:23:47 +0000
Message-ID: <423048.c3043135983@nixpkgs.nixlore.dev>
In-Reply-To: <423048@nixpkgs.nixlore.dev>
References: <423048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423048#issuecomment-3043135983
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423048`
Commit: `666ad10dfdc9abdbac0cc19a63181b60c8870c73`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- quantum-espresso
- wannier90

---

Error logs: `x86_64-linux`

wannier90
<pre>a - ws_distance.o
a - wannierise.o
a - plot.o
a - transport.o
a - sitesym.o
a - comms.o
ar: ../../libwannier.a: error reading wannier_lib.o: No such file or directory
make[1]: *** [../Makefile.2:76: ../../libwannier.a] Error 1
make[1]: Leaving directory '/build/source/src/obj'
make: *** [Makefile:40: lib] Error 2
make: *** Waiting for unfinished jobs....
echo gfortran
gfortran
gfortran '-shared'   constants.o io.o utility.o parameters.o hamiltonian.o overlap.o kmesh.o disentangle.o ws_distance.o wannierise.o plot.o transport.o sitesym.o comms.o wannier_lib.o -llapack -lblas -o ../../libwannier.so
make[1]: Leaving directory '/build/source/src/obj'
gfortran  -O3 -c ../postw90/gyrotropic.F90
gfortran  -O3 -c ../postw90/kpath.F90
gfortran  -O3 -c ../postw90/kslice.F90
gfortran ../postw90/postw90.F90   ws_distance.o parameters.o kmesh.o io.o comms.o utility.o get_oper.o constants.o postw90_common.o wan_ham.o spin.o dos.o berry.o gyrotropic.o  kpath.o kslice.o boltzwann.o geninterp.o -llapack -lblas -o ../../postw90.x
make[1]: Leaving directory '/build/source/src/objp'</pre>
