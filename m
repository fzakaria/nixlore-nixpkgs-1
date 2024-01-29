From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 20:17:59 +0000
Message-ID: <284736.c1915490432@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1915490432
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I did find one mention of the same error [here](https://community.nxp.com/t5/i-MX-Processors/issue-The-example-hellogl2-display-on-imx6-use-eglfs-Qt5-4-2/td-p/447441). Where the solution was to:

> cd qt-everywhere-opensource-src-5.4.2/qtbase/src/dbus
>
> make
>
> make install
>
> cp -rf \<generated directory\> \<on board directory\>

Have you tried installing qtbase in your system? It is available in two packages: [qt6.qtbase](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=qtbase) and [libsForQt5.qt5.qtbase](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=qtbase). I would try installing both in your system and then testing mathematica.
