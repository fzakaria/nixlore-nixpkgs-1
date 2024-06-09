From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Sun, 09 Jun 2024 00:41:24 +0000
Message-ID: <317840.c2156245700@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2156245700
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one exists in haskell but it seems the author abandon it: [search.nixos.org/packages?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=wstunnel](https://search.nixos.org/packages?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=wstunnel)
>
> I renamed the package to `wstunnel-rust` for now, but maybe we should just replace it with the haskell one?

> I will keep the name `wstunnel-rust` for now to avoid confusion with haskell package, but binary name intact as `wstunnel`.

According to the readme (https://github.com/erebe/wstunnel?tab=readme-ov-file#note), the project seems to have had a rewrite from haskell. This also checks out for hackage, with the author name being the same as the github project owner (https://hackage.haskell.org/package/wstunnel). Since this means that the haskell package is legacy code and this could be considered a "big update", I think the new package should just claim the `wstunnel` attribute, and then we drop the haskell package. There seems to be no haskell dependents, so there should not be any breakage.
