From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sat, 30 Mar 2024 13:41:21 +0000
Message-ID: <299136.c2028074271@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2028074271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To the core issue: Is 1.4 still maintained?

In this specific case: No, 1.4 is not maintained, pg_safeupdate only maintains a single version at a time.

> Most importantly, does it receive security fixes if any?

I don't think so - but it's not that 1.5 would have any security fixes either.

Literally the only thing that happened in the last years is... the removal of support for PostgreSQL before v14.

> I'm asking because if upstream doesn't adhere to the version lifecycle from postgresql we have bad cards already.

True. But I don't think "marking an extension as broken, just because it's easier" is a good way to deal with that bad hand.

> If both are well-maintained, then this is fine for me.

That's the case for `ext/age.nix`. This is maintained for each major version separately. In this case, the problem doesn't come up, because for such an extension nobody would ever "accidentally" mark it as broken for older versions.

> My problem however with a general policy is (short of the upstream maintenance topic): what if the rest of the package has changed significantly as well (e.g. the build system is completely rewritten). Then I'd have to maintain two packages effectively. We should take that into account, not sure what to do about it though.

If that case comes up, then we'd have to deal with it, yes. But I guess that would be a very special case - and yes, maybe that means putting the extension in a subfolder and then having versioned nix files or so.

Unrelated to postgresql - what is the general policy on unmaintained packages in nixpkgs? My understanding is that they can be removed at some point, but don't really need to be. Of course if a package has a critical security issue and is not maintained, then it makes sense to remove it. But that would be the exception and not the rule, I guess.

We should apply that same approach here: The general guideline would be to keep those older versions around, to keep all major postgresql versions working. But if an older version should really miss some critical security fixes, then this can still be dropped.
