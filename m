From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ngsolve: init at 6.2.2501
Date: Tue, 12 Nov 2024 14:43:56 +0000
Message-ID: <355449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355449
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

close [[request for ngsolve](https://github.com/NixOS/nixpkgs/issues/231250)](https://github.com/NixOS/nixpkgs/issues/231250)

ngsolve is a Finite element software that intergate with netgen.

It can be used as a
1. netgen plugin via sourcing into the ngsolve.tcl script under PATH.
2. python module intergates with netgen-mesher and other gui frontend like webgui-jupyter-widgets https://github.com/NixOS/nixpkgs/pull/389452
3. wrapped g++ compiler: ngscxx/ngsld
4. wrapped python interpreter: ngspy

Typical use case

1. via systemPackages
```nix
{
    environment.systemPackages = with pkgs; [ ngsolve ];
}
```
2. via pythonModules
```nix
{
...
  devShells = {
    default = pkgs.mkShell {
      packages = pkgs.jupyter.withPackages (
        ps: with ps; [
          ngsolve
          matplotlib
          ipykernel
          webgui-jupyter-widget
        ]
      );
    };
  };
}
```
Difference from the official build of ngsolve:
1. official build of ngsolve bundles unfree intel pardiso solver while nixpkgs#ngsolve use mumps built with mpi as the priority choice.
4. official build support windows/linux/macos while this build only support linux platfrom. Pr for macos support is welcomed.

Note: the solver preferrence of ngsolve:
superLu(upstream work in progress) >pardiso (unfree) > mumps(nixpkgs#mumps_par) > sparsecholesky (builtin) > umfpack (depend on nixpkgs#suitesparse)

Test examples:
env: either in python-env or install via `nix profile install github:qbisi/nixpkgs/ngsolve#ngsolve`
run this poission.py code with `netgen poisson.py` (gui required or for ssh x11 run with `nixGL netgen poission.py`)
```python
# solve the Poisson equation -Delta u = f
# with Dirichlet boundary condition u = 0
from ngsolve import *
import sys

# from netgen.geom2d import unit_square

ngsglobals.msg_level = 1

# generate a triangular mesh of mesh-size 0.2
mesh = Mesh(unit_square.GenerateMesh(maxh=0.2))

# H1-conforming finite element space
fes = H1(mesh, order=3, dirichlet=[1,2,3,4])

# define trial- and test-functions
u = fes.TrialFunction()
v = fes.TestFunction()

# the right hand side
f = LinearForm(fes)
f += 32 * (y*(1-y)+x*(1-x)) * v * dx

# the bilinear-form 
a = BilinearForm(fes, symmetric=True)
a += grad(u)*grad(v)*dx

a.Assemble()
f.Assemble()

# the solution field 
gfu = GridFunction(fes)
gfu.vec.data = a.mat.Inverse(fes.FreeDofs(), inverse="sparsecholesky") * f.vec
# print (u.vec)


# plot the solution (netgen-gui only)
# print(help(Draw))
Draw (gfu)
# Draw (-grad(gfu), mesh, "Flux")

exact = 16*x*(1-x)*y*(1-y)
print ("L2-error:", sqrt (Integrate ( (gfu-exact)*(gfu-exact), mesh)))
```
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355449
base-commit: 41f2798e0965bb4b19bd4e74cb420a6a3063226f
