From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 19:15:43 +0000
Message-ID: <380342.r2604011082@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#pullrequestreview-2604011082
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't sign this off, as much of it is beyond my understanding. But the bits I do understand look good to me.

> It would be good to double check that this PR works fine for nix-darwin and nixvim (although there is no reason at all to believe it shouldn't). @MattSturgeon can you confirm?

I agree, I don't see any reason why this would affect downstream users.

Just to be safe, I ran some tests in https://github.com/nix-community/nixvim/pull/2993. When backporting this PR to a nixpkgs rev that passes nixvim's test suite, this PR also passes nixvim's test suite.

I tested this both with and without the [previously recommended changes](https://github.com/nix-community/nixvim/pull/2993/commits/b692d1670d871d5cdbd2fccf58a5a76b8b06e9c8) to the nixpkgs module.

Also: some of nixvim's test suite tests integration with nix-darwin and home-manager, so to a (very) limited extend this also covers those projects.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
