From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: remove useless callPackage
Date: Wed, 18 Jun 2025 14:14:07 +0000
Message-ID: <417818.c2984396957@nixpkgs.nixlore.dev>
In-Reply-To: <417818@nixpkgs.nixlore.dev>
References: <417818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818#issuecomment-2984396957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the ability to call `override {}` (without arguments!) is kind of pointless ;)

Also see the commit about `rustPlatform`: Here, there was already a call of `callPackages` (plural!) around it, so the inner `callPackage` really didn't do a thing, at all. It wasn't even possible to access `.override` there.

I tried adding `callPackages` to the lua and octave cases, but it seems like that's not too easy, because `makeScope` and `makeScopeWithSplicing` don't provide `callPackages`, yet - only `callPackage`. But that's what *should* have been done, I think.
