From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Thu, 21 Nov 2024 23:33:03 +0000
Message-ID: <357687.c2492564999@nixpkgs.nixlore.dev>
In-Reply-To: <357687@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#issuecomment-2492564999
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to keep bikeshedding about this :) as I’m not too familiar with the Haskell packaging infrastructure, but I just realized that this stuff is in `pkgs/by-name/pa/pandoc/package.nix` rather than `haskell-modules` itself, for the main Pandoc.

To reduce code duplication, how does this sound?

1. Add `pandoc-cli ? haskellPackages.pandoc-cli` to the argument list of the `pandoc` package; use that instead of its default and use `pandoc-cli.scope.pandoc` instead of `haskellPackages.pandoc`.

2. Add `pandoc_3_5 = callPackage ../by-name/pa/pandoc/package.nix { pandoc-cli = haskellPackages.pandoc-cli_3_5; };` to `pkgs/top-level/all-packages.nix`.

3. Use `pandoc_3_5` in `quarto`.

This avoids any copy‐pasting and keeps the concerns nicely separated.
