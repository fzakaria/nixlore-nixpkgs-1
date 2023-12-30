From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages` fails to build environment
Date: Sat, 30 Dec 2023 14:14:57 +0000
Message-ID: <277410.c1872535788@nixpkgs.nixlore.dev>
In-Reply-To: <277410@nixpkgs.nixlore.dev>
References: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410#issuecomment-1872535788
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I've found another failing case, unrelated to the previous (it fails with PR #277618)
```julia
nix run --impure --expr 'with import ./. {}; (julia_19.withPackages [ "ImageView" "Images" "TestImages" ])'
error: builder for '/nix/store/vwpfy2kwyyf6nk2bifvpc06yb55khzwq-julia-depot.drv' failed with exit code 1;
       last 10 log lines:
       >  [3] precompile(pkgs::Vector{Pkg.Types.PackageSpec}; io::Base.TTY, kwargs::Base.Pairs{Symbol, Union{}, Tuple{}, NamedTuple{(), Tuple{}}})
       >    @ Pkg.API /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/API.jl:156
       >  [4] precompile(pkgs::Vector{Pkg.Types.PackageSpec})
       >    @ Pkg.API /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/API.jl:145
       >  [5] precompile(; name::Nothing, uuid::Nothing, version::Nothing, url::Nothing, rev::Nothing, path::Nothing, mode::Pkg.Types.PackageMode, subdir::Nothing, kwargs::Base.Pairs{Symbol, Union{}, Tuple{}, NamedTuple{(), Tuple{}}})
       >    @ Pkg.API /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/API.jl:171
       >  [6] precompile()
       >    @ Pkg.API /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/API.jl:162
       >  [7] top-level scope
       >    @ none:21
       For full logs, run 'nix log /nix/store/vwpfy2kwyyf6nk2bifvpc06yb55khzwq-julia-depot.drv'.
error: 1 dependencies of derivation '/nix/store/071dfr0s9x559m88xy0yglra24w4ps80-julia-1.9.4-env.drv' failed to build
```
It fails to build `ImageView`, likely for the reason I reported in PR #225513
