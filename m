From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sunxi-tools during cross-compilation
Date: Wed, 15 Jan 2025 15:05:57 +0000
Message-ID: <374078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374078
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Building sunxi-tools for the Raspberry Pi fails:
```
$ nix build github:NixOS/nixpkgs/9abb87b552b7f55ac8916b6fc9e5cb486656a2f3#pkgsCross.raspberryPi.sunxi-tools
error: builder for '/nix/store/p5wynwg6v3cyglccpg47rw9kgg1g0a9d-sunxi-tools-armv6l-unknown-linux-gnueabihf-unstable-2021-08-29.drv' failed with exit code 2;
       last 10 log lines:
       > 	fel.c fit_image.c progress.c soc_info.c fel_lib.c fel-spiflash.c  `pkg-config --libs libusb-1.0` `pkg-config --libs zlib` -lfdt
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > fel_lib.c:26:10: fatal error: libusb.h: No such file or directory
       >    26 | #include <libusb.h>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:141: sunxi-fel] Error 1
       For full logs, run 'nix log /nix/store/p5wynwg6v3cyglccpg47rw9kgg1g0a9d-sunxi-tools-armv6l-unknown-linux-gnueabihf-unstable-2021-08-29.drv'.
```
Building for the host machine isn't a problem:
```
$ nix build github:NixOS/nixpkgs/9abb87b552b7f55ac8916b6fc9e5cb486656a2f3#sunxi-tools
```
Further investigations showed that `pkg-config` isn't in the PATH during cross compilation, though it's part of the nativeBuildInputs of the package:
```
$ nix develop github:NixOS/nixpkgs/9abb87b552b7f55ac8916b6fc9e5cb486656a2f3#sunxi-tools
$ which pkg-config
/nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config
```
```
$ nix develop github:NixOS/nixpkgs/9abb87b552b7f55ac8916b6fc9e5cb486656a2f3#pkgsCross.raspberryPi.sunxi-tools
$ which pkg-config
which: no pkg-config in (...)
```
What's wrong here?

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ nix build github:NixOS/nixpkgs/9abb87b552b7f55ac8916b6fc9e5cb486656a2f3#pkgsCross.raspberryPi.sunxi-tools
error: builder for '/nix/store/p5wynwg6v3cyglccpg47rw9kgg1g0a9d-sunxi-tools-armv6l-unknown-linux-gnueabihf-unstable-2021-08-29.drv' failed with exit code 2;
       last 10 log lines:
       > 	fel.c fit_image.c progress.c soc_info.c fel_lib.c fel-spiflash.c  `pkg-config --libs libusb-1.0` `pkg-config --libs zlib` -lfdt
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
       > fel_lib.c:26:10: fatal error: libusb.h: No such file or directory
       >    26 | #include <libusb.h>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:141: sunxi-fel] Error 1
       For full logs, run 'nix log /nix/store/p5wynwg6v3cyglccpg47rw9kgg1g0a9d-sunxi-tools-armv6l-unknown-linux-gnueabihf-unstable-2021-08-29.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241012.a3f9ad6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/0283cbhm47kd3lr9zmc5fvdrx9qkav8s-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374078
