From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild: capture the switch output to the journal
Date: Sun, 11 Feb 2024 08:36:47 +0000
Message-ID: <287968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nixos-rebuild switch runs switch-to-configuration attached to the user's terminal, but under systemd-run. This is great and helps take the switch to completion if the terminal vanishes, but it does not log the switch output itself to the journal because it is passed straight through to the terminal. We cannot stop using --pty mode, because some users do use stdin in their configuration switch scripts.

A while ago I really screwed up my configuration and it killed my entire desktop session when I switched. There was no log of what it did, besides guessing at which service changes were its fault while looking at the journal afterwards.

Fortunately, there is an ancient Unix utility called script(1) (today, in the util-linux package) which makes digital logs of your teletypewriter printouts as files, so you can `grep` them without having to pore over a large stack of folded paper by hand! What a labour saving!

This is exactly what we want, if the file in question is a pipe to systemd-cat, and it just takes some clever wrapping with a little bash script to shell-quote the command losslessly, so we can stick it in front of the configuration switch.

Arguably logging systemd-run pty mode could be a reasonable feature to include in systemd, but we already depend on util-linux for switch-to-configuration and can compose together something that works today.

Sample log:
```
Feb 11 08:18:16 nixos nixos-rebuild[1199]: Script started on 2024-02-11 08:18:16+00:00 [COMMAND="'/nix/store/q54lbnnnxic7pp2gg1lrs12ym5mgwrfz-nixos-system-nixos-24.05.20240204.>
Feb 11 08:18:16 nixos nixos-rebuild[1199]: Warning: do not know how to make this configuration bootable; please enable a boot loader.
Feb 11 08:18:16 nixos nixos[1200]: switching to system configuration /nix/store/q54lbnnnxic7pp2gg1lrs12ym5mgwrfz-nixos-system-nixos-24.05.20240204.dirty
Feb 11 08:18:16 nixos systemd[1]: Stopped target Local File Systems.
Feb 11 08:18:16 nixos systemd[1]: Stopped target Remote File Systems.
Feb 11 08:18:16 nixos nixos-rebuild[1199]: activating the configuration...
Feb 11 08:18:17 nixos nixos-rebuild[1199]: setting up /etc...
Feb 11 08:18:17 nixos systemd[1]: Reloading requested from client PID 1252 ('systemctl') (unit nixos-rebuild-switch-to-configuration.service)...
Feb 11 08:18:17 nixos systemd[1]: Reloading...
Feb 11 08:18:17 nixos systemd[1]: Reloading finished in 403 ms.
Feb 11 08:18:17 nixos nixos-rebuild[1199]: reloading user units for root...
Feb 11 08:18:17 nixos su[1278]: Successful su for root by root
Feb 11 08:18:17 nixos su[1278]: pam_unix(su:session): session opened for user root(uid=0) by (uid=0)
Feb 11 08:18:17 nixos systemd[1174]: Reexecuting requested from client PID 1280 ('systemctl')...
Feb 11 08:18:17 nixos systemd[1174]: Reexecuting.
Feb 11 08:18:17 nixos systemd[1174]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Feb 11 08:18:17 nixos su[1278]: pam_unix(su:session): session closed for user root
Feb 11 08:18:17 nixos nixos-rebuild[1199]: restarting sysinit-reactivation.target
Feb 11 08:18:17 nixos systemd[1]: Stopped target Reactivate sysinit units.
Feb 11 08:18:17 nixos systemd[1]: Stopping Reactivate sysinit units...
Feb 11 08:18:17 nixos systemd[1]: Reached target Reactivate sysinit units.
Feb 11 08:18:17 nixos systemd[1]: Reached target Local File Systems.
Feb 11 08:18:17 nixos systemd[1]: Reached target Remote File Systems.
Feb 11 08:18:18 nixos systemd[1]: Starting Load Kernel Module efi_pstore...
Feb 11 08:18:18 nixos systemd[1]: Starting Create SUID/SGID Wrappers...
Feb 11 08:18:18 nixos systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
Feb 11 08:18:18 nixos systemd[1]: Finished Load Kernel Module efi_pstore.
Feb 11 08:18:18 nixos systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Feb 11 08:18:18 nixos systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Feb 11 08:18:18 nixos systemd[1]: Finished Create SUID/SGID Wrappers.
Feb 11 08:18:18 nixos nixos[1200]: finished switching to system configuration /nix/store/q54lbnnnxic7pp2gg1lrs12ym5mgwrfz-nixos-system-nixos-24.05.20240204.dirty
Feb 11 08:18:18 nixos nixos-rebuild[1199]: Script done on 2024-02-11 08:18:18+00:00 [COMMAND_EXIT_CODE="0"]
```
## Description of changes

## Things done

I have manually checked this works by putting it in a docker container where systemd-cat would be broken, and cat'ing big files. I found out that way about the load bearing alternative `cat >/dev/null`, which fixes the lockup that happened then. I then stuck it into NixOS and ran a switch on a remote machine. The worst case failure mode of this, in any case, is that nixos-rebuild gives up and runs without systemd-run, which is ultimately harmless.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287968
base-commit: 36ab9337c0f92b09ce06146b2fd4f3b061780b77
