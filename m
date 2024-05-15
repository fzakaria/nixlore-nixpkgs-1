From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dtk6: init
Date: Wed, 15 May 2024 15:51:19 +0000
Message-ID: <310305.c2112910005@nixpkgs.nixlore.dev>
In-Reply-To: <310305@nixpkgs.nixlore.dev>
References: <310305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310305#issuecomment-2112910005
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should try to upstream the patches

Fix build for qt 6.7 has already merged  https://github.com/linuxdeepin/dtkwidget/pull/570

But there are some obstacles to upstream patches for cmake path：
only on NixOS `CMAKE_INSTALL_LIBDIR` is an absolute path, these patches will cause the prefix (generally `/usr`) to be missing on other distribution.
I used '-DCMAKE_INSTALL_LIBDIR=lib' before, but it doesn't work for multiple-outputs，this makes CMAKE_INSTALL_PREFIX no longer reliable, includedir and libdir have different PREFIX
