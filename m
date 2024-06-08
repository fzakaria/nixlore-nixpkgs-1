From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 21:20:59 +0000
Message-ID: <317959.c2156188470@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2156188470
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very helpful, @mweinelt, thanks a bunch! I addressed the issues I found (see details below), mind generating the list again?

* bitwuzla and cvc5 have a dependency on symfpu, so if symfpu is built those two packages also get build
* hase has a dependency sparrow3d
* symfpu  and sparrow3d `inherit` `dependency` in `pkgconfigItems`
* inochi2d, rat-king-adventure, summoning-pixel-dungeon, shorter-pixel-dungeon, experienced-pixel-dungeon uses `comment = description` in `generic.nix` from which the packages are built
* openraPackages_2019 uses description installPhase with substitute, which likely triggers a rebuild.
