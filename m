From: "bbfc5" <bbfc5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.pkgsCross.i686-embedded.buildPackages.binutils: fails to build
Date: Tue, 06 May 2025 20:19:57 +0000
Message-ID: <404741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404741
X-GitHub-Login: bbfc5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

i686-elf failing to build, worked on nixos 24.11.
```error: builder for '/nix/store/5vx0jws5n9ip4053s9zis998120wqmap-newlib-i686-elf-4.5.0.20241231.drv' failed with exit code 2;
       last 25 log lines:
       >                   INSTALL_DATA="/nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c -m 644" \
       >                        INSTALL_PROGRAM="/nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c" \
       >                    INSTALL_SCRIPT="/nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c" \
       >                     all); then \
       >      true; \
       >       else \
       >    exit 1; \
       >     fi; \
       >       else true; \
       >       fi; \
       >     fi; \
       >   done; \
       > fi
       > make[5]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
       > porting.texi:565: warning: @ref node name should not contain `.'
       > porting.texi:742: warning: @ref node name should not contain `.'
       > porting.texi:933: warning: @ref node name should not contain `.'
       > make[4]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
       > make[3]: *** [Makefile:9835: all-recursive] Error 1
       > make[3]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
       > make[2]: *** [Makefile:3158: all] Error 2
       > make[2]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
       > make[1]: *** [Makefile:9528: all-target-libgloss] Error 2
       > make[1]: Leaving directory '/build/newlib-4.5.0.20241231'
       > make: *** [Makefile:879: all] Error 2
       For full logs, run:
         nix-store -l /nix/store/5vx0jws5n9ip4053s9zis998120wqmap-newlib-i686-elf-4.5.0.20241231.drv
error: 1 dependencies of derivation '/nix/store/gx3bbc423gwjmzklvqjjrk2kglrxdvfk-i686-elf-binutils-wrapper-2.44.drv' failed to build
error: build of '/nix/store/gx3bbc423gwjmzklvqjjrk2kglrxdvfk-i686-elf-binutils-wrapper-2.44.drv', '/nix/store/wj9q87w879p5y3qjsarzj30335l7r796-i686-elf-gcc-wrapper-14.2.1.20250322.drv' failed
```
### Steps to reproduce

shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.gcc
    pkgs.binutils
    pkgs.pkgsCross.i686-embedded.buildPackages.gcc
    pkgs.pkgsCross.i686-embedded.buildPackages.binutils
  ];

  shellHook = ''
    echo "Ready!"
  '';
}

```
and run `nix-shell`

### Expected behaviour

It should compile properly

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05pre793735.979daf34c8ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b6jcsaj3yb1h4dxbg57m8gnd0lv8hgiw-nixos/nixos`

### Notify maintainers

@Ericson2314  @lovesegfault

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404741
