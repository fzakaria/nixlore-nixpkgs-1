From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 07:00:46 +0000
Message-ID: <338334.c2323201110@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323201110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can still add it but set something like `meta.broken = lib.versionOlder numpy.version "2"`.

I think I failed to explain to you the situation. Let's talk about that Python package I want to add in a less hypothetical environment, at https://github.com/NixOS/nixpkgs/pull/327446 - try to solve that dependency nightmare with what ever idea you have in mind.

> It would still be very useful to have a top-level package that makes Hydra build an overridden Python package set with NumPy 2.

That's indeed a nice idea but I am not able to imagine how would you do that. I will say though that I liked the idea of adding to `passthru.tests` an overriden version of the package with the other numpy - like you did in https://github.com/NixOS/nixpkgs/pull/333221 , and I did that for Scipy as well here.

BTW I tested that Scipy builds with this change applied on master so I'm marking this as non-draft.

A very similar change to this was done in https://github.com/NixOS/nixpkgs/pull/323171 - a Python package that explicitly states that it supports two variants of one of its dependencies, shouldn't propagate only 1 of them.
