From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtwebsockets, qt6.qtshadertools, qt6.qtsvg, qt6.qtbase, qt6.qtdeclarative, qt6.qtwebengine, qt6.qt5compat, ...
Date: Thu, 17 Apr 2025 07:57:40 +0000
Message-ID: <399261.c2812102018@nixpkgs.nixlore.dev>
In-Reply-To: <399261@nixpkgs.nixlore.dev>
References: <399261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399261#issuecomment-2812102018
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is not limited to qt6.qtwebsockets but also appears in qt6.qtshadertools, qt6.qtsvgm qt6.qtbase and qt6.qtdeclarative.

It seems the Linux kernel version of the build host is leaking into the 'platforms' section of the module json.

Specifically the `CMAKE_SYSTEM_VERSION` in https://github.com/qt/qtbase/blob/30fd101b558112b8829d3ae63b58e8504bbe9297/cmake/QtModuleHelpers.cmake#L1530 which [by default is set to the host system version](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_VERSION.html) since [this implementation](https://github.com/qt/qtbase/commit/6f25a583a6b139d44dd1af8a4fa40f46e6a27f50) of [QTBUG-129996](https://bugreports.qt.io/browse/QTBUG-129996)
