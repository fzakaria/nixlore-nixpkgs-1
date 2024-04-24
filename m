From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Wed, 24 Apr 2024 14:18:04 +0000
Message-ID: <297775.c2075063710@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2075063710
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #ghc chreekat pointed out the [impure use of `/usr/bin/security` here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-darwin.nix#L85-L101) and the [linked issue](https://github.com/NixOS/nixpkgs/issues/45042) speculates it's due to the version of the security release.

But there is no newer release of SecurityTool and the code does not seem to have made its way into Security so the only way forward I see is to patch the call to `security` to use the impure `/usr/bin/security` unfortunately.
