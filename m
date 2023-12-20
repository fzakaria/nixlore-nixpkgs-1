From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: Add mingw32 support
Date: Wed, 20 Dec 2023 21:10:04 +0000
Message-ID: <274540.c1865142321@nixpkgs.nixlore.dev>
In-Reply-To: <274540@nixpkgs.nixlore.dev>
References: <274540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274540#issuecomment-1865142321
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't this use `lib.meta.availableOn`? iirc that's the preferred pattern.

Okay found an example. If you are asking about the withMakeWrapper option, I think the answer is no. 
```
nix-repl> lib.meta.availableOn pkgsCross.mingw32.stdenv.hostPlatform pkgsCross.mingw32.makeWrapper
true
```
I think this response should be false. makeWrapper does not work when you try to target mingw. This is because bash is not a supported target for mingw32.
