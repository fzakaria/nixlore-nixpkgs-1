From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl540Packages.AppMusicChordPro
Date: Wed, 19 Mar 2025 20:19:45 +0000
Message-ID: <391371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391371
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build via Flakes:
```sh
nix build -L github:nixos/nixpkgs/nixos-unstable#perlPackages.AppMusicChordPro
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292344886

### Relevant log output
```console
these 2 derivations will be built:
  /nix/store/0a86k01qr9p2lprmlzh83pjmnj3irayx-perl5.40.0-Wx-0.9932.drv
  /nix/store/xc8aaz945aznrs2r3av8vdqcsk043q6n-perl5.40.0-App-Music-ChordPro-6.050.7.drv
building '/nix/store/0a86k01qr9p2lprmlzh83pjmnj3irayx-perl5.40.0-Wx-0.9932.drv'...
error: builder for '/nix/store/0a86k01qr9p2lprmlzh83pjmnj3irayx-perl5.40.0-Wx-0.9932.drv' failed with exit code 2;
       last 25 log lines:
       >   633 | #define wxConvWhateverWorks wxGet_wxConvWhateverWorks()
       >       |                             ^~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h:707:16: note: in expansion of macro 'wxConvWhateverWorks'
       >   707 |         return wxConvWhateverWorks.cMB2WC(s);
       >       |                ^~~~~~~~~~~~~~~~~~~
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h:707:35: error: request for member 'cMB2WC' in something not a structure or union
       >   707 |         return wxConvWhateverWorks.cMB2WC(s);
       >       |                                   ^
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h: At top level:
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h:710:12: error: unknown type name 'wxCharBuffer'; did you mean 'wxWxCharBuffer'?
       >   710 |     inline wxCharBuffer wxSafeConvertWX2MB(const wchar_t *ws)
       >       |            ^~~~~~~~~~~~
       >       |            wxWxCharBuffer
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h: In function 'wxSafeConvertWX2MB':
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strconv.h:712:35: error: request for member 'cWC2MB' in something not a structure or union
       >   712 |         return wxConvWhateverWorks.cWC2MB(ws);
       >       |                                   ^
       > In file included from /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/unichar.h:15,
       >                  from /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/strvararg.h:19:
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/stringimpl.h: At top level:
       > /nix/store/9qnach9x0yrlyw8rv97lkyjzsw6skinf-wxwidgets-3.2.6/include/wx-3.2/wx/stringimpl.h:66:10: fatal error: string: No such file or directory
       >    66 | #include <string>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:454: Wx.o] Error 1
       For full logs, run 'nix log /nix/store/0a86k01qr9p2lprmlzh83pjmnj3irayx-perl5.40.0-Wx-0.9932.drv'.
error: 1 dependencies of derivation '/nix/store/xc8aaz945aznrs2r3av8vdqcsk043q6n-perl5.40.0-App-Music-ChordPro-6.050.7.drv' failed to build
```
### Additional context

It seems like the failure actually stems from the `perl5.50.0-Wx` dependency.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(jzbor): `""`
 - nixpkgs: `/etc/channels/nixpkgs`

### Notify maintainers

Seems like both `perl540Packages.AppMusicChordPro`, as well as `perl540Packages.Wx` are abandoned.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391371
