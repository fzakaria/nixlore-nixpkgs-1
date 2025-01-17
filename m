From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: appimagekit
Date: Fri, 17 Jan 2025 13:09:19 +0000
Message-ID: <374538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374538
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Add `pkgs.appimagekit` to your `config.environment.systemPackages` and try to rebuild your lovely NixOS system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285496377

### Relevant log output

```console
Running phase: buildPhase
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-am
make[1]: Entering directory '/build/source'
SED="/nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed" ./gen_swap.sh ./squashfs_fs.h
  CC       libsquashfuse_la-swap.lo
  CC       libsquashfuse_la-cache.lo
  CC       libsquashfuse_la-table.lo
  CC       libsquashfuse_la-dir.lo
  CC       libsquashfuse_la-file.lo
  CC       libsquashfuse_la-fs.lo
  CC       libsquashfuse_la-decompress.lo
  CC       libsquashfuse_la-xattr.lo
  CC       libsquashfuse_la-hash.lo
  CC       libsquashfuse_la-stack.lo
  CC       libsquashfuse_la-traverse.lo
  CC       libsquashfuse_la-util.lo
  CC       libsquashfuse_la-nonstd-pread.lo
  CC       libsquashfuse_la-nonstd-stat.lo
  CC       libsquashfuse_la-squashfuse_dlopen.lo
  CCLD     libsquashfuse.la
  CC       libsquashfuse_ll_la-ll.lo
ll.c: In function 'fusefs_main':
ll.c:518:11: error: implicit declaration of function 'rmdir' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  518 |           rmdir (mountpoint);
      |           ^~~~~
make[1]: *** [Makefile:866: libsquashfuse_ll_la-ll.lo] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:531: all] Error 2
error: builder for '/nix/store/j0g80j22awj38hkb9jl050f98a04bfmd-squashfuse-unstable-2016-10-09.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/0yc1bbblwdmcqbbb5pr0jpii9qc4zrvq-appimagekit-unstable-2020-12-31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9nnfh6hajcwa98xzamqynmiabrm8y1n-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/59kgnchh975j1r5zpm4wr6b32pf57zck-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v9skp1rvvl9357zlixfwh7bvpn7izplq-nixos-system-Bitscoper-WorkStation-25.05beta738172.eb62e6aa39ea.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05beta738172.eb62e6aa39ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"android-nixpkgs, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@taeer

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374538
