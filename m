From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Fri, 14 Feb 2025 10:06:09 +0000
Message-ID: <296769.c2658828281@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2658828281
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A single fixpoint is still one too many in some cases.

For instance, a package like Nix now consists of multiple derivations for the various components. It holds the middle between a package and a package set. In order to facilitate things like overriding the shared `src`, we need to deal with multiple derivations, each of which is also exposed as a package.
Enabling this brings us somewhat closer to @nbp's [Simple Overriding Strategy](https://github.com/NixOS/rfcs/pull/3), which could be framed as "Single nixpkgs fixpoint", which I don't know if that's possible due to bootstrapping, but is at least like a point on the horizon so to speak.
What I believe this would entail concretely for this "single _package_ fixpoint" PR is that it may be worth looking into whether it could provide a bit of infrastructure to support not tying the fixpoint knot but managing just the function instead. However, it seems likely that this exploration would balloon the scope too much, and it would better be done in a follow-up with more focus on this package set aspect. Walk before you can run, that kind of thing.
