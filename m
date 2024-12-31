From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 08:20:14 +0000
Message-ID: <369588.c2566232060@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566232060
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❌ 6 packages failed to build:
> >
> > * openscad
>
> do you have the log? as this builds for me on aarch64-darwin with `sandbox = relaxed`.

I have `sandbox = false`

 Build log
```
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
QMAKEPATH=/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev:/nix/store/07hb29xnx0j5m9y9p7y9nryhk8p0azhx-qtmultimedia-5.15.16-dev:/nix/store/4088lj5yy2zpfks8sm6xcn5l5258jr88-qtdeclarative-5.15.16-dev:/ni>
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/hpd4cw249pbjljvnsn0mjjfr9r5jh62i-openscad-2021.01 NIX_OUTPUT_OUT=/nix/store/hpd4cw249pbjljvnsn0mjjfr9r5jh62i-openscad-2021.01 NIX_OUTPUT_DEV=/nix/store/hpd4cw2>
Info: creating stash file /private/tmp/nix-build-openscad-2021.01.drv-0/source/.qmake.stash
Project MESSAGE: If you're building a development binary, consider adding CONFIG+=experimental
Project MESSAGE: Automatically searching for libraries in /usr/local. To override, use qmake OPENSCAD_LIBDIR=<prefix>
Project MESSAGE: Using QOpenGLWidget
otool: error: '/usr/local/lib/libboost_thread*': No such file or directory
Project MESSAGE: Using libstdc++
Project WARNING: Disabling C++14 since libstdc++ dependencies were found
Project MESSAGE: cairo enabled
Project MESSAGE: 3MF Import/Export enabled API 2.0
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
bison -d -p parser -o objects/parser.cxx --defines=objects/parser.hxx src/parser.y
build flags: -j12 SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash
flex -o objects/lexer.cxx --header-file=objects/lexer.hxx src/lexer.l
flex -o objects/comment_lexer.cxx --header-file=objects/comment_lexer.hxx src/comment_lexer.l
bison -d -p comment_parser -o objects/comment_parser.cxx --defines=objects/comment_parser.hxx src/comment_parser.y
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/parameter/ParameterEntryWidget.ui -o objects/ui_ParameterEntryWidget.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/parameter/ParameterWidget.ui -o objects/ui_ParameterWidget.h -tr q_
src/comment_parser.y: warning: 3 shift/reduce conflicts [-Wconflicts-sr]
src/comment_parser.y: note: rerun with option '-Wcounterexamples' to generate conflict counterexamples
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/Console.ui -o objects/ui_Console.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/ErrorLog.ui -o objects/ui_ErrorLog.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/input/AxisConfigWidget.ui -o objects/ui_AxisConfigWidget.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/input/ButtonConfigWidget.ui -o objects/ui_ButtonConfigWidget.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/OpenCSGWarningDialog.ui -o objects/ui_OpenCSGWarningDialog.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/AboutDialog.ui -o objects/ui_AboutDialog.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/FontListDialog.ui -o objects/ui_FontListDialog.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/PrintInitDialog.ui -o objects/ui_PrintInitDialog.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/ProgressWidget.ui -o objects/ui_ProgressWidget.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/launchingscreen.ui -o objects/ui_launchingscreen.h -tr q_
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/bin/uic src/LibraryInfoDialog.ui -o objects/ui_LibraryInfoDialog.h -tr q_
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
src/ProgressWidget.cc:11:18: warning: 'start' is deprecated: Use QElapsedTimer instead [-Wdeprecated-declarations]
   11 |         this->starttime.start();
      |                         ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qdatetime.h:235:5: note: 'start' has been explicitly marked deprecated here
  235 |     QT_DEPRECATED_X("Use QElapsedTimer instead") void start();
      |     ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qglobal.h:294:33: note: expanded from macro 'QT_DEPRECATED_X'
  294 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qcompilerdetection.h:689:55: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  689 | #    define Q_DECL_DEPRECATED_X(text) __attribute__ ((__deprecated__(text)))
      |                                                       ^
src/ProgressWidget.cc:27:25: warning: 'elapsed' is deprecated: Use QElapsedTimer instead [-Wdeprecated-declarations]
   27 |         return this->starttime.elapsed();
      |                                ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qdatetime.h:237:5: note: 'elapsed' has been explicitly marked deprecated here
  237 |     QT_DEPRECATED_X("Use QElapsedTimer instead") int elapsed() const;
      |     ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qglobal.h:294:33: note: expanded from macro 'QT_DEPRECATED_X'
  294 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/dcvyhf6cwk4l2n023p7xy3yziqfbv3q1-qtbase-5.15.16-dev/include/QtCore/qcompilerdetection.h:689:55: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  689 | #    define Q_DECL_DEPRECATED_X(text) __attribute__ ((__deprecated__(text)))
      |                                                       ^
2 warnings generated.
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platform>
src/node.cc:107:67: error: no member named 'mem_fun' in namespace 'std'; did you mean 'mem_fn'?
  107 |         std::for_each(this->children.begin(), this->children.end(), std::mem_fun(&AbstractNode::progress_prepare));
      |                                                                     ~~~~~^~~~~~~
      |                                                                          mem_fn
/nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__functional/mem_fn.h:48:81: note: 'mem_fn' declared here
   48 | inline _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX20 __mem_fn<_Rp _Tp::*> mem_fn(_Rp _Tp::*__pm) _NOEXCEPT {
      |                                                                                 ^
1 error generated.
make: *** [Makefile:2496: objects/src/node.o] Error 1
make: *** Waiting for unfinished jobs....
```
