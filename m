From: "unexcellent" <unexcellent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: brave
Date: Tue, 11 Feb 2025 11:11:28 +0000
Message-ID: <381132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381132
X-GitHub-Login: unexcellent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable

### Steps to reproduce

Add `environment.systemPackages = [ pkgs.brave ];` to a flake.

The system was basically fresh before the build so the risk of interference from other packages should be low.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/288437996

### Relevant log output
```console
error: builder for '/nix/store/nn49a2x1xz3ji3z1jyz2pszbs5jadbxa-libaio-0.3.113.drv' failed with exit code 2;
       last 10 log lines:
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_init.ol io_queue_init.c
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_release.ol io_queue_release.c
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_wait.ol io_queue_wait.c
       > <inline asm>:1:1: error: unknown directive
       > .symver io_queue_wait_0_4,io_queue_wait@@LIBAIO_0.4
       > ^
       > 1 error generated.
       > make[1]: *** [Makefile:48: io_queue_wait.ol] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libaio-0.3.113.drv-0/libaio-libaio-0.3.113/src'
       > make: *** [Makefile:14: all] Error 2
       For full logs, run 'nix log /nix/store/nn49a2x1xz3ji3z1jyz2pszbs5jadbxa-libaio-0.3.113.drv'.
error: 1 dependencies of derivation '/nix/store/alss7ykfqy5b9500s0saah13m01sw8rx-lvm2-2.03.26.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w7jrb2wwqz7xzdcamnb873y7fmy9a7vs-cryptsetup-2.7.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjh8w0afvjlqqz9m5f0wvb6h5kgbqr2h-systemd-256.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4z4s4sr04kljfjlilwlin071xvkz4ac-pipewire-1.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22bhfkdh150vyp4p1m51frfq652pdmfq-brave-1.69.162.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ybf9lnaqc8afl8kinka0b5iwn3fmjqq-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/40vdq8ivjlyljnb6658fly5j3qnpx2r8-darwin-system-24.11.20240910.1355a0c+darwin5.f4f18f3.drv' failed to build
building the system configuration...
error: builder for '/nix/store/nn49a2x1xz3ji3z1jyz2pszbs5jadbxa-libaio-0.3.113.drv' failed with exit code 2;
       last 10 log lines:
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_init.ol io_queue_init.c
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_release.ol io_queue_release.c
       > clang -g -fomit-frame-pointer -O2 -Wall -I. -fPIC -c -o io_queue_wait.ol io_queue_wait.c
       > <inline asm>:1:1: error: unknown directive
       > .symver io_queue_wait_0_4,io_queue_wait@@LIBAIO_0.4
       > ^
       > 1 error generated.
       > make[1]: *** [Makefile:48: io_queue_wait.ol] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libaio-0.3.113.drv-0/libaio-libaio-0.3.113/src'
       > make: *** [Makefile:14: all] Error 2
       For full logs, run 'nix log /nix/store/nn49a2x1xz3ji3z1jyz2pszbs5jadbxa-libaio-0.3.113.drv'.
error: 1 dependencies of derivation '/nix/store/alss7ykfqy5b9500s0saah13m01sw8rx-lvm2-2.03.26.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w7jrb2wwqz7xzdcamnb873y7fmy9a7vs-cryptsetup-2.7.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjh8w0afvjlqqz9m5f0wvb6h5kgbqr2h-systemd-256.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4z4s4sr04kljfjlilwlin071xvkz4ac-pipewire-1.2.3.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-linux-headers-6.9.drv-0/linux-6.9/drivers/gpu/drm/amd': Directory not empty
error: 1 dependencies of derivation '/nix/store/22bhfkdh150vyp4p1m51frfq652pdmfq-brave-1.69.162.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ybf9lnaqc8afl8kinka0b5iwn3fmjqq-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/40vdq8ivjlyljnb6658fly5j3qnpx2r8-darwin-system-24.11.20240910.1355a0c+darwin5.f4f18f3.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found`

### Notify maintainers

@uskudnik
@rht
@JeffLabonte
@nasirhm
@buckley310
@matteo-pacini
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381132
