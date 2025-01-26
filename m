From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scalapack
Date: Sun, 26 Jan 2025 18:34:05 +0000
Message-ID: <377061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377061
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- On `aarch64-darwin`, run `nix build github:nixos/nixpkgs/nixos-unstable#scalapack`
- MPI fortran compiler is broken

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286643957

### Relevant log output

```console
-- Check for working Fortran compiler: /nix/store/ckax7hbbcfbvwl9ivq363jblh1qimr82-openmpi-5.0.6/bin/mpif90
-- Check for working Fortran compiler: /nix/store/ckax7hbbcfbvwl9ivq363jblh1qimr82-openmpi-5.0.6/bin/mpif90 - broken
CMake Error at /nix/store/52baknjns6l6jfd4fj1imbq9n3qr79mf-cmake-3.31.3/share/cmake-3.31/Modules/CMakeTestFortranCompiler.cmake:59 (message):
  The Fortran compiler

    "/nix/store/ckax7hbbcfbvwl9ivq363jblh1qimr82-openmpi-5.0.6/bin/mpif90"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/tmp/nix-build-scalapack-2.2.2.drv-1/source/build/CMakeFiles/CMakeScratch/TryCompile-dMRUo7'

    Run Build Command(s): /nix/store/52baknjns6l6jfd4fj1imbq9n3qr79mf-cmake-3.31.3/bin/cmake -E env VERBOSE=1 /nix/store/lgwqlms7xmi8blp2859r44kjacr5
zxh4-gnumake-4.4.1/bin/make -f Makefile cmTC_bc2b9/fast
    /nix/store/lgwqlms7xmi8blp2859r44kjacr5zxh4-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_bc2b9.dir/build.make CMakeFiles/cmTC_bc2b9.dir/build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@costrouc 
@markuskowa 
@gdinh 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377061
