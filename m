From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sat, 31 Aug 2024 21:17:26 +0000
Message-ID: <338334.c2323045290@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323045290
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the issue with using `packageOverrides` if you want to use `numpy_2`? That way all Python packages use `numpy_2`.

Even in the context of private nix shells, I don't want to rebuild Scipy and/or Matplotlib, and a few other slightly heavy to build packages just because I want to use them with Numpy 2. Also, I want to contribute a package to Nixpkgs that requires both `scipy` along with `numpy_2`, and not `numpy_1` - for that package it wouldn't be suitable to use `packageOverrides` - as that will still cause collisions.
