From: "marcofeltmann" <marcofeltmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tinygo
Date: Mon, 05 Feb 2024 20:58:47 +0000
Message-ID: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566
X-GitHub-Login: marcofeltmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is a dup I was unable to find it.

### Steps To Reproduce

Steps to reproduce the behavior:
- I did have the `tinygo` package in my home-manager configuration literally forever and simply ran `nixos-rebuild switch --upgrade` some day end of January 2024 to see it fail.

### Build log

The interesting part before build ends with failure is:
```
src/device/sam/atsamv71q21.go
src/device/sam/atsamv71q21b.go
buildPhase completed in 42 seconds
Running phase: checkPhase
sh: line 1: node: command not found
make: which: No such file or directory
/build/source/build/tinygo version
tinygo version 0.30.0 linux/amd64 (using go version go1.21.6 and LLVM version 16.0.6)
/build/source/build/tinygo targets > /dev/null
# regression test for #2892
cd tests/testing/recurse && (/build/source/build/tinygo test ./... > recurse.log && cat recurse.log && test $(wc -l < recurse.log) = 2 && rm recurse.log)
error: could not find build ID in /build/source/build/tinygo
error: could not find build ID in /build/source/build/tinygo
make: *** [Makefile:454: smoketest] Error 1
error: builder for '/nix/store/jsr85p2ap80yqw20ix25nh5mihcf7jy9-tinygo-0.30.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/4vr45112172mcy8sxd833r3mck0xrr2s-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5a5cpai6p7lbwgy29wn9wf41i5a9fslx-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cw2fw2g37hlg8jkrbvic5x5b8dnv65rj-nixos-system-marco-framework-13-24.05pre579329.e92b60158819.drv' failed to build
```
So build itself worked, `checkPhase` did find neither `node` nor `which` and afterwards some build IDs went missing.

### Additional context

It run until ~January 2024 or so, so I heavily guess it's not the package but something else.

If I simply try ` nix-build -E 'with import <nixpkgs> {}; callPackage /code/world/nixpkgs/pkgs/development/compilers/tinygo/d
efault.nix {}'` it fails with a complete different reason:
```
error:
       … while calling the 'abort' builtin

         at /nix/store/himbcd8dmkdwfd14vbnsasafhl3yxl5v-nixos/nixos/lib/customisation.nix:210:13:

          209|        # which is especially relevant with allowAliases = false
          210|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          211|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wasi-libc" at /code/world/nixpkgs/pkgs/development/compilers/tinygo/default.nix:15, did you mean "wasilibc"?'
```
It looks like [wasilibc](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/wasilibc) was updated to v21 for llvm17 support a few weeks ago.

I'm using "testing" Home Manager from `https://github.com/nix-community/home-manager/archive/master.tar.gz`, if that's of any interest.

### Notify maintainers
@Madouura @muscaln

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 24.05 (Uakari), 24.05pre579329.e92b60158819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286566
