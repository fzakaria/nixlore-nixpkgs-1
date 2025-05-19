From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copilot-language-server-fhs: Can't build on darwin
Date: Mon, 19 May 2025 09:45:35 +0000
Message-ID: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`nix build --impure nixpkgs#copilot-language-server-fhs` fails on darwin with either

- "Package ‘glibc-nolibgcc-2.40-66’ in /nix/store/.../pkgs/development/libraries/glibc/default.nix:217 is not available on the requested hostPlatform, or
- "ld: library not found for -lcrt0.o"

### Steps to reproduce
```session
NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#copilot-language-server-fhs
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'copilot-language-server'
         whose name attribute is located at /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'buildCommand' of derivation 'copilot-language-server'
         at /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘glibc-nolibgcc-2.40-66’ in /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/development/libraries/glibc/default.nix:217 is not available on the requested hostPlatform:
         hostPlatform.config = "arm64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
if I try to build anyway, I get:
```session
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#copilot-language-server-fhs
error: builder for '/nix/store/brqhmw81rhvh1wqyjizbf951v4hqwysk-container-init.drv' failed with exit code 1;
       last 3 log lines:
       > ld: warning: option -s is obsolete and being ignored
       > ld: library not found for -lcrt0.o
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run:
         nix log /nix/store/brqhmw81rhvh1wqyjizbf951v4hqwysk-container-init.drv
error: 1 dependencies of derivation '/nix/store/0iabai2dsk0vgihl9l0fw509v62xad37-copilot-language-server-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8kzk3i85bvbjmlpmgds4xi17y8yn3nmk-copilot-language-server.drv' failed to build
```
### Expected behaviour

The package should build fine on darwin.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I'm using an Apple M4 Pro laptop with Sequoia 15.4.1.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.4.0, macOS 15.4.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.28.3`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/zizci3bhm722h1vn52vzb28ajj6njdhw-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@arunoruto @wattmto

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408666
