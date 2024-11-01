From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 8 -> 9
Date: Fri, 01 Nov 2024 17:18:25 +0000
Message-ID: <352922.c2452267681@nixpkgs.nixlore.dev>
In-Reply-To: <352922@nixpkgs.nixlore.dev>
References: <352922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352922#issuecomment-2452267681
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried just bumping this yesterday & adding libseccomp, but this broke images for me. Fractal now uses Glycin, which has [`pkgs.glycin-loaders.passthru.glycinPathsPatch`](https://github.com/NixOS/nixpkgs/blob/080166c15633801df010977d9d7474b4a6c549d7/pkgs/by-name/gl/glycin-loaders/package.nix#L63-L66), but the only places this patch is applied to in Nixpkgs is in packages pulled from Gnome mirrors, which include a `./vendor/` directory with all rust dependencies.
We'd have to somehow patch the cargoDeps, to fix the glycin `bwrap` path, just like the passthru patch does; then also appy the extra wrapper args. See e.g. https://github.com/NixOS/nixpkgs/blob/d6123f86ed7b907a37649fd84995438d6010ee28/pkgs/by-name/lo/loupe/package.nix#L58-L73 for an example.
I couldn't find a way to apply patches during `rustPlatform.importCargoLock`.
