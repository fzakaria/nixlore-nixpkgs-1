From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 21:41:14 +0000
Message-ID: <325181.c2221569513@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2221569513
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tribler` fails due to a dependency failure of `libtorrent-rasterbar-1.2.11` (also a `distutils` python3.12 issue). I'd rather keep the scope of the PR down (as it fixes packages with some dependencies, alongside `pgadmin4`). Maybe some of the maintainers of `tribler` can have a look into it? (libtorrent-rasterbar is unmaintained) 

> * `tribler`, fails at `libtorrent-rasterbar`, needs to have at `pkgs/top-level/all-packages.nix`:
>       > python = python3Packages.python.withPackages (p: [ p.setuptools ]);

This propably will not suffice. Python3.12 has removed `distutils` and since we upgraded to 3.12 we see all those distutils failures. There is no simple fix. Upstream has to move to different packages (depending on the functionality they need) 

See: https://peps.python.org/pep-0632/
