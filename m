From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Wed, 04 Jun 2025 00:51:52 +0000
Message-ID: <381789.c2937908607@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2937908607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The turnaround time from PR submission and merge is 75 days. We could have let this one sit out more further, but I personally believe in a fast review approach and mild optimistic merging (a bit controversial) for better contributor experience.

This didn't happen any faster, because we don't have any active maintainers on the Postfix module, and the state of the module reflects that.

Not sure what you were linking to Hintjens for, but I'm not sure how reading a 6000-word essay is helpful, when what's actually happened is that an open discussion and concern on day 75 was essentially steamrolled with a merge and backport.

> If requirements for a commiter to merge a PR was "being an active user of the package/module", Nixpkgs would have slowed down considerably.

That might be a reasonable approach to package updates, but less so for modules. Designing modules well requires actual domain knowledge to be aware of what should be in scope and what shouldn't.

Especially in a complex case such as with Postfix we could expose hundreds of options that make sense in a common mailserver configuration, but we won't, because that would make it unmaintainable.

The unfortunate bit is that now a high-level feature was merged and backported, which means we need to either maintain this going forward or break potential consumers and ask them to implement this downstream.

What should have happened instead is that the PR should have provided the generic interface and escape hatches to allow implementing such a feature, but not force the feature itself into the interface we provide.

I think [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count) (Part 2) is the best written guidance we have on module design, and if you want to review modules I suggest studying that.

I hereby ask for a revert, and might do so myself if someone seconds that request.
