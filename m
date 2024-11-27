From: "sceptri" <sceptri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Wed, 27 Nov 2024 10:10:21 +0000
Message-ID: <350590.c2503463732@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2503463732
X-GitHub-Login: sceptri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this error using **juiia-bin** (`julia-bin`) from unstable - using only `julia`, everything works OK:
```bash
[sceptri@workstation:~]$ nix-shell -p '(import <nixos-unstable> {}).julia-bin'

[nix-shell:~]$ julia
               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.11.1 (2024-10-16)
 _/ |\__'_|_|_|\__'_|  |  Official https://julialang.org/ release
|__/                   |

(@v1.11) pkg> Unhandled Task ERROR: ArgumentError: Package REPLExt [e5eb5ef1-03cf-53a7-ae1d-5a66b08e832b] is required but does not seem to be installed:
 - Run `Pkg.instantiate()` to install all recorded dependencies.

Stacktrace:
  [1] _require(pkg::Base.PkgId, env::Nothing)
    @ Base ./loading.jl:2438
  [2] __require_prelocked(uuidkey::Base.PkgId, env::Nothing)
    @ Base ./loading.jl:2315
  [3] #invoke_in_world#3
    @ ./essentials.jl:1089 [inlined]
  [4] invoke_in_world
    @ ./essentials.jl:1086 [inlined]
  [5] _require_prelocked
    @ ./loading.jl:2302 [inlined]
  [6] _require_prelocked
    @ ./loading.jl:2301 [inlined]
  [7] macro expansion
    @ ./loading.jl:2602 [inlined]
  [8] macro expansion
    @ ./lock.jl:273 [inlined]
  [9] require_stdlib(package_uuidkey::Base.PkgId, ext::String)
    @ Base ./loading.jl:2557
 [10] macro expansion
    @ /nix/store/jvm01dqqvsh5rxjl50dvs73mawzsx9yi-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/Pkg_beforeload.jl:8 [inlined]
 [11] macro expansion
    @ ./lock.jl:273 [inlined]
 [12] load_pkg()
    @ REPL /nix/store/jvm01dqqvsh5rxjl50dvs73mawzsx9yi-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/Pkg_beforeload.jl:7
 [13] (::REPL.var"#119#137"{REPL.LineEdit.MIState, REPL.LineEditREPL, REPL.LineEdit.Prompt})()
    @ REPL /nix/store/jvm01dqqvsh5rxjl50dvs73mawzsx9yi-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/REPL.jl:1248
(@v1.11) pkg> 
```
