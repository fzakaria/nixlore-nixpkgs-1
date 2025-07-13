From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure dut to gettext 0.25: libgpod
Date: Sun, 13 Jul 2025 21:48:16 +0000
Message-ID: <424928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424928
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build --print-build-logs .#libgpod`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301835329

### Relevant log output

```console
libgpod> Using udevCheckHook
libgpod> Running phase: unpackPhase
libgpod> unpacking source archive /nix/store/6xh5yf8jh8kj6x4shmqzvibv42wks3p3-libgpod-0.8.3.tar.bz2
libgpod> source root is libgpod-0.8.3
libgpod> setting SOURCE_DATE_EPOCH to timestamp 1378119559 of file "libgpod-0.8.3/docs/reference/tmpl/track.sgml"
libgpod> Running phase: patchPhase
libgpod> applying patch /nix/store/r81b2mwh1gvbqa49xxascsv3p1pmp554-libplist-2.3.0-compatibility.patch
libgpod> patching file tools/ipod-lockdown.c
libgpod> substituteStream() in derivation libgpod-0.8.3: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'configure.ac')
libgpod> Running phase: autoreconfPhase
libgpod> autoreconf: Entering directory `.'
libgpod> autoreconf: configure.ac: not using Gettext
libgpod> autoreconf: running: aclocal --force -I m4
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> autoreconf: configure.ac: tracing
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> autoreconf: running: libtoolize --copy --force
libgpod> libtoolize: putting auxiliary files in '.'.
libgpod> libtoolize: copying file './ltmain.sh'
libgpod> libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libgpod> libtoolize: copying file 'm4/libtool.m4'
libgpod> libtoolize: copying file 'm4/ltoptions.m4'
libgpod> libtoolize: copying file 'm4/ltsugar.m4'
libgpod> libtoolize: copying file 'm4/ltversion.m4'
libgpod> libtoolize: copying file 'm4/lt~obsolete.m4'
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> autoreconf: running: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf --force
libgpod> configure.ac:39: warning: AM_NLS is m4_require'd but not m4_defun'd
libgpod> m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
libgpod> configure.ac:39: the top level
libgpod> configure:18566: error: possibly undefined macro: AM_NLS
libgpod>       If this token and others are legitimate, please use m4_pattern_allow.
libgpod>       See the Autoconf documentation.
libgpod> autoreconf: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf failed with exit status: 1
```

### Additional context

After: https://github.com/NixOS/nixpkgs/pull/422427
This causes `strawberry` to fail building.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250712.d3807bc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/teapot/.config/nix/nix.conf:/home/teapot/.config/kdedefaults/nix/nix.conf:/nix/store/qlnlx7nn63b3l6y5xaxf2dfmdbfn9kci-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/teapot/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/teapot/.nix-profile/etc/xdg/nix/nix.conf:/home/teapot/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/teapot/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/teapot/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/46y07b55mx7klhqw9sryjyz7jmc33z3i-lix-2.93.2/share`
 - nixpkgs: `not found`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424928
