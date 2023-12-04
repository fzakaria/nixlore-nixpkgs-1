From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6.wrapQtAppsHook: add qtbase and qtwayland to propagatedBuildInputs
Date: Mon, 04 Dec 2023 03:40:16 +0000
Message-ID: <269674.c1837789847@nixpkgs.nixlore.dev>
In-Reply-To: <269674@nixpkgs.nixlore.dev>
References: <269674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269674#issuecomment-1837789847
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. If the push is closure size, CLI-only programs (QCoreApplication) shouldn't need xcb plugin either. So the real prize (in terms of shrinking closure) would be to split QtCore away from QtGui/QtWidgets in a muliple-output package, and send, and make QtGui the piece that carries all the QPA/QRhi plugins. Or there's the "the "plugins/platforms/libqminimal.so" qpa plugin for things that link to QtGui but don't actually display anything.
