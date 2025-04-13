From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] deepin: resolve compilation issues on qt 6.9
Date: Sun, 13 Apr 2025 07:47:47 +0000
Message-ID: <398294.c2799845473@nixpkgs.nixlore.dev>
In-Reply-To: <398294@nixpkgs.nixlore.dev>
References: <398294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398294#issuecomment-2799845473
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 89%] Generating .rcc/qmlcache/dock-plugin_OverflowContainer_qml.cpp, .rcc/qmlcache/dock-plugin_OverflowContainer_qml.cpp.aotstats
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
make[2]: *** [panels/dock/CMakeFiles/dock-plugin.dir/build.make:134: panels/dock/.rcc/qmlcache/dock-plugin_OverflowContainer_qml.cpp] Segmentation fault (core dumped)
make[1]: *** [CMakeFiles/Makefile2:4397: panels/dock/CMakeFiles/dock-plugin.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

qmlcachegen crash in deepin.dde-shell,  https://bugreports.qt.io/browse/QTBUG-135885

Should fixed in https://github.com/NixOS/nixpkgs/pull/398296
