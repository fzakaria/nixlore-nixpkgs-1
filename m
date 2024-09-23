From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Mon, 23 Sep 2024 10:09:48 +0000
Message-ID: <342115.c2367771422@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-2367771422
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, the thread showed me the solution:

I have to disable the qt module in Nixos and set `QT_QPA_PLATFORMTHEME=gtk3`. Then at least the QT 6 programs work as intended. If i understand it correctly, then QT 6 doesn't need compatibility packages to adopt a gtk theme but QT 5 still does.

However, now my QT 5 programs have the default bright skin, which is annoying. There should be a way to enable the compatibility packages for QT 5 without breaking QT 6.
