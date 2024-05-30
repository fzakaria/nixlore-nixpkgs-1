From: "nick4f42" <nick4f42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: julia.withPackages: git "detected dubious ownership in repository"
Date: Thu, 30 May 2024 13:16:50 +0000
Message-ID: <315890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315890
X-GitHub-Login: nick4f42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```shell
nix build --impure --expr '(import (builtins.getFlake "github:nixos/nixpkgs/3a462d77b27fd2d92acfa23196eee03e3a117d27") {}).julia.withPackages ["StaticArrays"]'
```
### Build log

Build log
```
Building Julia depot and project with the following inputs
Julia: /nix/store/bqjmh8csw5g0a6kmqx93lc2szcmxh9f9-julia-1.10.3-wrapped
Registry: /nix/store/srw32my615r61g8r04zdny7q9apq4a59-minimal-julia-registry
Overrides /nix/store/k075qrrjb88dgrg4p9ssj6lzgaypa0n1-Overrides.toml
     Copying registry from `/nix/store/srw32my615r61g8r04zdny7q9apq4a59-minimal-julia-registry`
      Copied registry `General` to `/nix/store/ixgprhsljd3ff35y93rjw5irfslaxbij-julia-depot/depot/registries/General`
Adding packages: StaticArrays
   Resolving package versions...
     Cloning [90137ffa-7385-5640-81b9-e52037218182] StaticArrays from file:///nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1
fatal: detected dubious ownership in repository at '/nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1/.git'
To add an exception for this directory, call:

	git config --global --add safe.directory /nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1/.git
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
ERROR: The command `git clone --quiet file:///nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1 /nix/store/ixgprhsljd3ff35y93rjw5irfslaxbij-julia-depot/depot/clones/90137ffa-7385-5640-81b9-e52037218182` failed, error: ProcessFailedException(Base.Process[Process(`git clone --quiet file:///nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1 /nix/store/ixgprhsljd3ff35y93rjw5irfslaxbij-julia-depot/depot/clones/90137ffa-7385-5640-81b9-e52037218182`, ProcessExited(128))])
Stacktrace:
  [1] pkgerror(msg::String)
    @ Pkg.Types /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Types.jl:70
  [2] clone(io::Base.TTY, url::String, source_path::String; header::String, credentials::Nothing, kwargs::@Kwargs{isbare::Bool})
    @ Pkg.GitTools /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:116
  [3] clone
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:88 [inlined]
  [4] #ensure_clone#2
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:74 [inlined]
  [5] ensure_clone
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:70 [inlined]
  [6] install_git(io::Base.TTY, uuid::Base.UUID, name::String, hash::Base.SHA1, urls::Set{String}, version_path::String)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:678
  [7] download_source(ctx::Pkg.Types.Context; readonly::Bool)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:905
  [8] download_source
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:791 [inlined]
  [9] add(ctx::Pkg.Types.Context, pkgs::Vector{Pkg.Types.PackageSpec}, new_git::Set{Base.UUID}; preserve::Pkg.Types.PreserveLevel, platform::Base.BinaryPlatforms.Platform)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:1390
 [10] add
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:1377 [inlined]
 [11] add(ctx::Pkg.Types.Context, pkgs::Vector{Pkg.Types.PackageSpec}; preserve::Pkg.Types.PreserveLevel, platform::Base.BinaryPlatforms.Platform, kwargs::@Kwargs{io::Base.TTY})
    @ Pkg.API /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:278
 [12] add(pkgs::Vector{Pkg.Types.PackageSpec}; io::Base.TTY, kwargs::@Kwargs{preserve::Pkg.Types.PreserveLevel})
    @ Pkg.API /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:159
 [13] #add#25
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:147 [inlined]
 [14] top-level scope
    @ none:17

caused by: failed process: Process(`git clone --quiet file:///nix/store/1jwwz00pk2w8s18jlngia3m5jz3clgdx-julia-StaticArrays-1.8.1 /nix/store/ixgprhsljd3ff35y93rjw5irfslaxbij-julia-depot/depot/clones/90137ffa-7385-5640-81b9-e52037218182`, ProcessExited(128)) [128]

Stacktrace:
  [1] pipeline_error
    @ ./process.jl:565 [inlined]
  [2] run(::Base.CmdRedirect; wait::Bool)
    @ Base ./process.jl:480
  [3] run
    @ ./process.jl:477 [inlined]
  [4] clone(io::Base.TTY, url::String, source_path::String; header::String, credentials::Nothing, kwargs::@Kwargs{isbare::Bool})
    @ Pkg.GitTools /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:114
  [5] clone
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:88 [inlined]
  [6] #ensure_clone#2
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:74 [inlined]
  [7] ensure_clone
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/GitTools.jl:70 [inlined]
  [8] install_git(io::Base.TTY, uuid::Base.UUID, name::String, hash::Base.SHA1, urls::Set{String}, version_path::String)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:678
  [9] download_source(ctx::Pkg.Types.Context; readonly::Bool)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:905
 [10] download_source
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:791 [inlined]
 [11] add(ctx::Pkg.Types.Context, pkgs::Vector{Pkg.Types.PackageSpec}, new_git::Set{Base.UUID}; preserve::Pkg.Types.PreserveLevel, platform::Base.BinaryPlatforms.Platform)
    @ Pkg.Operations /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:1390
 [12] add
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/Operations.jl:1377 [inlined]
 [13] add(ctx::Pkg.Types.Context, pkgs::Vector{Pkg.Types.PackageSpec}; preserve::Pkg.Types.PreserveLevel, platform::Base.BinaryPlatforms.Platform, kwargs::@Kwargs{io::Base.TTY})
    @ Pkg.API /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:278
 [14] add(pkgs::Vector{Pkg.Types.PackageSpec}; io::Base.TTY, kwargs::@Kwargs{preserve::Pkg.Types.PreserveLevel})
    @ Pkg.API /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:159
 [15] #add#25
    @ /nix/store/4k3rnx1d5l5fqlx4n4gg9yxjy7d2vvvx-julia-1.10.3/share/julia/stdlib/v1.10/Pkg/src/API.jl:147 [inlined]
 [16] top-level scope
    @ none:17
```
### Additional context

Out of the few packages I've tried installing using `withPackages`, all of them failed with "detected dubious ownership in repository". It builds successfully if I use the commit that introduced `withPackages`:
```shell
nix build --impure --expr '(import (builtins.getFlake "github:nixos/nixpkgs/36bf6afd42e755bf51ce9678ce2710e1b1d68f99") {}).julia.withPackages ["StaticArrays"]'
```
### Notify maintainers

- @thomasjm
- @NickCao
- @joshniemela

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.91, NixOS, 23.11 (Tapir), 23.11.20240522.4639777`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315890
