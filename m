From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build on 9.6+
Date: Tue, 16 Jul 2024 02:47:08 +0000
Message-ID: <327333.c2229896823@nixpkgs.nixlore.dev>
In-Reply-To: <327333@nixpkgs.nixlore.dev>
References: <327333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327333#issuecomment-2229896823
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We always grab the latest `cabal-install` 
https://github.com/NixOS/nixpkgs/blob/b0d57c15c01dc833f8d98696165ecbc7d31e091d/maintainers/scripts/haskell/update-stackage.sh#L65
which right now is 3.12 but that introduces a dependence on unix >= 2.8.1.0 (when `semWaitInterruptible` was introduced) which in turn is only shipped with ghc 9.6, so it seems we'd need to keep fetching/using cabal-install 3.10 for older ghc?

https://hackage.haskell.org/package/unix-2.8.1.0/changelog
https://gitlab.haskell.org/ghc/ghc/-/wikis/commentary/libraries/version-history
