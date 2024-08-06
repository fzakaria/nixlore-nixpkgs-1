From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dunai: unbreak
Date: Tue, 06 Aug 2024 16:25:38 +0000
Message-ID: <332484.c2271681719@nixpkgs.nixlore.dev>
In-Reply-To: <332484@nixpkgs.nixlore.dev>
References: <332484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332484#issuecomment-2271681719
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Thanks for the suggestions! I've rebased onto haskell-updates.

On haskell-updates, a (transitive) dependency doctest fails its check phase. So this could only be (successfully) tested with

```console
nix-build --no-out-link $(NIXPKGS_ALLOW_BROKEN=1 nix-instantiate -E 'let pkgs = import ./. {}; in (pkgs.haskellPackages.override { overrides = _: super: { doctest = pkgs.haskell.lib.dontCheck super.doctest; }; }).dunai')
```

I've also removed the changes introduced from running `regenerate-hackage-packages.sh`, as I am assuming this will be run just once before merge into master?
