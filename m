From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Mon, 09 Jun 2025 22:53:12 +0000
Message-ID: <414242.c2957219258@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2957219258
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a native tool provided by Cabal/GHC which we can use to do this? Trying to get this right in shell seems extremely fraught.

`ghc-pkg --expand-pkgroot --simple-output field PKGNAME dynamic-library-dirs` will expand `${pkgroot}` prefixes in field output, but requires that `ghc-pkg` already know about the package.

It seems to work in #415434, but it would be more convenient if there was a command we could use to expand `${pkgroot}` in a string directly, or if we could instruct `ghc-pkg` to just translate a `.conf` file to expand all `${pkgroot}`s.
