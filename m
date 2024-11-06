From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Wed, 06 Nov 2024 09:48:02 +0000
Message-ID: <281596.c2459154153@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-2459154153
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The work-around is to ["properly" instantiate cross compilation](https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132263374).

Whether that's "proper" or not... is a question of it's own. For example for linux, `pkgsStatic` will use `musl`. If you just do `isStatic = true` that way, it will not be musl, right? But a lot of nixpkgs is assuming Linux + Static = musl.

So imho, there is too much knowledge / dependency in nixpkgs about pkgsStatic already to say it's not correct to use it.

Also.. is it really the composition that is broken? What about the following?
```
nix-build --expr '(import <nixpkgs> { crossSystem = { config = "x86_64-w64-mingw32"; }; }).pkgsStatic.stdenv'
```
Yup, broken as well.
