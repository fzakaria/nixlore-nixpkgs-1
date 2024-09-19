From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Thu, 19 Sep 2024 21:15:39 +0000
Message-ID: <339619.c2362212432@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2362212432
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it would allow us to clean up https://github.com/NixOS/nixpkgs/blob/2965ad21668211c74c5147a096a5c8714e3f5e29/pkgs/test/cuda/default.nix.
> 
> Could you elaborate?

Ah yes, sorry.

I believe that rather than filtering the package set based on package name, derivations are known to be tests based on where they're located (i.e., a `tests` attribute set in the package set).

Having a `tests` attribute set also makes it clear where tests are supposed to go, with the added benefit the tests are automatically multiplexed across CUDA versions by virtue of their being present in the package set.
