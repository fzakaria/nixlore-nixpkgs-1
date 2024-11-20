From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 19:54:43 +0000
Message-ID: <357395.c2489428571@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2489428571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd leave that for a future improvement once it becomes necessary.
> 
> FWIW, I don‘t think that will be possible: avoiding the pitfalls of `null` would involve rejecting it, which would be a breaking change, which is not really something we can do for infrastructure like this. So we do have to decide on whether want a sentinel value or not now. I am fine with either choice; I lean slightly towards out‐of‐band signalling as being safer albeit clunkier, but I will defer to your judgement.

Hm, I don't think `replaceVars` would need to be touched necessarily when introducing `replaceVarsWith`. So you could still introduce that, pass the ignore list out-of-band for that - but keep the null handling for the regular `replaceVars`. And you could also treat nulls differently for `replaceVarsWith`, then.

I see the theoretical risk for passing optional dependencies accidentally as null with unwanted results, but (1) the build will almost certainly fail and (2) using null for optional dependencies is an anti-pattern anyway. I'd much rather see us making progress on https://github.com/NixOS/rfcs/pull/169 or alternatives, than supporting that anti-pattern explicitly.
