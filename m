From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Fri, 30 Aug 2024 06:47:30 +0000
Message-ID: <327437.c2320244880@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#issuecomment-2320244880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> > Sometimes it may not be trivial to choose to use numpy_2 in your Python setup
> 
> What means python setup here? You mean nix-shells or development setups or applications? If the former then this a bit low prio because that's not our main focus.

My personal motivation for this is a certain package I want to add to Nixpkgs that really needs `numpy_2` and can't work with `numpy_1`, and it also depends on `scipy`, which propagates `numpy_1` which is very annoying.

> 
> > Add a few new `-numpy_2` attributes for Python packages that support both numpy versions.
> 
> Why do we need to support both versions? Can't we upgrade to numpy 2 for things? What is blocking this?

I'm not sure, I'll guess we'll just have to try it. The first step will be to rename the attributes, such that the default numpy will be 1. I guess that many packages will just need to get a `substituteInPlace pyproject.toml` in the `preBuild`, but will work eitherway.

In the meantime, we can simply not propagate `numpy_1`:

https://github.com/NixOS/nixpkgs/pull/338334

> > In principal, more attributes could be added (these are just the ones that I personally felt the need for).
> 
> I don't think we want more of those or encourage people to add a numpy 2 variant for their favorite package.

I got convinced now and I agree, so I'll close this PR, at least in favor of https://github.com/NixOS/nixpkgs/pull/338334 , or a PR that will remove `numpy_1` from Nixpkgs - that's open for discussion.
