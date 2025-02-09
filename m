From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: roundcube
Date: Sun, 09 Feb 2025 14:12:19 +0000
Message-ID: <380642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380642
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

add services.roundcube.enable = true; in configuration.nix
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/a4ii9bs7pn46hr2742lgfjsm1s73h13g-roundcube-1.6.9.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/57xca8y3ab1p2gxiz2fykljx9sl1jcsd-roundcubemail-1.6.9-complete.tar.gz
       > source root is roundcubemail-1.6.9
       > setting SOURCE_DATE_EPOCH to timestamp 1725175910 of file "roundcubemail-1.6.9/vendor/autoload.php"
       > Running phase: patchPhase
       > applying patch /nix/store/vajsvghsyz7ygknc2dq0ib275g371h52-0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
       > patching file bin/update.sh
       > Hunk #1 succeeded at 18 (offset -1 lines).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9
       > checking for references to /build/ in /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9...
       > patching script interpreter paths in /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9
       > /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/bin/jsshrink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
       > /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/bin/makedoc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
       > /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/bin/cssshrink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
       > stripping (with command strip and flags -S -p) in  /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/public_html/.htaccess points to a missing target /nix/store/cyw530qcpykxs5zz1l3mgbvjnly9ikqg-roundcube-1.6.9/.htaccess
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/a4ii9bs7pn46hr2742lgfjsm1s73h13g-roundcube-1.6.9.drv'.
error: 1 dependencies of derivation '/nix/store/x1v2zxw2vfh45nnk0s2h40dqcmzfbiyz-nginx.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/18j80bfhxhv42fywyiahyk1w3qc1g9hv-unit-script-roundcube-setup-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w4kv2xzvkh0nf34bmk395akndy8fcrq8-unit-nginx.service.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-aspell-0.60.8.1.drv-2/build/aspell-0.60.8.1"': Directory not empty
error: 1 dependencies of derivation '/nix/store/sqg0nrqv8yvbrkxi6vkngggy48xs6jkd-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kw00llv4m6cr629adz2yj7yc6kwh8g4l-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3y8bg2z0j81xkxgy3w1bwchn0kg87hmh-nixos-system-mail-25.05.20250208.a79cfe0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@vskilet
@globin 
@ma27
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380642
