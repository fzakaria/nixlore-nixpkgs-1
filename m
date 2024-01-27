From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.python3Packages.pybind11
Date: Sat, 27 Jan 2024 10:38:59 +0000
Message-ID: <284215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284215
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```nix develop```
```nix
{
  description = "Flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
      pkgsStatic = nixpkgs.legacyPackages.${system}.pkgsStatic;
    in {
      devShells.default = pkgs.mkShell {
        packages = [
          pkgsStatic.gcc
          pkgsStatic.python3Packages.pybind11
        ];
      };
    });
}

```
### Build log
```console

error: builder for '/nix/store/9p7hrmv0za7vyrrbmm8ck8rb54di7k5g-python3.11-pybind11-2.11.1-x86_64-unknown-linux-musl.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/include/pybind11/eigen/../pybind11.h:254:75: note: declared here
       >   254 |                     std::move(args_converter).template call<Return, Guard>(cap->f),
       >       |                                                                           ^
       > /nix/store/vfi5s6hikp7s3qz5cpa90plcn0li089n-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: /nix/store/icyvqk7fi5qh6lg63gcn2m01gwnc2rsj-x86_64-unknown-linux-musl-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-musl/13.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/vfi5s6hikp7s3qz5cpa90plcn0li089n-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [tests/CMakeFiles/pybind11_tests.dir/build.make:817: tests/pybind11_tests.cpython-311-x86_64-linux-musl.so] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:248: tests/CMakeFiles/pybind11_tests.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       > /nix/store/niiw6m308yykc4b1468qq49c378zx9dh-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9p7hrmv0za7vyrrbmm8ck8rb54di7k5g-python3.11-pybind11-2.11.1-x86_64-unknown-linux-musl.drv'.
error: 1 dependencies of derivation '/nix/store/h60f00vgbbl9cczinah075p6dpdyv0c4-nix-shell-env.drv' failed to build
direnv: export ~PATH
```
### Additional context
@yuriaisaka
@dotlambda

### Metadata
```console

  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284215
