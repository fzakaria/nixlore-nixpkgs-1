From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: default `haskell-language-server`and `ghc` have different ABI
Date: Sat, 21 Sep 2024 19:28:34 +0000
Message-ID: <343531.c2365296319@nixpkgs.nixlore.dev>
In-Reply-To: <343531@nixpkgs.nixlore.dev>
References: <343531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343531#issuecomment-2365296319
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are running into an unfortunate corner case, which is fixed in nixos-unstable. It is caused by cabal-install needing a different Cabal version, which confuses the ABI check of hls. The ABI self is actually fine.

The fix is a generally good recommendation: Don’t install cabal-install via `ghcWithHoogle` unless you are actually using cabal as a library dependency of your Haskell projects. Instead install `pkgs.cabal-install`.
