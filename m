From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] perlPackages.SysVirt: 10.9.0 -> 11.0.0
Date: Thu, 13 Feb 2025 18:25:01 +0000
Message-ID: <381827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381827
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
- `libvirt-10.10.0` to `libvirt-11.0.0`
- `python312Packages.libvirt-10.10.0` to `python312Packages.libvirt-11.0.0`
- `perlPackages.SysVirt-10.9.0` to `perlPackages.SysVirt-11.0.0`

Build tested with:
```zsh
> nix build .#{libvirt,perlPackages.SysVirt,python312Packages.libvirt}
[...]
> realpath result*
/nix/store/8mk9p1mlppjpa9p2c9492d7zcfdfhlz6-libvirt-11.0.0
/nix/store/543aq10nax353vb62g2vidp3vc4i09lm-perl5.40.0-Sys-Virt-11.0.0
/nix/store/sr4rfz9dp76p64an1a2y0s24k5h7g41q-python3.12-libvirt-11.0.0
```
_Motivation (or why I just suddenly jumped in the nixpkgs repo with a PR out of nowhere)_:

I had [a bug](https://gitlab.com/libvirt/libvirt/-/issues/746) in
libvirt 10.10.0 on NixOS, so I figured I'd bump it myself. So there you
go. I hope I did it right. Nix didn't complain about it when I built
everything without adjusting the sha256sums, but I used `nurl` to
retrieve the correct values.

Release notes: [on libvirt.org](https://libvirt.org/news.html#v11-0-0-2025-01-15)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [x] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) `nix build .#nixosTests.libvirtd` (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
    not **yet**
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

For some reason, `nix build .#libvirt` **does** work, but `nix build .#nixosTests.libvirtd` does **not**:
```
tomvd@tom-pc:~/repos/nixpkgs/ > nix build .#nixosTests.libvirtd
error: builder for '/nix/store/dh5cfqla4q9gysp3bmwvrv0f53gv6h28-libvirt-11.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > Check usable header "mntent.h" : YES (cached)
       > Program /nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/mount found: YES (/nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/mount)
       > Program /nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/umount found: YES (/nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/umount)
       > Program /nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/mkfs found: YES (/nix/store/vpj6g101ms40k7wd55161xzjjdcm7l91-util-linux-2.39.4-bin/bin/mkfs)
       > Program pvcreate found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/pvcreate)
       > Program vgcreate found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/vgcreate)
       > Program lvcreate found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/lvcreate)
       > Program pvremove found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/pvremove)
       > Program vgremove found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/vgremove)
       > Program lvremove found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/lvremove)
       > Program lvchange found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/lvchange)
       > Program vgchange found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/vgchange)
       > Program vgscan found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/vgscan)
       > Program pvs found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/pvs)
       > Program vgs found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/vgs)
       > Program lvs found: YES (/nix/store/9rrsd39ydca7hahg9x646mwc8b6xkpxq-lvm2-2.03.29-bin/bin/lvs)
       > Program dtrace skipped: feature dtrace disabled
       > Check usable header "nss.h" : YES
       > Checking for type "struct gaih_addrtuple" : YES
       > Checking for type "ns_mtab" : NO
       > Program numad found: YES (/nix/store/jvr18hzs8bmddyy5x837g4k0q3pbb1jy-numad-0.5-unstable-2023-09-06/bin/numad)
       >
       > meson.build:2136:15: ERROR: Subproject exists but has no meson.build file.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/dh5cfqla4q9gysp3bmwvrv0f53gv6h28-libvirt-11.0.0.drv'.
```
It turns out that, when I do `nix develop .#libvirt` and then `unpackPhase`,
I don't get anything fetched into `subprojects/keycodemapdb` OR
`.gitmodules`... even though `fetchSubmodules = true`... So that is very weird
as the following **DOES** work in order to configure the build:
```
git clone --depth=1 -b v11.0.0 https://gitlab.com/libvirt/libvirt
cd libvirt
git submodule update --init
meson setup build
```
So yeah, I know this is a very sloppy PR but I hope can give back to the ecosystem after using Nix for a while now ...

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381827
base-commit: 41a8034c4e86965779318261d14faac5d997d0c7
