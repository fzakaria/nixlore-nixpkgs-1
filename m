From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pencil2d: init at 0.7.0
Date: Fri, 09 May 2025 21:18:34 +0000
Message-ID: <402895.c2867896576@nixpkgs.nixlore.dev>
In-Reply-To: <402895@nixpkgs.nixlore.dev>
References: <402895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402895#issuecomment-2867896576
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream seems to support Qt6: [pencil2d/pencil#1743](https://github.com/pencil2d/pencil/pull/1743), can you try to update this ?

It does not build against Qt6 because of the code quality — it is missing \<qdebug\> imports that were implicit in Qt5. Furthermore, the latest official builds are using Qt5. I probably could hack on the sources to get it to play nice, though.
```

error: builder for '/nix/store/ywgls0nx9hvzfbz3124s7316bmwpdlbm-pencil2d-0.7.0.drv' failed with exit code 2;
       last 25 log lines:
       > g++ -c -include core_lib -pipe -O2 -fPIC -std=c++1z -Wall -Wextra -D_REENTRANT -DAPP_VERSION=\"0.0.0.0\" -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_SVG_LIB -DQT_GUI_LIB -DQT_XML_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/graphics -Isrc/graphics/bitmap -Isrc/graphics/vector -Isrc/interface -Isrc/structure -Isrc/tool -Isrc/util -Isrc/managers -Isrc/external -Isrc/external/linux -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets -I/nix/store/blim4rjiay9856ib3xqycfzrq2hrmrip-qtmultimedia-6.9.0/include/QtMultimedia -I/nix/store/lpxsbhjcw7blva7wnmklhav5b2ya8lng-qtsvg-6.9.0/include/QtSvg -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtXml -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtNetwork -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore -I. -I/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/mkspecs/linux-g++ -o linux.o src/external/linux/linux.cpp
       > src/soundplayer.cpp: In lambda function:
       > src/soundplayer.cpp:123:15: error: invalid use of incomplete type 'class QDebug'
       >   123 |         qDebug() << "MediaPlayer Error: " << err;
       >       |               ^
       > In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qglobal.h:45,
       >                  from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qnamespace.h:12,
       >                  from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qobjectdefs.h:12,
       >                  from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qobject.h:10,
       >                  from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QObject:1,
       >                  from src/corelib-pch.h:7:
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qtypeinfo.h:15:7: note: forward declaration of 'class QDebug'
       >    15 | class QDebug;
       >       |       ^~~~~~
       > src/soundplayer.cpp: In lambda function:
       > src/soundplayer.cpp:128:15: error: invalid use of incomplete type 'class QDebug'
       >   128 |         qDebug() << "MediaPlayer durationChanged :" << duration;
       >       |               ^
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qtypeinfo.h:15:7: note: forward declaration of 'class QDebug'
       >    15 | class QDebug;
       >       |       ^~~~~~
       > make[1]: *** [Makefile:2794: soundplayer.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/build/source/core_lib'
       > make: *** [Makefile:49: sub-core_lib-make_first-ordered] Error 2
       For full logs, run:
         nix log /nix/store/ywgls0nx9hvzfbz3124s7316bmwpdlbm-pencil2d-0.7.0.drv

```
