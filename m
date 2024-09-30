From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Mon, 30 Sep 2024 13:48:11 +0000
Message-ID: <344310.c2383249507@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2383249507
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Little update:
- cura: broken on master because of python3Packages.libsavitar being broken (and also pynest2d, maybe other)
- moonraker: I honestly don't know why this appears, it builds fine... The log file is empty in ~/.cache.
- python3Packages.cartopy: broken by the last update of matplotlib, fixed by another update https://github.com/NixOS/nixpkgs/pull/345336, but the amount of packages this impacts is huge.
- python3Packages.python-mapnik: broken on master, quite difficult to fix as upstream is not  very rigorous concerning release process :-/
- python3Packages.uranium: broken because of libarcus
- python312Packages.opensfm: broken on master
- python312Packages.wrf-python: broken on master
- pytrainer: broken because aiohttp is broken
- t-rex: broken on master (a rust compiler error )

Most of these breakage occurs because of `no module named distutils`, which looks like something has changed in the python derivations and these packages have not adapted....

So I think we can actually merge this now, I don't see any point in delaying this.
