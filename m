From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 01:17:19 +0000
Message-ID: <331150.c2336503801@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2336503801
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, there's not really a natural place to put patch files for individual package overrides. 

I realized the same thing when first experimenting with patches...

> In a subdir named after the package maybe?

This could make sense. What do [others do in their overrides](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20path%3Apkgs%2F%20path%3Aoverrides.nix&type=code)?

[`lua-modules` for instance](https://github.com/NixOS/nixpkgs/tree/ad60caf890f7010998174b5126580360b0567151/pkgs/development/lua-modules) just has loose patch files with short names as siblings to `overrides.nix`

> I would personally use `substituteInPlace`

:+1: 

> it looks like `BuiltProjectOutputGroup` only occurs once, so you could just replace that.

Good observation. I didn't spot that so I ended up copying the line into an attr passed to stdenv, so that it goes through `toShellVar`. I can come up with a shorter substitution if preferred.
