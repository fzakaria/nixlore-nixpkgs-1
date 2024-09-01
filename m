From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 06:19:09 +0000
Message-ID: <338334.c2323188150@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323188150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK I understand you now, but the package I was talking about is a Python package I want to add to `python-packages.nix` - that's why I said it wouldn't be suitable to use `packageOverrides`.

You can still add it but set something like `meta.broken = lib.versionOlder numpy.version "2"`.
It would still be very useful to have a top-level package that makes Hydra build an overridden Python package set with NumPy 2.
