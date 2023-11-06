From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Factorio: Add Hugepages support
Date: Mon, 06 Nov 2023 18:03:29 +0000
Message-ID: <265887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Disclaimer:
I am inexperienced with git, and This is my first commit to nixpkgs, I didn't write these changes but I am uploading them with permission from the author, and I did come up with the idea to put it in nixpkgs.
## Description of changes
This does an optimization for factorio which allows it to run roughly 20% faster using huge pages via mimalloc.

The main source I refereed to (but not the only one) https://www.reddit.com/r/factorio/comments/mvb8lt/more_than_20_ups_performance_gain_by_using_large/

Original shell script I made``` #!/bin/sh
LD_PRELOAD=/nix/store/4v26zw5cn56qh1q7mjzy5a6dq3qav110-mimalloc-2.1.2/lib/libmimalloc.so MIMALLOC_DECOMMIT_DELAY=10000 MIMALLOC_SHOW_STATS=1 MIMALLOC_SHOW_ERRORS=1 HUGETLB_MORECORE=thp MIMALLOC_ALLOW_LARGE_OS_PAGES=1 factorio```
Here are the justifications for each option:
MIMALLOC_ALLOW_LARGE_OS_PAGES 1 Enable Hugepages
MIMALLOC_SHOW_STATS 1
MIMALLOC_SHOW_ERRORS 1 Possibly useful information, also lets users know that factorio is using hugepages
HUGETLB_MORECORE thp Use transparent huge pages, I think that means they don't require configuration
MIMALLOC_DECOMMIT_DELAY 10000 used instead of MIMALLOC_PAGE_RESET 0, says it reduces memory fragmentation but isn't nessacry, I decided not to disable page resetting it but change it from happening from once every 10th of a second to every ten seconds.

## Notes/Potential Problems
Mimalloc always tries to get 1 GiB hugepages but fails, then falls back onto 2 MiB hugepages, I don't know if the 1 GiB hugepages have a performance improvement but I can't seem to get them to work. I haven't tried custom boot parameters to pre-allocate them them which I think are necessary ontop of a bunch of other stuff. This seems like a non-problem to me but I could see it stealing the preallocated 1 GiB hugepages from another program. However I can't see any situation where this would happen, and if one where to come along the user most likely has the knowledge to track down that factorio is using the 1 GiB huge pages.

Because of this I believe they should be enabled by default due to the performance boost, the only other downside I see is slightly higher memory usage.

## TODO (not absolutely necessary)
- [ ] Try to further optimize options
- [ ] Try 1 GiB pages, see if factorio could use them when it isn't supposed to do, and performance impact of them.
- [ ] Let the user control the options, I was thinking have a useHugePages option and an envVars option with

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
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265887
base-commit: 11cd405226b6663b1ba2073dc7d8b0d7a78175d9
