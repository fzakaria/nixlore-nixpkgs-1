From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia_bin: version 1.11 pkg mode not working
Date: Wed, 23 Oct 2024 00:35:35 +0000
Message-ID: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to use the Pkg mode on julia_bin 1.11 (typing ] on the REPL).

### Steps To Reproduce
Steps to reproduce the behavior:
1. run julia on the terminal
2. press ]

### Expected behavior

It should just work. This feature is necessary to install packages.

### Screenshots
~~~
(v1.11) pkg> Unhandled Task ERROR: ArgumentError: Package REPLExt [e5eb5ef1-03cf-5
3a7-ae1d-5a66b08e832b] is required but does not seem to be installed:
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
    @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/Pkg_beforeload.jl:8 [inlined]
 [11] macro expansion
    @ ./lock.jl:273 [inlined]
 [12] load_pkg()
    @ REPL /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/Pkg_beforeload.jl:7
 [13] (::REPL.var"#119#137"{REPL.LineEdit.MIState, REPL.LineEditREPL, REPL.LineEdit.Prompt})()
    @ REPL /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/REPL/src/REPL.jl:1248
~~~

### Notify maintainers

@NickCao @wegank @thomasjm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350590
