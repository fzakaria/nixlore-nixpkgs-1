From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Avoid re-enabling previously disabled tests
Date: Sat, 10 Feb 2024 18:27:16 +0000
Message-ID: <287794.c1937089606@nixpkgs.nixlore.dev>
In-Reply-To: <287794@nixpkgs.nixlore.dev>
References: <287794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287794#issuecomment-1937089606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FTR, I don't think that's the issue. It would surprise me if GHC uses iserv somehow without -fexternal-interpreter being passed.

Probably right, but closely related. I think iserv can't be built, because it needs a GHCi built with -internal-interpreter, which is not built via hadrian as well:

https://gitlab.haskell.org/ghc/ghc/-/blob/master/hadrian/src/Settings/Packages.hs#L127-156

I was trying to get actual cross-compiling of TH working, that's why I was focused too much on ghc-iserv.
