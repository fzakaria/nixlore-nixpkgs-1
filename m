From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Sat, 09 Dec 2023 13:54:19 +0000
Message-ID: <273110.c1848416843@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1848416843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you really want is to put an override between `mkDerivation` and `derivation`.
Adding yet another overriding method would be crazy, so I agree with your view that we should flatten the sequence of functions into something that more resembles the module system. We don't necessarily have to use the module system for that.
Here's how that might look [with overlay-like composition](https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1835219430), with very simplistic merge logic that only handles the top attrset.
It's not implemented, but I know that it's feasible.

A first step should be to factor out the non-overriding logic of `mkDerivation`, as described [here](https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1838554337), so that these approaches can coexist without massive tech debt.
