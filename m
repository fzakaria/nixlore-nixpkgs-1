From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libiodbc
Date: Wed, 12 Feb 2025 10:25:29 +0000
Message-ID: <381423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381423
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```bash
nix build github:NixOS/nixpkgs#libiodbc
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/289035472

### Relevant log output

```console
error: builder for '/nix/store/8ydhq7ddw4flml0n4rczw38q346wnr78-libiodbc-3.52.16.drv' failed with exit code 1;
       last 25 log lines:
       > cp ./iodbctest.c /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/share/libiodbc/samples/iodbctest.c
       > cp ./Makefile.sample /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/share/libiodbc/samples/Makefile
       > make[3]: Leaving directory '/build/libiodbc-3.52.16/samples'
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/libiodbc-3.52.16/samples'
       > make[1]: Leaving directory '/build/libiodbc-3.52.16/samples'
       > make[1]: Entering directory '/build/libiodbc-3.52.16'
       > make[2]: Entering directory '/build/libiodbc-3.52.16'
       > make[2]: Nothing to be done for 'install-exec-am'.
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/libiodbc-3.52.16'
       > make[1]: Leaving directory '/build/libiodbc-3.52.16'
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16
       > shrinking /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/bin/iodbctestw
       > shrinking /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/bin/iodbctest
       > shrinking /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/lib/libiodbcinst.so.2.1.31
       > shrinking /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/lib/libiodbc.so.2.1.31
       > checking for references to /build/ in /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16...
       > gzipping man pages under /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/share/man/
       > patching script interpreter paths in /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16
       > /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/bin/iodbc-config: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
       > stripping (with command strip and flags -S -p) in  /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/lib /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/lib/libodbc.a points to a missing target /nix/store/da9crr71ixxz7fsc1m92shjfsxfyfw65-libiodbc-3.52.16/lib/libiodbc.a
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/8ydhq7ddw4flml0n4rczw38q346wnr78-libiodbc-3.52.16.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250203.c6e957d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gbvafd2vji5gy46210ri488asgn296hp-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/381423
