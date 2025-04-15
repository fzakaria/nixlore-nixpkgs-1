From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Tue, 15 Apr 2025 20:09:35 +0000
Message-ID: <398611.c2807371436@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611#issuecomment-2807371436
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @infinisil for your explanations.

Some of your suggested code refactoring alternative (the json and individual versions) are unsatisfactory as they would break the flexibility we exploit e.g. [here](https://github.com/NixOS/nixpkgs/blob/4c81a4f947b1259eaebab024e266ac5f7e3e5898/pkgs/development/coq-modules/mathcomp-finmap/default.nix#L21-L94) and a few other places where we have a n×3 matrix instead of n×2 and where some "cases" are not necessarily ranges...

I'm against "action-at-a-distance", so I'll investigate the possibility of extending nixfmt and otherwise we could adopt the style @emilazy suggested (thanks btw!), which seems to satisfy all our criteria except for the fact it forces us to rewrite everything with this new style... (To be noted: this works because all our outputs actually are strings, and it would not scale for other kind of switch, but for this particular application, we do not care).
I am also interested to get the opinions of @Zimmi48 @proux01 and @vbgl (at least).

As a side note: the code is correct, the overlapping is intentional: the semantic of switch selects the first matching case, which makes the selected output unambiguous, however interpreting the matrix as a relation documents which versions of coq/rocq are supposed to work for a given version of the library.
