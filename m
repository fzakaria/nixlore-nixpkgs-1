From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghcjs
Date: Mon, 10 Feb 2025 18:29:45 +0000
Message-ID: <376582.c2648897912@nixpkgs.nixlore.dev>
In-Reply-To: <376582@nixpkgs.nixlore.dev>
References: <376582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376582#issuecomment-2648897912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Right, it has been difficult to impossible to build `cabal-install` with GHC 8.10.7 for a while now. This is unfortunately required to build the old ghcjs 8.10.7.~~ I fear we may not be able to maintain ghcjs going forward. I think Obsidian themselves pin an old version of nixpkgs and will probably migrate away from ghcjs rather than updating to 25.05.

What do you need ghcjs for? Would it also be possible for you to use the new javascript backend of GHC proper. You can e.g. use `pkgsCross.ghcjs.haskellPackages.ghc9121.ghc` for this (or `pkgsCross.ghcjs.haskell.packages.ghc9121.ghc` if you need a more up to date version).
