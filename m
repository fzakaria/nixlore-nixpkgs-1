From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Tue, 13 May 2025 08:28:05 +0000
Message-ID: <400479.c2875525559@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2875525559
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/p2ihf7sh2pn4asqnqjby5xx0pkyhabss-qttranslations-6.9.0.drv' failed with exit code 1;
       last 25 log lines:
       > [278/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_zh_CN.qm
       > [279/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_uk.qm
       > [280/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_pl.qm
       > [281/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ru.qm
       > [282/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ko.qm
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > install flags: -j24 install
       > [0/1] Install the project...
       > -- Install configuration: "Release"
       > -- Installing: /nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm
       > CMake Error at src/translations/cmake_install.cmake:54 (file):
       >   file INSTALL cannot copy file
       >   "/build/qttranslations-everywhere-src-6.9.0/build//nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm"
       >   to
       >   "/nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm":
       >   Permission denied.
       > Call Stack (most recent call first):
       >   src/cmake_install.cmake:47 (include)
       >   cmake_install.cmake:47 (include)
       >
       >
       > FAILED: CMakeFiles/install.util
       > cd /build/qttranslations-everywhere-src-6.9.0/build && /nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake -P cmake_install.cmake
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/p2ihf7sh2pn4asqnqjby5xx0pkyhabss-qttranslations-6.9.0.drv
```

might be related to the already reported cross-compile issue https://github.com/NixOS/nixpkgs/issues/405691
