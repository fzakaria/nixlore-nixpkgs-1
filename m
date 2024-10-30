From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 18:30:02 +0000
Message-ID: <352304.c2448034483@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2448034483
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (ALVR/SteamVR continues broken on [undecimate](https://github.com/LuNeder/nixos-config/commit/6a78143a684622bc6de314bdbfd8d592662102f7#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) and on the [new K900 PR](https://github.com/LuNeder/nixos-config/commit/b4174da1e1bfc3d0eb73d672904fa7f65e3c71ef#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) exactly the same way as on latest unstable)
>
> Could you confirm that it works on the commit before #341219 and is broken after?
>
> This should work: [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6) This should break: [a3ccb7f](https://github.com/NixOS/nixpkgs/commit/a3ccb7f562a93826ad0112adf20dc7f697b7713e)

Also confirming that this statement is correct for me as well.
```
eyjhb@chronos ~/p/n/nixpkgs (master)> git bisect start --first-parent
status: waiting for both good and bad commits
eyjhb@chronos ~/p/n/nixpkgs (master|BISECTING)> git bisect good 273673e
status: waiting for bad commit, 1 good commit known
eyjhb@chronos ~/p/n/nixpkgs (master|BISECTING)> git bisect bad a3ccb7f
Bisecting: 0 revisions left to test after this (roughly 1 step)
[70cb669a2f5608583caedde7e691b104f83ad718] buildFHSEnv: fix nested fhsenvs with LD_PRELOAD
eyjhb@chronos ~/p/n/nixpkgs ((70cb669a)|BISECTING)> git bisect good
a3ccb7f562a93826ad0112adf20dc7f697b7713e is the first bad commit
commit a3ccb7f562a93826ad0112adf20dc7f697b7713e
Author: K900 <me@0upti.me>
Date:   Thu Sep 19 18:21:35 2024 +0300

    steam: decimate

 nixos/modules/programs/steam.nix                           |   2 +-
 pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix |   3 +
 pkgs/games/steam/default.nix                               |  17 +--
 pkgs/games/steam/fhsenv.nix                                | 431 ++++++++++++++++--------------------------------------------
 pkgs/games/steam/runtime-wrapped.nix                       |  45 -------
 pkgs/games/steam/runtime.nix                               |  37 ------
 pkgs/top-level/aliases.nix                                 |   1 +
 pkgs/top-level/all-packages.nix                            |   1 -
 8 files changed, 118 insertions(+), 419 deletions(-)
 delete mode 100644 pkgs/games/steam/runtime-wrapped.nix
 delete mode 100644 pkgs/games/steam/runtime.nix
```
(all tested, all fully rebooted)
