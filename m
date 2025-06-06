From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openrazer with kernel 6.15
Date: Fri, 06 Jun 2025 22:47:29 +0000
Message-ID: <414604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414604
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

rebuild with hardware.openrazer enabled and linuxPackages_latest kernel

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.linuxKernel.packages.linux_6_15.openrazer.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/rbd4qf4i3nz7wvxr9b8h3s3jxlxj0xc2-openrazer-3.10.1-6.15.1.drv' failed with exit code 2;
       last 25 log lines:
       >
       > :: Compiling OpenRazer kernel modules
       > ========================================
       > make -C /nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/build M=/build/source/driver modules
       > make[1]: Entering directory '/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/build'
       > make[2]: Entering directory '/build/source/driver'
       >   CC [M]  razerkbd_driver.o
       >   CC [M]  razercommon.o
       >   CC [M]  razerchromacommon.o
       >   CC [M]  razermouse_driver.o
       >   CC [M]  razerkraken_driver.o
       >   CC [M]  razeraccessory_driver.o
       > razermouse_driver.c: In function 'razer_mouse_init':
       > razermouse_driver.c:4940:5: error: implicit declaration of function 'hrtimer_init'; did you mean 'hrtimers_init'? [-Wimplicit-function-declaration]
       >  4940 |     hrtimer_init(&dev->repeat_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
       >       |     ^~~~~~~~~~~~
       >       |     hrtimers_init
       > make[4]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: razermouse_driver.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source/driver'
       > make[1]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/build'
       > make: *** [Makefile:38: driver] Error 2
       For full logs, run:
         nix log /nix/store/rbd4qf4i3nz7wvxr9b8h3s3jxlxj0xc2-openrazer-3.10.1-6.15.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.10, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

### Notify maintainers

@evanjs @roelvandijk @Lucus16 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414604
