From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 07 Jul 2025 08:35:48 +0000
Message-ID: <419255.c3043988398@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3043988398
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we come up with a generic fetcher interface for npm and cdn/jsr dependencies there is still the gap of the custom files and metadata both package managers expect. Did you manage to figure out some way of doing that? Because from my understanding thats equally complex.

I think you misunderstood me there.

I proposed a generic interface for all custom fetchers in nixpkgs. But the only thing that is generalizable is the fetching itself.

So there would be 3 steps to creating a custom fetcher:
1. write custom logic to transform a package lock file into the generalized format
2. feed the data in the generalized format into the fetcher, which produces a generalized output format
3. write custom logic to transform the file paths in the generalized output format into the file structure required by the language's package manager.

So this is somewhat similar to writing 2 adapters. The point of this would be to encourage a common architecture across custom fetchers, which is endorsed by the nixpkgs maintainers.

The format I have in mind has enough room to do things like meta data. I have iterated on it last week and its use will become apparent in the code and documentation, when I push it here this week.

> I imagine deno could have a cli command to pre-populate its cache with offline packages, then run deno install or similar and it would produce its own structure as needed (In a non fod) as an idea.

I'm not sure I understand your idea. The problem we have to solve is that we have to do the fetching with our custom code and then we need an interface provided by deno where we can feed in our nix store paths with the fetched data and it will produce the directory structure it needs.

Last week I finally managed to do exactly that for the jsr and http packages using deno's provided [library](https://jsr.io/@deno/cache-dir/doc/~/HttpCache.prototype.set). It took a while to find it and how to use it, though.
