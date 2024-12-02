From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 07:31:22 +0000
Message-ID: <358078.c2510772392@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2510772392
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The support for `useFetchCargoVendor` was just recently added, thanks @GaetanLepage!
> 
> [Mic92/nix-update#300](https://github.com/Mic92/nix-update/pull/300)
> 
> Should already be in the unstable branch, check that you run `nix-update` script from master and not your system's nixpkgs

Thanks, I tried running this both with `nix run github:mic92/nix-update vimPlugins.blink-cmp` and after updating my system's `nixpkgs`, neither touched the `cargoHash`.

Would this be because the package with `cargoHash` is nested within the `let ... in` block? It sounds like `nix-update` doesn't account for derivations in those.
