From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libiio: 0.24 -> 0.25
Date: Thu, 02 May 2024 00:55:40 +0000
Message-ID: <308402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308402
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update libiio to version 0.25.
See [libiio release](https://github.com/analogdevicesinc/libiio/releases/tag/v0.25) for changes.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

## nixpkgs-review
```bash
[nix-shell:~/.cache/nixpkgs-review/rev-6ada5a82dbfd2cabcbeec3d6715d2efe14a80597]$ cat ./report.json 
{
    "blacklisted": [],
    "broken": [],
    "built": [
        "gnuradio",
        "gnuradioMinimal",
        "gnuradioPackages.osmosdr",
        "gnuradioPackages.osmosdr.dev",
        "libad9361",
        "libiio",
        "libiio.dev",
        "libiio.lib",
        "libiio.python",
        "python312Packages.libiio",
        "sdrangel",
        "urh",
        "urh.dist"
    ],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existent": [],
    "pr": null,
    "system": "aarch64-darwin",
    "tests": []
}
```
## iio executables
### iio_attr
```bash
(base) user@host> /nix/store/s91fch9hllkchqangqp33mhwmnabfbzc-libiio-0.25/bin/iio_attr -u 'usb:' -D                                            ~/nixpkgs
IIO context has 5 devices:
        iio:device0, adm1177: found 0 debug attributes
        iio:device1, ad9361-phy: found 179 debug attributes
        iio:device2, xadc: found 0 debug attributes
        iio:device3, cf-ad9361-dds-core-lpc: found 1 debug attributes
        iio:device4, cf-ad9361-lpc: found 2 debug attributes
```
### iio_info
```bash
(base) seedart@cdmbp> /nix/store/s91fch9hllkchqangqp33mhwmnabfbzc-libiio-0.25/bin/iio_attr -u 'usb:' -D                                            ~/nixpkgs
IIO context has 5 devices:
        iio:device0, adm1177: found 0 debug attributes
        iio:device1, ad9361-phy: found 179 debug attributes
        iio:device2, xadc: found 0 debug attributes
        iio:device3, cf-ad9361-dds-core-lpc: found 1 debug attributes
        iio:device4, cf-ad9361-lpc: found 2 debug attributes
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308402
base-commit: 9af4a4dab4caacd0e5b8424f7368ae78cd44bf1c
