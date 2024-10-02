From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cnping: unstable-2021-04-04 -> unstable-2024-02-29
Date: Wed, 02 Oct 2024 16:07:07 +0000
Message-ID: <345969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345969
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After raising #345929 I realised that pkgs.cnping no longer has a maintainer since @ckiee mass resigned from ~20 pkgs with 7d34b64ecae532e5e0617269160acac8a4138dc7. I can imagine this program does not have many users and the chances of a new maintainer stepping up are fairly low. I am a NixOS newbie and had a go at updating the pkg myself. I have never attempted this before and tried to follow https://nix.dev/tutorials/packaging-existing-software.html but promptly failed:
```
this derivation will be built:                                                                                                                            
  /nix/store/p9jzxd7bax4hy2yv6wcayz4sr9zamzl6-cnping-unstable-2024-02-29.drv                                                                              
building '/nix/store/p9jzxd7bax4hy2yv6wcayz4sr9zamzl6-cnping-unstable-2024-02-29.drv'...                                                                  
Running phase: unpackPhase                                                                                                                                
unpacking source archive /nix/store/97rpldxd6m0ph10y8a7adxpmlqlik0bz-source                                                                               
source root is source                                                                                                                                     
Running phase: patchPhase                                                                                                                                 
Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                                                       
Running phase: configurePhase                                                                                                                             
no configure script, doing nothing                                                                                                                        
Running phase: buildPhase                                                                                                                                 
build flags: SHELL=/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash                                                                       
/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash: line 1: git: command not found                                                          
gcc -s -Os -I/opt/X11/include -Wall -DVERSION=\"""\" -o cnping cnping.c ping.c httping.c resolve.c -lX11 -lm -lpthread -lGL -s -L/opt/X11/lib/            
cnping.c:31:10: fatal error: rawdraw/os_generic.h: No such file or directory                                                                              
   31 | #include "rawdraw/os_generic.h"                                                                                                                   
      |          ^~~~~~~~~~~~~~~~~~~~~~                                                                                                                   
compilation terminated.                                                                                                                                   
ping.c:244:10: fatal error: rawdraw/os_generic.h: No such file or directory                                                                               
  244 | #include "rawdraw/os_generic.h"                                                                                                                   
      |          ^~~~~~~~~~~~~~~~~~~~~~                                                                                                                   
compilation terminated.                                                                                                                                   
httping.c:29:10: fatal error: rawdraw/os_generic.h: No such file or directory                                                                             
   29 | #include "rawdraw/os_generic.h"                                                                                                                   
      |          ^~~~~~~~~~~~~~~~~~~~~~                                                                                                                   
compilation terminated.                                                                                                                                   
make: *** [Makefile:43: cnping] Error 1                                                                                                                   
error: builder for '/nix/store/p9jzxd7bax4hy2yv6wcayz4sr9zamzl6-cnping-unstable-2024-02-29.drv' failed with exit code 2
```
The error relates to a sub-module (rawdraw), but this was present in the currently pkgs version, and I see `fetchSubmodules = true;` so am unsure where to go from here. Hoping that someone more knowledgeable than me can point out my error to aid my understanding and/or get this pkg updated.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345969
base-commit: ce76e7aa78ace4a8cc96582f6d9d2b12eb7606a1
