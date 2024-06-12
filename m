From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: add a generic section on exploring package sets
Date: Wed, 12 Jun 2024 22:14:27 +0000
Message-ID: <317392.c2163988665@nixpkgs.nixlore.dev>
In-Reply-To: <317392@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392#issuecomment-2163988665
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Incredible... just ignore assertions?

You fundamentally have to do this when dealing with how nixpkgs works. `haskellPackages` is a *very* tame corner of nixpkgs, but even here you'll need to deal with assertions if you want to know `outPath`s.

> the only stable, reliable, and (mostly) sane interface to Nix is the Nix language.

It's frankly bizarre to state that to list packages you should

1. Install `jq`,
2. Copy and paste some code snippet that is specific to `haskellPackages`

instead of using a subcommand of `nix-env(1)` that is not problematic.

> I thought it was widely agreed-upon that using `nix-env` should not be encouraged

Yes, `nix-env` for package management is to be discouraged, but that concerns `nix-env -u` and `nix-env -i`. I just don't see any alternative to `nix-env -qP` in this case.
