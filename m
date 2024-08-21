From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpy_2: 2.0.0 -> 2.0.1
Date: Wed, 21 Aug 2024 07:08:32 +0000
Message-ID: <329147.c2301296611@nixpkgs.nixlore.dev>
In-Reply-To: <329147@nixpkgs.nixlore.dev>
References: <329147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329147#issuecomment-2301296611
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke `python312Packages.numba`.
```
building 'numba._helperlib' extension
creating build/temp.linux-x86_64-cpython-312/numba/cext
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/hj602nhxf56j0avbs8j5l9nfa2ngfvg0-libxcrypt-4.4.36/include -fPIC -I/nix/store/z2snigxrrg03xp3v9p9grp2n8xmgy>
In file included from numba/_helpermod.c:23:
numba/_helperlib.c: In function ‘numba_cpowf’:
numba/_helperlib.c:22:44: error: ‘I’ undeclared (first use in this function)
   22 |     #define _complex_float_ctor(r, i) (r + I * i)
      |                                            ^
numba/_helperlib.c:147:12: note: in expansion of macro ‘_complex_float_ctor’
  147 |     *out = _complex_float_ctor((float) _out.real, (float) _out.imag);
      |            ^~~~~~~~~~~~~~~~~~~
numba/_helperlib.c:22:44: note: each undeclared identifier is reported only once for each function it appears in
   22 |     #define _complex_float_ctor(r, i) (r + I * i)
      |                                            ^
numba/_helperlib.c:147:12: note: in expansion of macro ‘_complex_float_ctor’
  147 |     *out = _complex_float_ctor((float) _out.real, (float) _out.imag);
      |            ^~~~~~~~~~~~~~~~~~~
error: command '/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel
```
