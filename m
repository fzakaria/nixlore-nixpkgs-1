From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fwts-efi-runtime
Date: Wed, 02 Jul 2025 12:53:54 +0000
Message-ID: <421782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421782
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

adding these to my systempackages

```
pkgs.linuxKernel.packages.linux_6_12.fwts
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

no idea

### Relevant log output

```console
error: builder for '/nix/store/g0frj71lpa6njl1jvq8abd6l2k6y3s77-fwts-efi-runtime-24.09.00-6.12.35.drv' failed with exit code 2;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/551gf1dg580fnaikzp8h6v20hybhjlbf-source
       > source root is source/efi_runtime
       > Running phase: patchPhase
       > substituteStream() in derivation fwts-efi-runtime-24.09.00-6.12.35: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/build INSTALL_MOD_PATH=/nix/store/0cqm0h3ywjzq14x2xm3qf3sp2r6cz8pm-fwts-efi-runtime-24.09.00-6.12.35
       > make -C /nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/build M=`pwd` modules
       > make[1]: Entering directory '/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/build'
       >   CC [M]  /build/source/efi_runtime/efi_runtime.o
       > /build/source/efi_runtime/efi_runtime.c:766:27: error: 'no_llseek' undeclared here (not in a function); did you mean 'noop_llseek'?
       >   766 |         .llseek         = no_llseek,
       >       |                           ^~~~~~~~~
       >       |                           noop_llseek
       > make[3]: *** [/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/source/scripts/Makefile.build:229: /build/source/efi_runtime/efi_runtime.o] Error 1
       > make[2]: *** [/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/source/Makefile:1945: /build/source/efi_runtime] Error 2
       > make[1]: *** [/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/source/Makefile:224: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/ch02ms2dc5v3lswyd281qdm8waasam9y-linux-6.12.35-dev/lib/modules/6.12.35/build'
       > make: *** [Makefile:23: all] Error 2
       For full logs, run:
         nix log /nix/store/g0frj71lpa6njl1jvq8abd6l2k6y3s77-fwts-efi-runtime-24.09.00-6.12.35.drv
error: 1 dependencies of derivation '/nix/store/gg5rinpx7izzxy7pl311l3z27x5li1p1-fwts-efi-runtime-24.09.00-6.12.35_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i4cplz0q5d7hwwnqz3v4nfza60awgi78-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yd5bn43jr8idq5vfj47s7xhyys7l02z1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cdrp0bbclspp21h1a8xki8hh1v69avgw-nixos-system-PC-25.11.20250630.3016b4b.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."PC".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`


### Notify maintainers

@dtzWill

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421782
