From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 17:07:36 +0000
Message-ID: <383165.c3160927821@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160927821
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. My view is that Nix is really adapt at *leading*, not following this sort of thing. Because both:

- For every remaining not-nice thing, it is very easy to make targeted hacks with Nix. Conversely, adding new dependency logic etc. to Cabal is quite hard.
- Nix's caching is far superior to other systems in its guaranteed correctness. And a project which breaks up a big derivation into smaller derivations makes that even better. Typically the compiler build is the biggest/slowest, but also simplest. The runtime library builds are more complex, but also a lot quicker. This means there is a very productive "debug cycle" fixing issues with the runtime libs after the base compiler has been built.

So I think we can quickly get these done, and then we can work with other efforts like https://github.com/stable-haskell/ghc/pull/34 and upstream efforts to contribute back in the other direction.
