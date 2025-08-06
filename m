From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 15:05:23 +0000
Message-ID: <383165.c3160554799@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160554799
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I sympathize with this, too, this is not a practical approach to a fix anytime soon.

It really is! I think the difficulty of doing this is vastly overrated. I am right now trying to wrangle GCC, which is far cruftier, with upstream maintainers none of us know, and it is still going well.

I am also told (I think) that the main thing holding up https://github.com/stable-haskell/ghc/pull/34 is some cabal-install issues. cabal2nix doesn't use cabal-install, so we simply won't be blocked. I think we can ~~steal~~ take inspiration from https://github.com/stable-haskell/ghc/pull/34 right now, and hack together the package sets we need.

I estimate that with the above approach, we could have a PR that we land in **2 weeks**. A think getting an prototype (not ready to merge) draft PR that nonetheless succeeded in building GHC, base, and friends in at least one (friendly) configuration could be done in **3 days**.

So no, I am not asking for us to wait 5 years, I am asking for a few days sprint, a targeted effort.
