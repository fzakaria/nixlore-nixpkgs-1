From: "wspyams" <wspyams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cxxopts-3.2.1
Date: Sun, 23 Feb 2025 17:24:52 +0000
Message-ID: <384561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384561
X-GitHub-Login: wspyams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Run `nixos-rebuild switch --upgrade` to update all flake inputs
2. Observe that the build fails with error messages

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290442568

### Relevant log output
```console
error: builder for '/nix/store/x0xn51b8k1dsnjm12vr51p5xcl8jgwr0-cxxopts-3.2.1.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                 ^~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4116:49: error: expected '>' before '<' token
       >  4116 | template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
       >       |                                                 ^
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In function 'icu_76::UnicodeString icu_76::operator+(const UnicodeString&, const S&)':
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:46: error: 'toU16StringView' is not a member of 'icu_76::internal'
       >  4118 |   return unistr_internalConcat(s1, internal::toU16StringView(s2));
       >       |                                              ^~~~~~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:10: error: there are no arguments to 'unistr_internalConcat' that depend on a template parameter, so a declaration of 'unistr_internalConcat' must be available [-fpermissive]
       >  4118 |   return unistr_internalConcat(s1, internal::toU16StringView(s2));
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:10: note: (if you use '-fpermissive', G++ will accept your code, but allowing the use of an undeclared name is deprecated)
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: At global scope:
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4125:53: error: 'std::u16string_view' has not been declared
       > make[2]: *** [test/CMakeFiles/link_test.dir/build.make:79: test/CMakeFiles/link_test.dir/link_a.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:164: test/CMakeFiles/link_test.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > make[2]: *** [test/CMakeFiles/options_test.dir/build.make:93: test/CMakeFiles/options_test.dir/options.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:132: test/CMakeFiles/options_test.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/x0xn51b8k1dsnjm12vr51p5xcl8jgwr0-cxxopts-3.2.1.drv'.
error: 1 dependencies of derivation '/nix/store/mxjby5xpll55331sxf96lgbzk6hqqkzz-pamixer-1.6.drv' failed to build
```
### Additional context

This issue affects dependent packages (for example, zig and pamixer), leading to a build failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.3, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@spease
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384561
