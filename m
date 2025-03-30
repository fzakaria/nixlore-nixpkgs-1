From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine-10.1+ (unstable and staging): wrapping the `wine` executable breaks the functionality
Date: Sun, 30 Mar 2025 08:12:41 +0000
Message-ID: <394549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394549
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since wine-10.1, multiple executables in were remade as symlinks to `bin/wine` and thus rely on the `arg0` value:
```console
$ ls -oa /nix/store/6c08jk7hjks2dbai2kcx8ki5lpiykimg-wine-wow-staging-10.2/bin/
total 2612
dr-xr-xr-x  2 root   4096 янв  1  1970 .
dr-xr-xr-x  6 root     56 янв  1  1970 ..
-r-xr-xr-x  2 root   8237 янв  1  1970 function_grep.pl
lrwxrwxrwx 35 root      4 янв  1  1970 msidb -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 msiexec -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 notepad -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 regedit -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 regsvr32 -> wine
-r-xr-xr-x  2 root 647176 янв  1  1970 widl
-r-xr-xr-x  2 root  24920 янв  1  1970 .wine
-r-xr-xr-x  2 root   6761 янв  1  1970 wine
lrwxrwxrwx 35 root      4 янв  1  1970 wineboot -> wine
-r-xr-xr-x  2 root 219288 янв  1  1970 winebuild
lrwxrwxrwx 35 root      4 янв  1  1970 winecfg -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 wineconsole -> wine
lrwxrwxrwx  7 root      7 янв  1  1970 winecpp -> winegcc
lrwxrwxrwx 35 root      4 янв  1  1970 winedbg -> wine
-r-xr-xr-x  2 root 398504 янв  1  1970 winedump
lrwxrwxrwx 35 root      4 янв  1  1970 winefile -> wine
lrwxrwxrwx  7 root      7 янв  1  1970 wineg++ -> winegcc
-r-xr-xr-x  2 root 110952 янв  1  1970 winegcc
-r-xr-xr-x  2 root  95178 янв  1  1970 winemaker
lrwxrwxrwx 35 root      4 янв  1  1970 winemine -> wine
lrwxrwxrwx 35 root      4 янв  1  1970 winepath -> wine
-r-xr-xr-x  2 root 781200 янв  1  1970 wineserver
-r-xr-xr-x  2 root  86680 янв  1  1970 wmc
-r-xr-xr-x  2 root 258920 янв  1  1970 wrc
```

Since the wrappers, made by `makeWrapper`, can't keep `arg0`, running programs like `winecfg` ends in a usage display:
```
$ winecfg
Usage: wine PROGRAM [ARGUMENTS...]   Run the specified program
       wine --help                   Display this help and exit
       wine --version                Output version information and exit
```

Before that, in wine-10 and previous major versions, `winecfg` was a standalone executable and was able to launch normally:
```console
$ ls -oa `nix build nixpkgs#wineWowPackages.stableFull --print-out-paths --no-link`/bin
total 2700
dr-xr-xr-x  2 root   4096 янв  1  1970 .
dr-xr-xr-x  6 root     56 янв  1  1970 ..
-r-xr-xr-x  3 root   8237 янв  1  1970 function_grep.pl
-r-xr-xr-x 13 root   2161 янв  1  1970 msidb
-r-xr-xr-x 13 root   2161 янв  1  1970 msiexec
-r-xr-xr-x 13 root   2161 янв  1  1970 notepad
-r-xr-xr-x 13 root   2161 янв  1  1970 regedit
-r-xr-xr-x 13 root   2161 янв  1  1970 regsvr32
-r-xr-xr-x  2 root 647176 янв  1  1970 widl
-r-xr-xr-x  2 root  23968 янв  1  1970 .wine
-r-xr-xr-x  2 root   6745 янв  1  1970 wine
-r-xr-xr-x  2 root  25160 янв  1  1970 .wine64
-r-xr-xr-x  2 root   6749 янв  1  1970 wine64
-r-xr-xr-x  2 root  18528 янв  1  1970 wine64-preloader
-r-xr-xr-x 13 root   2161 янв  1  1970 wineboot
-r-xr-xr-x  2 root 215192 янв  1  1970 winebuild
-r-xr-xr-x 13 root   2161 янв  1  1970 winecfg
-r-xr-xr-x 13 root   2161 янв  1  1970 wineconsole
lrwxrwxrwx  9 root      7 янв  1  1970 winecpp -> winegcc
-r-xr-xr-x 13 root   2161 янв  1  1970 winedbg
-r-xr-xr-x  2 root 394368 янв  1  1970 winedump
-r-xr-xr-x 13 root   2161 янв  1  1970 winefile
lrwxrwxrwx  9 root      7 янв  1  1970 wineg++ -> winegcc
-r-xr-xr-x  2 root 110952 янв  1  1970 winegcc
-r-xr-xr-x  3 root  95178 янв  1  1970 winemaker
-r-xr-xr-x 13 root   2161 янв  1  1970 winemine
-r-xr-xr-x 13 root   2161 янв  1  1970 winepath
-r-xr-xr-x  4 root  17844 янв  1  1970 wine-preloader
-r-xr-xr-x  2 root 752008 янв  1  1970 wineserver
-r-xr-xr-x  2 root  86680 янв  1  1970 wmc
-r-xr-xr-x  2 root 263056 янв  1  1970 wrc
```

### Steps to reproduce

`ls -oa $(nix build nixpkgs/$BRANCH#wineWowPackages.$EDITION)` and compare the contents

### Expected behaviour

`winecfg` and other Wine programs should launch normally

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/acid/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/acid/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/acid/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/acid/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n4117pqlp1zhycqgmmdv0c60ksqvy0ky-lix-2.91.1/share`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`

### Notify maintainers

@avnik @7c6f434c @bendlas @jmc-figueira @reckenrode

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394549
