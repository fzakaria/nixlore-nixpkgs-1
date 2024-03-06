From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Wed, 06 Mar 2024 07:51:40 +0000
Message-ID: <292310.rc1513979444@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510181607@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510181607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1513979444
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    `pred`
> +
> +    : Predicate that needs to succeed, otherwise `msg` is thrown
> +
> +    `msg`
> +
> +    : Message to throw in case `pred` fails

Note: This comment is not actionable, these are merely long-term considerations.

This stuff has been bugging me for years now. Right now it looks like you keep the comments attached to arguments - it seems that `nixdoc` will render those as well.

I think the exact syntax for documenting arguments, with types and prose, doesn't really matter, as long as it's distinct and not too hard to get right. But that means there is room to make something up that fits our needs.

A few thoughts on this:
- The `nixdoc` pattern does not allow documenting arguments of partially applied functions.
- There *must* be a single source of truth. Having both the signature and the argument listing duplicates information. If we had a structured format for argument listings, the signature can be inferred automatically.
- Ideally we'd have a distinct syntax, but inventing more languages is bad, because that means more code that needs to be maintained.

I briefly discussed this with @hsjobeki, but what if for example we wrapped all library functions in functors in the source, and unwrapped them programmatically at the top level? Then we could do all sorts of things, such as declaring the signature in the Nix language, rendering documentation from it, generating random values for testing based on that, dynamic optional type checking, ... There is additional evaluation overhead to consider, but otherwise  - what do you think? CC @infinisil
