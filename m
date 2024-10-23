From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 02:38:27 +0000
Message-ID: <350608.c2430707287@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430707287
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably, the `ruff/__main__.py` will need to be patched to point to the ruff binary we just built.

I'd be happy to make the work here, I think the easiest way to go is to move ruff to `pkgs/development/python-modules/` and make it a `maturin` build.
This cause breakage because that move ruff from to the top-level to `python3Packages.ruff` and stuff, but nothing that can't be fixed with an alias?

Anyway, I'm opening a bug to gather thoughts :)
