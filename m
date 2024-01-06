From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] apptainer: unbreak --nv
Date: Sat, 06 Jan 2024 21:32:19 +0000
Message-ID: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is work in progress.

Shortcut to the first error:
```
❯ APPTAINER_MESSAGELEVEL=100000 NVIDIA_VISIBLE_DEVICES=all nix run --arg config '{ allowUnfree = true; }' -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/feat/nixos-apptainer-nosuid -f '<nixpkgs>' apptainer.gpuChecks.saxpy.unwrapped
...
VERBOSE [U=1001,P=1319708] addCwdMount()                 /home/ss/Sources/nixpkgs/.worktree/apptainer found within container
DEBUG   [U=1001,P=1319708] create()                      nvidia-container-cli
DEBUG   [U=1001,P=1319732] findOnPath()                  Found "nvidia-container-cli" at "/nix/store/j9raldl3nsv797ydmc7v8kxgf8vbkks3-libnvidia-container-1.14.3/bin/nvidia-container-cli"
DEBUG   [U=1001,P=1319732] findOnPath()                  Found "ldconfig" at "/run/current-system/sw/bin/ldconfig"
DEBUG   [U=1001,P=1319732] NVCLIConfigure()              nvidia-container-cli binary: "/nix/store/j9raldl3nsv797ydmc7v8kxgf8vbkks3-libnvidia-container-1.14.3/bin/nvidia-container-cli" args: ["--debug" "--user" "configure" "--no-cgroups" "--device=all" "--compute" "--utility" "--ldconfig=@/run/current-system/sw/bin/ldconfig" "/nix/store/v1mwsgk404dryqfbffyafybyab1snzfp-apptainer-1.2.5/var/lib/apptainer/mnt/session/final"]
DEBUG   [U=1001,P=1319732] NVCLIConfigure()              Running nvidia-container-cli in user namespace
DEBUG   [U=1001,P=1319708] create()                      Chroot into /nix/store/v1mwsgk404dryqfbffyafybyab1snzfp-apptainer-1.2.5/var/lib/apptainer/mnt/session/final
DEBUG   [U=1001,P=1319732] Chroot()                      Hold reference to host / directory
DEBUG   [U=1001,P=1319732] Chroot()                      Called pivot_root on /nix/store/v1mwsgk404dryqfbffyafybyab1snzfp-apptainer-1.2.5/var/lib/apptainer/mnt/session/final
DEBUG   [U=1001,P=1319732] Chroot()                      Change current directory to host / directory
...
CUDA error at cudaRuntimeGetVersion(&rtVersion): CUDA driver version is insufficient for CUDA runtime version
```
Progress so far

- Updated and fixed the build-time errors in libnvidia-container, nvidia-docker, nvidia-container-cli.
- Patched out several undocumented abortions from apptainer and libnvidia-docker. I had to extend libnvidia-docker's error messages
- Verified `nvidia-container --list` and `nvidia-container info`

Still suffering from:

- `apptainer --nv --nvccli` still doesn't mount any of the libraries from `/run/opengl-driver/lib`, even though nvidia-container-cli is being called, and its `ldcache_resolve` does hit them
- the `nvliblist` method is broken because we still haven't patched out the ldconfig abuse
- Running `nvidia-container-cli --debug --user configure ...` from the shell (outside singularity) still fails, e.g.:
  ```
  ❯ "/nix/store/scsh1pr4n520c4mklmwai3bclb3hipj0-libnvidia-container-1.14.3/bin/nvidia-container-cli" "--debug" "--user" "configure" "--no-cgroups" "--device=all" "--compute" "--utility" "--ldconfig=@/nix/store/bh4lz3c2n3qfbm2hhwjhnqcaxcjs2sm8-glibc-2.38-27-bin/bin/ldconfig" "/var/lib/apptainer/mnt/session/final"
  nvidia-container-cli: permission error: /build/source/src/utils.c:1055: perm_set_capabilities(CAP_PERIMTTED, ...): capability change failed: operation not permitted
  ```
  It's still unclear to me if nvidia-container-cli was ever meant to be used by unprivileged users
- libnvc's logs (`warnx`, etc) aren't visible; I don't even think apptainer eats them, I think they're never actually printed. The `NVC_DEBUG_FILE` is also ignored. Essentially, `error_setx` is the only way I found so far to get any logs out of nvidia-container-cli

## Motivation

Apptainer and singularity's GPU support is (mostly) broken again. Note that singularity+setuid used to work (with the fake ldconfig). Recap:

- [ ] Both default to abusing glibc internals (ld.so.cache and/or `ldconfig -P`) hoping to scan for the sonames listed in `etc/nvliblist.conf`. This isn't new, but we should add a patch making them support at least nixos (ideally we need a generic posix solution accepted upstream); tracking upstream as well: https://github.com/apptainer/apptainer/issues/1894
- [ ] Singularity only works with setuid
- [ ] Apptainer refuses to use `--nvccli` unless the setuid bit is _unset_
- [ ] Apptainer's `--nv` aborts unless the image is writable, but doesn't explain why it needs the write access
- [ ] The `--nvccli` uses nvidia-container-toolkit which abuses ld.so.cache, obscurely fails trying to manage capabilities, but also silently fails to copy or mount the host libraries into the container (even if `ldcache_resolve` succeeds locating them)
- [ ] Nixpkgs' libnvidia-container and nvidia-container-toolkit are outdated
- [ ] Several packages in Nixpkgs still use the upstream-deprecated nvidia-docker
- [ ] This is also related to the podman/kubernetes/containerd issues brought up on discourse

Naturally, we need to contact both apptainer, singularityce, and libnvidia-container about these issues. Ideally, they would reach out with the glibc maintainers and ask what would have been the reasonable approach to locating the host libraries.

⚠️ I apologize for the language, but I'm pretty tired and I wasn't planning to be spending time on this

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC @ShamrockLee

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279235
base-commit: 9c7cb86a948cb8cfdf50417b6675d60313fa54c5
