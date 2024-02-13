From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Tue, 13 Feb 2024 10:28:41 +0000
Message-ID: <287497.c1941108125@nixpkgs.nixlore.dev>
In-Reply-To: <287497@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#issuecomment-1941108125
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look squashed to me, should show 2 commits instead of 22.

---

Fails to build on Darwin:
```
FAILED: CMakeFiles/NIS_One-Click-Backup_Qt.dir/src/backupplan.cpp.o 
/nix/store/9zmsrxb7nbf3y7pz42968x4iw6536gil-clang-wrapper-16.0.6/bin/clang++ -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_QUICK_LIB -I/tmp/nix-build-one-click-backup-1.2.2.1.drv-0/source/build -I/tmp/nix-build-one-click-backup-1.2.2.1.drv-0/source -I/tmp/nix-build-one-click-backup-1.2.2.1.drv-0/source/build/NIS_One-Click-Backup_Qt_autogen/include -isystem /nix/store/mqlqg3la9hwby7asm1mpmq3ngg424pzn-qtdeclarative-6.6.1/lib/QtQml.framework/Headers -iframework /nix/store/mqlqg3la9hwby7asm1mpmq3ngg424pzn-qtdeclarative-6.6.1/lib -isystem /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/lib/QtCore.framework/Headers -iframework /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/lib -isystem /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/mkspecs/macx-clang -isystem /nix/store/mqlqg3la9hwby7asm1mpmq3ngg424pzn-qtdeclarative-6.6.1/include/QtQmlIntegration -isystem /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/lib/QtNetwork.framework/Headers -isystem /nix/store/mqlqg3la9hwby7asm1mpmq3ngg424pzn-qtdeclarative-6.6.1/lib/QtQuick.framework/Headers -isystem /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/lib/QtGui.framework/Headers -isystem /nix/store/mqlqg3la9hwby7asm1mpmq3ngg424pzn-qtdeclarative-6.6.1/lib/QtQmlModels.framework/Headers -isystem /nix/store/6l7l284p6gmyx8kdn63gr5bbxkfhn8wz-qtbase-6.6.1/lib/QtOpenGL.framework/Headers -O3 -DNDEBUG -fPIC -MD -MT CMakeFiles/NIS_One-Click-Backup_Qt.dir/src/backupplan.cpp.o -MF CMakeFiles/NIS_One-Click-Backup_Qt.dir/src/backupplan.cpp.o.d -o CMakeFiles/NIS_One-Click-Backup_Qt.dir/src/backupplan.cpp.o -c /tmp/nix-build-one-click-backup-1.2.2.1.drv-0/source/src/backupplan.cpp
/tmp/nix-build-one-click-backup-1.2.2.1.drv-0/source/src/backupplan.cpp:149:23: error: implicit instantiation of undefined template 'std::basic_stringstream<char>'
    std::stringstream ss(s);
                      ^
/nix/store/ymw82wxygwr9mia2qnh6a7pbw6jr2rjw-libcxx-16.0.6-dev/include/c++/v1/iosfwd:134:32: note: template is declared here
    class _LIBCPP_TEMPLATE_VIS basic_stringstream;
                               ^
1 error generated.
```
Maybe missing a `#include <sstream>`? Not sure. If you can get that fixed that'd be great, otherwise mark Darwin as broken please.
```nix
meta = with lib; {
  # <other attributes>
  # error: implicit instantiation of undefined template 'std::basic_stringstream<char>'
  broken = stdenv.hostPlatform.isDarwin;
};
```
