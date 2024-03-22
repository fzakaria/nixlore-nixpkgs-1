From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.{ghc98*,ghcHEAD}: bootstrap using source built 9.6
Date: Fri, 22 Mar 2024 03:21:00 +0000
Message-ID: <297804.c2014276580@nixpkgs.nixlore.dev>
In-Reply-To: <297804@nixpkgs.nixlore.dev>
References: <297804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297804#issuecomment-2014276580
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two separate issues here.

GHC 9.6.3 has an aarch64 [code layout issue](https://gitlab.haskell.org/ghc/ghc/-/issues/23746). It's hard to say exactly when it will or won't happen, so I'm not surprised that we happen to hit this when bootstrapping with the bindist but not with the Nix-built 9.6.3.

Totally separately 9.6.4's bindist has a bugged hsc2hs ([related issue](https://gitlab.haskell.org/ghc/ghc/-/issues/22429)) on darwin.

@sternenseemann if we're going to bootstrap with a Nix-built GHC anyway, I think we'd be safer using 9.6.4 instead of 9.6.3.
