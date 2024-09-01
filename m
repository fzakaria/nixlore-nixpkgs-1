From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 05:25:58 +0000
Message-ID: <338334.c2323174370@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323174370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, I want to contribute a package to Nixpkgs that requires both `scipy` along with `numpy_2`, and not `numpy_1` - for that package it wouldn't be suitable to use `packageOverrides` - as that will still cause collisions.
> 
> Is that because SciPy doesn't yet support NumPy 2?

Scipy does support Numpy 2:

https://github.com/scipy/scipy/blob/v1.14.1/pyproject.toml#L32-L39

> You wouldn't have to once there is a top-level package in Nixpkgs using the same overrides so Hydra builds them.

If I understand you correctly, then you are supporting the idea of https://github.com/NixOS/nixpkgs/pull/327437 , which I got convinced is not that good.
