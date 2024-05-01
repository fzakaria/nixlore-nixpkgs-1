From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110: 1.10.2 -> 1.10.3
Date: Wed, 01 May 2024 06:48:53 +0000
Message-ID: <308070.r2033126823@nixpkgs.nixlore.dev>
In-Reply-To: <308070@nixpkgs.nixlore.dev>
References: <308070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308070#pullrequestreview-2033126823
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems some of the tests may be flaky

Result of `nixpkgs-review pr 308070` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- julia (julia-stable ,julia_110)
- julia-bin (julia-stable-bin ,julia_110-bin)
- labplot
```
error: builder for '/nix/store/5qkvlkq47lnrg9m18cfmq3yck41jhhp6-julia-bin-1.10.3.drv' failed with exit code 1;
       last 10 log lines:
       > Error in testset file:
       > Test Failed at /nix/store/qmbxymr953hs3yv59claaxxyc9l8m2c8-julia-bin-1.10.3/share/julia/test/file.jl:1696
       >   Expression: !(isnothing(Base.Filesystem.getgroupname(s.gid)))
       >
       > Error in testset file:
       > Test Failed at /nix/store/qmbxymr953hs3yv59claaxxyc9l8m2c8-julia-bin-1.10.3/share/julia/test/file.jl:1717
       >   Expression: !(isnothing(Base.Filesystem.getgroupname(s.gid)))
       >
       > ERROR: LoadError: Test run finished with errors
       > in expression starting at /nix/store/qmbxymr953hs3yv59claaxxyc9l8m2c8-julia-bin-1.10.3/share/julia/test/runtests.jl:95
       For full logs, run 'nix log /nix/store/5qkvlkq47lnrg9m18cfmq3yck41jhhp6-julia-bin-1.10.3.drv'.
error: builder for '/nix/store/v0jkgkkmjvrpcywhz3lf7sbki7yb5g0r-julia-1.10.3.drv' failed with exit code 2;
       last 10 log lines:
       >   Expression: !(isnothing(Base.Filesystem.getgroupname(s.gid)))
       >
       > Error in testset file:
       > Test Failed at /build/julia-1.10.3/test/file.jl:1717
       >   Expression: !(isnothing(Base.Filesystem.getgroupname(s.gid)))
       >
       > ERROR: LoadError: Test run finished with errors
       > in expression starting at /build/julia-1.10.3/test/runtests.jl:95
       > make[1]: *** [Makefile:30: all] Error 1
       > make: *** [Makefile:619: testall] Error 2
       For full logs, run 'nix log /nix/store/v0jkgkkmjvrpcywhz3lf7sbki7yb5g0r-julia-1.10.3.drv'.
error: 1 dependencies of derivation '/nix/store/6lj9fzxslkrccp5nx67h7d6brlql2p6x-cantor-23.08.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hs9rcj2dcp2mx9rgi3pw9xz1f9cp13r9-labplot-2.10.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/lz9phpcmb2xwbzsfcb51021l9jxcmkwc-review-shell.drv' failed to build
```
