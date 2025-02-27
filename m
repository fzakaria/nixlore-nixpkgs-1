From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blas (pkgsStatic)
Date: Thu, 27 Feb 2025 23:16:14 +0000
Message-ID: <372554.c2689324440@nixpkgs.nixlore.dev>
In-Reply-To: <372554@nixpkgs.nixlore.dev>
References: <372554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372554#issuecomment-2689324440
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work:
> 
> ```
> % nix-build -A pkgsStatic.blas
> /nix/store/aq8724faar2gsjn689s2zhz5l1lalp1x-blas-static-x86_64-unknown-linux-musl-3
> ```

On aarch64-darwin with master (ce7e63af1aa0248c82934b2e9b32756bb6a3176a), this fails for me when compiling gfortran. I'll make a separate issue for this if I can see what's going on. 

```
error: builder for '/nix/store/ghwc5g8ra1q16a1w02glwrviwvpjf99c-aarch64-apple-darwin-gfortran-14-20241116.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether we are using the GNU C++ compiler... yes
       > checking whether clang++ accepts -g... yes
       > checking whether g++ accepts -static-libstdc++ -static-libgcc... no
       > checking for aarch64-apple-darwin-gnatbind... no
       > checking for gnatbind... no
       > checking for aarch64-apple-darwin-gnatmake... no
       > checking for gnatmake... no
       > checking whether compiler driver understands Ada and is recent enough... no
       > checking for aarch64-apple-darwin-gdc... no
       > checking for gdc... no
       > checking whether the D compiler works... no
       > checking for cargo... no
       > checking how to compare bootstrapped objects... cmp --ignore-initial=16 $$f1 $$f2
       > checking for objdir... .libs
       > checking for the correct version of gmp.h... yes
       > checking for the correct version of mpfr.h... yes
       > checking for the correct version of mpc.h... yes
       > checking for the correct version of the gmp/mpfr libraries... yes
       > checking for the correct version of the mpc libraries... yes
       > checking for isl 0.15 or later... no
       > required isl version is 0.15 or later
       >  `c' language required by `objc'; enabling
       > configure: error:
       > The following requested languages could not be built: objc,obj-c++
       > Supported languages are: c,c,c++,fortran,go,jit,lto,m2,objc,obj-c++
       For full logs, run 'nix log /nix/store/ghwc5g8ra1q16a1w02glwrviwvpjf99c-aarch64-apple-darwin-gfortran-14-20241116.drv'.
error: 1 dependencies of derivation '/nix/store/bhzh8rz6k4ckmk71axral6rxmbr39ixy-aarch64-apple-darwin-gfortran-wrapper-14-20241116.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zgxb3rrh78vkmksisia3al3w19lzdmdy-openblas-static-aarch64-apple-darwin-0.3.29.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qv5drv3ln78k8s9d42h6alzp8agv6z5z-blas-static-aarch64-apple-darwin-3.drv' failed to build
```
