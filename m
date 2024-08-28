From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: Update wayland.xml to version 1.23.0
Date: Wed, 28 Aug 2024 16:52:32 +0000
Message-ID: <337913.c2315838982@nixpkgs.nixlore.dev>
In-Reply-To: <337913@nixpkgs.nixlore.dev>
References: <337913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337913#issuecomment-2315838982
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, the clients using qtwayland were not affected, only the wayland compositor written by qtwayland had a serious bug
At present, nixpkgs probably don`t have any compositor using qtwayland，But the official [example of qtwayland](https://github.com/qt/qtwayland/tree/dev/examples/wayland/minimal-qml) can reproduce this bug


I can reproduce this issue in NixOS and openSUSE, but Arch Linux works fine. I found it`s [this patch](https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-wayland/-/commit/563d1afffd229ac6bb7c71fb1685cdd88865c8c8) fixed it.

Update: Arch Linux seems to have introduced this patch to fix a bug in Telegram Desktop :

> The incompatibility of wl_shm versions makes Telegram Desktop fail to open [Mini Apps](https://core.telegram.org/bots/webapps).
