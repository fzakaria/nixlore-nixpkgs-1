From: "Juul-Mc-Goa" <Juul-Mc-Goa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mixxx
Date: Tue, 29 Apr 2025 10:51:24 +0000
Message-ID: <402796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402796
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```bash
nix-shell -p 'mixxx'
```
With modified `cmakeFlags`, as suggested by [this post](https://github.com/mixxxdj/mixxx/issues/14639#issuecomment-2811195925):
```bash
nix repl
# inside nix repl:
pkgs = import <nixpkgs> {}
mixxx = pkgs.mixxx.overrideAttrs (prev: {
  cmakeFlags = prev.cmakeFlags ++ [ "-DQML=OFF" ];
})
:b mixxx
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/staging-next/mixxx.x86_64-linux

### Relevant log output
```console
(Relevant logs with modified cMakeFlags ("-DQML=OFF"))
[ 30%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sidechain/enginerecord.cpp.o
[ 30%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sidechain/enginesidechain.cpp.o
[ 30%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sidechain/networkinputstreamworker.cpp.o
/build/source/src/engine/sidechain/enginerecord.cpp: In member function 'QString EngineRecord::getRecordedDurationStr()':
/build/source/src/engine/sidechain/enginerecord.cpp:228:22: error: no matching function for call to 'QString::arg(quint64, int, char, int, char)'
  227 |     return QString("%1:%2")
      |            ~~~~~~~~~~~~~~~~
  228 |                  .arg(m_recordedDuration / 60, 2, 'f', 0, '0')   // minutes
      |                  ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qhashfunctions.h:9,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qfloat16.h:10,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qdebug.h:14,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QDebug:1,
                 from /build/source/src/audio/frame.h:3,
                 from /build/source/build/CMakeFiles/mixxx-lib.dir/cmake_pch.hxx:5,
                 from <command-line>:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:316:27: note: candidate: 'template<class T, typename std::enable_if<conjunction_v<std::disjunction<std::is_convertible<T, long long unsigned int>, std::is_convertible<T, long long int> >, std::negation<std::disjunction<std::is_same<typename std::remove_cvref<_Tp>::type, _Float16>, std::is_same<typename std::remove_cvref<_Tp>::type, qfloat16>, std::is_floating_point<_Tp> > >, std::negation<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> > > >, bool>::type <anonymous> > QString QString::arg(T, int, int, QChar) const'
  316 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, int base = 10,
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:316:27: note:   candidate expects 4 arguments, 5 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:331:27: note: candidate: 'template<class T, typename std::enable_if<std::disjunction<std::is_same<typename std::remove_cvref<_Tp>::type, _Float16>, std::is_same<typename std::remove_cvref<_Tp>::type, qfloat16>, std::is_floating_point<_Tp> >::value, bool>::type <anonymous> > QString QString::arg(T, int, char, int, QChar) const'
  331 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, char format = 'g', int precision = -1,
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:331:27: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:330:50: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  330 |     template <typename T, if_floating_point<T> = true>
      |                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:336:27: note: candidate: 'template<class T, typename std::enable_if<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> >::value, bool>::type <anonymous> > QString QString::arg(const T&, int, QChar) const'
  336 |     [[nodiscard]] QString arg(const T &a, int fieldWidth = 0, QChar fillChar = u' ') const
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:336:27: note:   candidate expects 3 arguments, 5 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: note: candidate: 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const'
  356 |     arg(Args &&...args) const
      |     ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h: In substitution of 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const [with Args = {long long unsigned int, int, char, int, char}]':
/build/source/src/engine/sidechain/enginerecord.cpp:228:22:   required from here
  227 |     return QString("%1:%2")
      |            ~~~~~~~~~~~~~~~~
  228 |                  .arg(m_recordedDuration / 60, 2, 'f', 0, '0')   // minutes
      |                  ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: error: no type named 'type' in 'struct std::enable_if<false, QString>'
  356 |     arg(Args &&...args) const
      |     ^~~
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sidechain/networkoutputstreamworker.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sync/enginesync.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sync/internalclock.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/engine/sync/synccontrol.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/errordialoghandler.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/analysis/analysisfeature.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/analysis/analysislibrarytablemodel.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/analysis/dlganalysis.cpp.o
[ 31%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/autodj/autodjfeature.cpp.o
[ 32%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/autodj/autodjprocessor.cpp.o
[ 32%] Building CXX object CMakeFiles/mixxx-lib.dir/src/library/autodj/dlgautodj.cpp.o
make[2]: *** [CMakeFiles/mixxx-lib.dir/build.make:3104: CMakeFiles/mixxx-lib.dir/src/engine/sidechain/enginerecord.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:166: CMakeFiles/mixxx-lib.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
### Additional context

The upstream issue has been fixed by [this PR](https://github.com/mixxxdj/mixxx/pull/14649). So the following overwrite results in a successsful build:
```nix
  home.packages = with pkgs;
    let
      # fix mixxx build:
      # - pin mixxx to the relevant commit
      # - provide a newer libdjinterop version
      # - specify a required cmakeFlag ("-DBUILD_TESTING=OFF" must imply "-DBUILD_BENCH=OFF")
      libdjinterop = pkgs.libdjinterop.overrideAttrs {
        src = fetchFromGitHub {
          owner = "xsco";
          repo = "libdjinterop";
          rev = "0.24.3";
          hash = "sha256-Fp7AwEOq2JOpL60GDAXmA15ptFeLoG79nnnPXHl1Hjw=";
        };
      };
      mixxx = (pkgs.mixxx.override { inherit libdjinterop; }).overrideAttrs (prev: {
        cmakeFlags = prev.cmakeFlags ++ [ "-DBUILD_BENCH=OFF" ];
        src = fetchFromGitHub {
          owner = "mixxxdj";
          repo = "mixxx";
          rev = "9e3f9bfbac5c6fde7c4ee5fed2b550aa62060a95";
          hash = "sha256-9z4UqmXR/n1CCr1/YzTNl5SdRgbZgN/i1JNfA4TLaXU=";
        };
      });
    in [
      # ...
      mixxx
    ];

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250427.5461b7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hpimnbshj9a3j18ja8hmxfsh76khxc66-source`

### Notify maintainers

@benley
@bfortz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402796
