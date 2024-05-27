From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python impurely uses host ld to find libraries
Date: Mon, 27 May 2024 04:44:28 +0000
Message-ID: <315013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315013
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Python provides a function, `ctypes.util.find_library`, to turn short library names into full library names, e.g. `c` to `libc.so.6`.
On Linux, Python tries three external binaries in sequence to find the name: `ldconfig`, `gcc`, and `ld`. In nixpkgs, python is [patched](https://github.com/NixOS/nixpkgs/blob/150a859d345353d6a42876360dbe70a038a5c786/pkgs/development/interpreters/python/cpython/3.11/no-ldconfig.patch) to remove the first two methods, but `ld` is still called.

Because that method still exists, `find_library` will work when in a shell with binutils, but not when there is no binutils. This could mask issues that happen outside of the build environment but not in the build environment

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run python with `nix-shell -p python3 --run python3` (nix-shell by default includes a full stdenv with ld)
2. Run `import ctypes.util; ctypes.util.find_library("c")`. Notice that it produces an output
3. Run python with `nix-shell -E 'let pkgs = import <nixpkgs> { }; in pkgs.mkShellNoCC { packages = with pkgs; [ python3 ]; }' --pure --run python3`
4. Again run `import ctypes.util; ctypes.util.find_library("c")`. Notice that the output is None

### Expected behavior
`ctypes.util.find_library` should either always fail or only return for certain hardcoded libraries (maybe libc and libm). Alternatively, Python should read a special environment variable to find library paths and search those itself, with no external binary.

### Screenshots
```
artemis@starlight ~> nix-shell -p python3 --run python3
fetching path input ''
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ctypes.util
>>> ctypes.util.find_library("c")
'libc.so.6'
>>>
```
```
artemis@starlight ~> nix-shell -E 'let pkgs = import <nixpkgs> { }; in pkgs.mkShellNoCC { packages = with pkgs; [ python3 ]; }
' --pure --run python3
fetching path input ''
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ctypes.util
>>> ctypes.util.find_library("c") is None
True
>>>
```
### Additional context
This appears related to #7307, but from a different angle.

This was noticed while working on the FreeBSD port of nixpkgs.
FreeBSD's lld is not able to find libc with the `ld -t -o /dev/null -lc` command used by Python,
so if this behavior is intended it cannot simply be ported to FreeBSD.

### Notify maintainers
@tjni @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240525-dd53bce
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/artemis/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/artemis/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/artemis/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/artemis/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/artemis/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9k6skzzpv19lqklvma542gqj2y6ii811-nix-2.90.0-lixpre20240525-dd53bce/share`
 - channels(root): `""`
 - channels(artemis): `""`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315013
