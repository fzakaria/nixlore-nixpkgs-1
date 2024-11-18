From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Mon, 18 Nov 2024 14:41:18 +0000
Message-ID: <349079.c2483248928@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2483248928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, it also means another package requiring the end‐of‐life, not‐updated‐in‐three‐years original PCRE library (#356387); Debian has already removed PCRE entirely as of last year’s stable release, and they removed SWIG 3 in 2021. I think at the very least we’d want to backport PCRE2 support from SWIG 4, but I don’t feel great about reintroducing it at all – Gforth’s modified SWIG 3 fork was bad enough but at least that’s more contained and not something other packages can depend on.
>
> This seems like another instance of “exceptions to our normal practice of not carrying multiple old versions of packages leading to knock‐on maintenance effects throughout the tree that eventually bottoms out in keeping around something that’s EOL/a security risk” – can I ask why we package GNU Radio 3.8 at all? It seems like 3.9 was released almost four years ago and 3.8 hasn’t had an update since 2022; should we really be shipping 24.11 with it at all?
>

OK I see, this is very convincing.I just checked, and `qradiolink` (@markuskowa maintaining) and `inspectrum` (@mogorman maintaining) are using GR 3.8. I tried to naively make them switch to GR 3.10, and it worked flawlessly for `inspectrum`, but not for `qradiolink` (@markuskowa ):
```
Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l23ppz8nz4dxmbfa7xig2yaxyq0rhpsd-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
QMAKEPATH=/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev:/nix/store/sjmp1y6rljagil353r6g307kr48127m4-qtwayland-5.15.15-dev:/nix/store/xb8k04n787ala1f550r3l4vwhbqby2k7-qtdeclarative-5.15.15-dev:/nix/store/q0x7d4ycs2463f9q53k606azvgn23axq-qtsvg-5.15.15-dev:/nix/store/90z9i95sv3xiwdyfq4d7bk9kiqyr9lnd-qtmultimedia-5.15.15-dev:/nix/store/b9gykb4vc0848icri1ffy0p92c3h4vc6-qttools-5.15.15-dev
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1 NIX_OUTPUT_OUT=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1 NIX_OUTPUT_DEV=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1 NIX_OUTPUT_BIN=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1 NIX_OUTPUT_DOC=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1/share/doc/qt-5.15.15 NIX_OUTPUT_QML=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1/lib/qt-5.15.15/qml NIX_OUTPUT_PLUGIN=/nix/store/basn682319fii4s0d8sl3axnkn4x7lkc-qradiolink-0.9.0-1/lib/qt-5.15.15/plugins QMAKE_LRELEASE=/nix/store/b9gykb4vc0848icri1ffy0p92c3h4vc6-qttools-5.15.15-dev/bin/lrelease
Info: creating stash file /build/source/.qmake.stash
Project MESSAGE: /nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/mkspecs/linux-g++
Project MESSAGE: Building for GNU/Linux
Project MESSAGE: Building without OpenGL support
Project MESSAGE: Building with Qt audio support.
WARNING: Failure to find: src/ext/Mumble.pb.cc
WARNING: Failure to find: src/ext/QRadioLink.pb.cc
WARNING: Failure to find: src/ext/Mumble.pb.h
WARNING: Failure to find: src/ext/QRadioLink.pb.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Project MESSAGE: /nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/mkspecs/linux-g++
Project MESSAGE: Building for GNU/Linux
Project MESSAGE: Building without OpenGL support
Project MESSAGE: Building with Qt audio support.
build flags: -j1 SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/bin/uic src/mainwindow.ui -o ui_mainwindow.h
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -I/nix/store/90z9i95sv3xiwdyfq4d7bk9kiqyr9lnd-qtmultimedia-5.15.15-dev/include/QtMultimediaWidgets -I/nix/store/90z9i95sv3xiwdyfq4d7bk9kiqyr9lnd-qtmultimedia-5.15.15-dev/include/QtMultimedia -I/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtWidgets -I/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtGui -I/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork -I/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore -I. -I/nix/store/mnpvi1mvwyf0wsyy5wca3kfwxv2j4pd9-libglvnd-1.7.0-dev/include -I. -I/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/mkspecs/linux-g++ -o main.o src/main.cpp
In file included from /nix/store/di5dzx8m7b51nkz59dfmqwrmkm8j2rzb-gnuradio-3.10.11.0/include/gnuradio/io_signature.h:19,
                 from /nix/store/di5dzx8m7b51nkz59dfmqwrmkm8j2rzb-gnuradio-3.10.11.0/include/gnuradio/basic_block.h:15,
                 from /nix/store/di5dzx8m7b51nkz59dfmqwrmkm8j2rzb-gnuradio-3.10.11.0/include/gnuradio/hier_block2.h:15,
                 from /nix/store/di5dzx8m7b51nkz59dfmqwrmkm8j2rzb-gnuradio-3.10.11.0/include/gnuradio/top_block.h:15,
                 from ./src/gr/gr_mod_base.h:28,
                 from ./src/gr_modem.h:36,
                 from ./src/radiocontroller.h:47,
                 from src/main.cpp:35:
/nix/store/pnqw6igiqaalvl099z81z96r62zhn5hx-spdlog-1.14.1-dev/include/spdlog/fmt/fmt.h:24:14: fatal error: spdlog/fmt/bundled/core.h: No such file or directory
   24 |     #include <spdlog/fmt/bundled/core.h>
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:1633: main.o] Error 1
```
Perhaps an issue in [upstream's bug tracker](https://codeberg.org/qradiolink/qradiolink/issues) should be opened.

> (Also, it seems like GNU Radio 3.9 just moved off SWIG entirely and our `swig` dependency for the 3.10 package is dead code…)

Although we use `swig` in the package's arguments, it is not used there at all.

Anyway, I opened https://github.com/NixOS/nixpkgs/pull/356976 as a draft to suggest the removal of GR 3.8 along with swig3. Marked as a draft at the moment due to the error above of qradiolink, and also seeking in general @markuskowa's approval.
