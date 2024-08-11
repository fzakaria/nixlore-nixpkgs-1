From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Sun, 11 Aug 2024 06:01:24 +0000
Message-ID: <333857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specilisation names can contain non-alphanumberic characters, for example if they have - as a seperator.
In this situation, the path for a specialisation will have its name at the end, and the old regex only checked for alphanumeric names, resulting in the rest of the code using a cut-off version of the full path, and erroring when it cannot find the file.

This also includes an additional check to make sure path parsing doesn't mess up.

For me specifically, this fixes an issue where a have a specialisation named `nvidia-beta`, that makes `nixos-rebuild` error out when installing a new boot entry, because it tries to remove the old boot entry named `nvidia-beta`, but the path is truncated to `...-specialisaion-nvidia.conf`:
```py
Traceback (most recent call last):
  File "/nix/store/38547vyyicbrldi0jiz2k0gr6h4hvm13-systemd-boot", line 546, in <module>
    main()
  File "/nix/store/38547vyyicbrldi0jiz2k0gr6h4hvm13-systemd-boot", line 529, in main
    install_bootloader(args)
  File "/nix/store/38547vyyicbrldi0jiz2k0gr6h4hvm13-systemd-boot", line 462, in install_bootloader
    remove_old_entries(gens, entries)
  File "/nix/store/38547vyyicbrldi0jiz2k0gr6h4hvm13-systemd-boot", line 354, in remove_old_entries
    os.unlink(disk_entry.path)
FileNotFoundError: [Errno 2] No such file or directory: '/boot/efi/loader/entries/nixos-generation-802-specialisation-nvidia.conf'
```
## Description of changes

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333857
base-commit: e64441f6aea17d244946e1e5e9975189531bbb67
