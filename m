From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sun, 22 Dec 2024 08:49:15 +0000
Message-ID: <367011.r2519577127@nixpkgs.nixlore.dev>
In-Reply-To: <367011@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#pullrequestreview-2519577127
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

OK now that the commit order is better (but still not ideal), I understand the purpose of the PR better. As for the Git commit log, I'd do it like this:

```
prrte: enable on Darwin
openmpi: Build with prrte by default, for all platforms
python312Packages.mlx: add abriella439 as maintainer
python312Packages.mlx: 0.18.0 -> 0.21.1; unbreak
```

Note how:

- The packages changed start from the bottom of the dependency tree upwards.
- Each commit prefix starts with a package attribute that is directly handled by Hydra and therefor trigger a build by ofborg thanks to the behavior defined [here](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building). Specifically, note the difference between `python3Packages` and `python312Packages`. The former is an alias to the later, and Hydra and ofborg really build only the later.
- A package version update like this (to mlx), by nature requires many changes to the expression, and hence there is no point in separating to different commits changes to the mlx expression other then the `meta.maintainers` change. Especially when the package was broken before this PR.

As for the openmpi debate around the prrte change: I'm glad you have discovered that prrte builds fine on Darwin and that openmpi builds fine with it too. I'm also not sure why mlx won't build for you with openmpi compiled with the internal prrte - it'd be interesting to investigate but I don't think it is important enough, because either way, we don't necessarily have to settle this debate, if we'd simply use in `openmpi/package.nix`:

```nix
lib.withFeatureAs true "prrte" (lib.getBin prrte)
```

Also, I expect the `--without-prrte` flag to be unsupported by `openmpi`'s `./configure` script, just like `--without-ofi-libdir` which is mentined there as well.

In general, Nixpkgs favors using our builds of dependencies instead of upstream vendored versions of such dependencies, as it can potentially save disk usage. That's another reason to enable `prrte` unconditionally / use our version of `prrte` unconditionally.
