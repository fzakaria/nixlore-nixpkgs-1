From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: v4l2loopback
Date: Wed, 13 Mar 2024 10:01:42 +0000
Message-ID: <295565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295565
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `linuxKernel.packages.linux_6_8.v4l2loopback` from `nixos-unstable`

```
$ nix build -vL github:NixOS/nixpkgs/0ad13a6833440b8e238947e47bea7f11071dc2b2#linuxKernel.packages.linux_6_8.v4l2loopback
```

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/8pq7l980dr7ndxf8wvdi7wcx1d9z7gl9-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
build flags: SHELL=/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash O=\$\(buildRoot\) CC=/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/7hhd9smnjsppp>
Building v4l2-loopback driver...
make -C /nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build M=/build/source KCPPFLAGS="" modules
make[1]: Entering directory '/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build'
  CC [M]  /build/source/v4l2loopback.o
/build/source/v4l2loopback.c: In function 'vidioc_querycap':
/build/source/v4l2loopback.c:904:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [-Werror=implicit-function-declaration]
  904 |         strlcpy(cap->driver, "v4l2 loopback", sizeof(cap->driver));
      |         ^~~~~~~
      |         strscpy
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/scripts/Makefile.build:243: /build/source/v4l2loopback.o] Error 1
make[2]: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/Makefile:1919: /build/source] Error 2
make[1]: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/Makefile:240: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build'
make: *** [Makefile:53: v4l2loopback.ko] Error 2
```

### Additional context

Seems like it's not compatible with Kernel 6.8

### Notify maintainers

@moni-dz

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9-zen1, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(scrumplex): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295565
