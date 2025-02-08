From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wcslib 8.4 - reflexive symlink issues
Date: Sat, 08 Feb 2025 23:13:13 +0000
Message-ID: <380487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380487
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Add wcslib to list of packages in `environment.systemPackages` and then rebuild system

wcslib is used by parent packages gnuastro-0.23, kstars-3.7.4, stellarsolver-2.6 according to nix-tree

Likely root cause of issue is here: https://github.com/NixOS/nixpkgs/pull/370750    (stdenv: add no-broken-symlinks hook #370750) 

The hook can be disabled by setting dontCheckForBrokenSymlinks , but that is an ugly workaround, not a real fix.

Correct solution is to fix the reflexive symlink issue(s) in the wcslib code.

The stdenv code change just highlights symlinking bugs that were previously hidden and are now made transparent.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288008082/nixlog/1/tail

### Relevant log output

```console
fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 755 tofits fitshdr sundazel /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin
if [ ! -d "/nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man/share/man/man1" ] ; then \
     /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man/share/man/man1 ; \
   fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 tofits.1 fitshdr.1 sundazel.1 /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man/share/man/man1
make[1]: Leaving directory '/build/wcslib-8.4/utils'
if [ ! -d "/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/pkgconfig" ] ; then \
     /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/pkgconfig ; \
   fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 wcslib.pc /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/pkgconfig/wcslib.pc
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 wcsconfig.h wcsconfig_f77.h /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/include/wcslib-8.4
if [ ! -d "/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib" ] ; then \
     /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib ; \
   fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 CHANGES COPYING* README /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 INSTALL THANKS VALIDATION /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib
if [ -h /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib ] ; then \
     rm -f /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib ; \
   fi
ln -s wcslib /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib
make -k -C doxygen install
make[1]: Entering directory '/build/wcslib-8.4/doxygen'
if [ ! -d "/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib" ] ; then \
     /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib ; \
   fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../wcslib.pdf /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib
if [ ! -d "/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search" ] ; then \
     /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search ; \
   fi
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../html/* /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html
/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../html/search/* /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search
make[1]: Leaving directory '/build/wcslib-8.4/doxygen'
Running phase: fixupPhase
Patching '/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/pkgconfig/wcslib.pc' includedir to output /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
shrinking RPATHs of ELF executables and libraries in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/sundazel
shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/tofits
shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/fitshdr
shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/libwcs.so.8.4
checking for references to /build/ in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4...
patching script interpreter paths in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
stripping (with command strip and flags -S -p) in  /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man
checking for references to /build/ in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man...
gzipping man pages under /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man/share/man/
patching script interpreter paths in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man
ERROR: noBrokenSymlinks: the symlink /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/wcslib is reflexive /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/wcslib
ERROR: noBrokenSymlinks: found 0 dangling symlinks and 1 reflexive symlinks
```

### Additional context

_No response_

### System metadata

⋉ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@hjones2199 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380487
