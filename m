From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python311Packages.psutil: 5.9.5 -> 5.9.6
Date: Fri, 10 Nov 2023 15:20:09 +0000
Message-ID: <266685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/giampaolo/psutil/blob/release-5.9.6/HISTORY.rst

## Description of changes
```
psutil-x86_64-darwin> In file included from psutil/arch/osx/net.c:12:
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:90:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_len;        /* Total length of sockaddr */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:91:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_family;     /* AF_LINK */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:92:2: error: unknown type name 'u_short'; did you mean 'short'?
psutil-x86_64-darwin>         u_short sdl_index;      /* if != 0, system given index for interface */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:93:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_type;       /* interface type */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:94:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_nlen;       /* interface name length, no trailing 0 reqd. */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:95:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_alen;       /* link level address length */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> /nix/store/z5qnbcqjy7hsvl8q5lr331g5k5rpr312-Libsystem-1238.60.2/include/net/if_dl.h:96:2: error: unknown type name 'u_char'; did you mean 'char'?
psutil-x86_64-darwin>         u_char  sdl_slen;       /* link layer selector length */
psutil-x86_64-darwin>         ^
psutil-x86_64-darwin> psutil/arch/osx/net.c:68:21: warning: array subscript is of type 'char' [-Wchar-subscripts]
psutil-x86_64-darwin>             ifc_name[sdl->sdl_nlen] = 0;
psutil-x86_64-darwin>                     ^~~~~~~~~~~~~~
psutil-x86_64-darwin> 1 warning and 7 errors generated.
psutil-x86_64-darwin> XCode (https://developer.apple.com/xcode/) is not installed
psutil-x86_64-darwin> error: command '/nix/store/2ldr4s30zvv1lnf95g88nr9y14w7nm6h-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin :x:
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/266685
base-commit: 2e6aa8fc5dc11a704305e5c4357b02924347d680
