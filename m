From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 10:22:49 +0000
Message-ID: <270525.c1829521369@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829521369
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, curious. Any idea why I am not seeing any AVX assembler instructions?

I haven't actually looked into where these instructions were actually found (I compared the entire directory trees). I see that we build GROMACS with something called "HWLOC" enabled. Is this a library for detecting available ISAs at runtime? There's a possibility we're seeing code from some special branches that are never chosen unless these instructions are supported by the host

> The builder should not be a big problem. However, it may not run when someone pulls it from the cache and tries to run it. Having a package fail with "illegal instruction" is not very user friendly.

This is a matter of which users we're trying to optimize the experience for. One of the two groups of users has to use a special flag or an override: either the users with access to older hardware need to know to use a special attribute (say `gromacs-baseline`) or an override, or the users expecting magic performance out of the box (e.g. newcomers trying to evaluate whether Nixpkgs fits their needs) have to.

> would you be interested in mini Zoom conference (possibly January or February)

I'd like that! We could discuss the details over nixos discourse or matrix
