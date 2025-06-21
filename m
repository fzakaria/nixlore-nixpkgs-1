From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 18:55:55 +0000
Message-ID: <413892.c2993722715@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993722715
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, if not expensive to evaluate,

Discovery and producing the mapping should be pretty quick, based on
```
$ time nix-instantiate -A nixosTests.simple.nodes.machine.meta.maintainers --eval --strict
real	0m1.341s
```
That is after applying a trivial fix (`teams.nextcloud` -> `.members`)
Note that I'm only using `nixosTests.simple` to produce a NixOS eval conveniently. This returns the test mapping for all of NixOS.

The real cost is in the instantiation of the actual test derivations, which needs to happen locally on the nixpkgs-review machine anyway.

I don't know much about how `nixpkgs-review` does its instantiations. Ideally they'd be part of the same evaluation, and its expression could call into this PR's logic. That way `nixosTests` is memoized and no duplicate evaluation work needs to be done.

I can't estimate the cost of the `imports` graph based mapping now, but it should be cheap, reading only the modules of the test framework and the test itself, not NixOS proper. Up to a dozen?
