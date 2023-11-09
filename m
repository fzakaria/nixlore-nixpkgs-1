From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Thu, 09 Nov 2023 00:14:30 +0000
Message-ID: <266172.c1802959363@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1802959363
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My primary concern with modifying haskell-modules/generic-builder.nix until cc-wrapper is fixed is the number of rebuilds it will cause.
>
> The other Haskell issues don’t appear to be related to this one. It doesn’t seem not worth the mass rebuilds to use a more general fix.

The thing about the Haskell stuff in Nixpkgs is that it is commonly used by end users, to build their own packages not included in Nixpkgs.

If there is a way we can fix it generally, so that individual packages/users don't have to worry about it, I'd say we should do it.

My personal opinion is that it is more important to not break end-users' code, rather than trying to minimalize rebuilds on Hydra.
