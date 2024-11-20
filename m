From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 14:47:03 +0000
Message-ID: <357395.c2488780463@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2488780463
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I believe the logic i had in mind could be implemented by dropping the conditional on `subst-var-by` here, and something like: instead of matching on `@name@` explicitly in `lookahead`, simply include all replacement values in `left-overs`. That could handle @wolfgangwalther’s examples and it might actually be simpler, implementation‐wise. (I think the regex there doesn’t quite work out, but you get the concept.)

However I agree it’s sort of weird. I like `null`, in this context (not in general!). I definitely don’t like anything that uses equality on functions.

My one remaining counterproposal is just `replaceVarsWith { ignore = ["out"]; } { … }`, which avoids all in‐band signalling. I would be fine with both `null` and that.
