From: "marnym" <marnym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Julia `withPackages` fails with packages outside of registry
Date: Tue, 09 Jan 2024 15:24:34 +0000
Message-ID: <279853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279853
X-GitHub-Login: marnym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When calling `julia.withPackages` with packages outside of `augmentedRegistry`, the derivation fails to build. Even though the package is fetched from GitHub.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Create `default.nix`
```nix
{ pkgs ? import <nixpkgs> { } }:

(pkgs.julia.withPackages.override {
  packageOverrides = {
    "CellFishing" = pkgs.fetchFromGitHub {
      owner = "bicycle1885";
      repo = "CellFishing.jl";
      rev = "fd9e437631ec9c6f924c69f9cee15ee58d284206";
      sha256 = "sha256-NniPwrQwp0QqFjWtMhbF0SkLc9n4HKEntcgpINqV5RU=";
    };
  };
}) [ "CellFishing" ]
```
2. Build the derivation

`nix-build -I nixpkgs=flake:github:NixOS/nixpkgs/nixos-unstable default.nix`

3. Notice failure

### Expected behavior

The derivation should build successfully. Since we have all the information we need. Because Julia supports adding packages with `Pkg.add(url="https://github.com/bicycle1885/CellFishing.jl.git")`, it is expected that this would work too.

### Additional context

#### Error logs
```
Resolving Julia packages with the following inputs
Julia: /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4
Registry: /nix/store/gxv9wz6knd4a651ydnn98bilk76anl1d-source
     Copying registry from `/nix/store/gxv9wz6knd4a651ydnn98bilk76anl1d-source`
      Copied registry `General` to `~/.julia/registries/General`
Resolving packages: CellFishing
Package overrides:
Dict("CellFishing" => "/nix/store/20biy8rmni7n8lppxs13nd2dqq7x32qq-CellFishing-repoified")
ERROR: The following package names could not be resolved:
 * CellFishing (not found in project, manifest or registry)
Stacktrace:
 [1] pkgerror(msg::String)
   @ Pkg.Types /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/Types.jl:69
 [2] ensure_resolved(ctx::Context, manifest::Pkg.Types.Manifest, pkgs::Vector{PackageSpec}; registry::Bool)
   @ Pkg.Types /nix/store/948q7s8iyrdccpqvi6z785njabcjd204-julia-1.9.4/share/julia/stdlib/v1.9/Pkg/src/Types.jl:1003
 [3] top-level scope
   @ none:39
```
After looking through the source code, the issue seems to be when calling [ensureResolved](https://github.com/NixOS/nixpkgs/blob/ea94f6b89327d96f0c23b61be473f020a7e73ab6/pkgs/development/julia-modules/package-closure.nix#L63). The reason for failure is that the UUID for the package is missing. For other dependencies, which exist in the registry, UUIDs are set correctly by the [project_deps_resolve](https://github.com/NixOS/nixpkgs/blob/ea94f6b89327d96f0c23b61be473f020a7e73ab6/pkgs/development/julia-modules/package-closure.nix#L60) function.

Could be solved by adding the necessary information from the `packageOverride` derivation to the registry if it doesn't exist in the `General` registry? What do you think?

### Notify maintainers

@thomasjm - worked on getting Julia environments to work in Nix

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279853
