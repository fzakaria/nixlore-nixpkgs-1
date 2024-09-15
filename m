From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 18:01:34 +0000
Message-ID: <341302.c2351704194@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#issuecomment-2351704194
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's useful to reduce the amount of commits especially when using git bisect.

When talking about git bisect time you must keep in mind that bisect steps merely grow by log2(n) where n is the number of commits between two bisect points. If we had *twice* as many commits per time unit, that'd only cause *one* additional step in a bisect across the same time "distance". A bit of back of the napkin math tells me it'd increase the steps for a bisect between commits one year apart from 17 to 18 to give you an idea of the scale. Again, that's with an assumed *double* the number of commits/time that we currently have.

It's actually even less meaningful of a difference in the context of Nix because the case at hand is splitting the same amount of meaningful change into smaller units of change and it's only really the meaningful changes that incur any significant cost during a bisect because unsubstantial changes eval to the same result and are therefore cached.

And that's also ignoring useful tricks like first-parent bisect which makes git bisect scale with the number of PRs against master; decoupling it from the amount of commits per PR entirely.

As long as we're not talking about a *quadratic* increase in PR throughput, we don't need to worry about our ability to bisect any time soon.

IMO allowing humans to understand changes better is *so* much more important than keeping some number down that only affects automated tooling in a small way at worst.

> The effort to improve the current PR is minimal, and even if it would be accepted as it is, I don't see why it couldn't be made here, directly.

Noting nits is fine IMHO (opinions differ on this) but they should not block a meaningful change for no good reason. I agree that it'd be nice to modernise the derivation a bit but that's simply not the goal of this PR. If @cleverca22 is fine with the derivation as it was, I see no reason to *disallow* it.

> More commits and PRs requires more energy, more time, more work and more resources in general, and I do believe that we should reduce these as much as possible in making sure that what we commit is optimal.

What requires significant human resources are meaningful or significant changes. Tiny refactors such as the ones you suggested don't require much reviewer attention. If I saw a stand-alone PR only consisting of such changes and the CI was green, I'd hit the merge button and close the tab within seconds.

Such changes are simply not the kind that's driving our review shortage in any significant way.

> Anyway, don't expect me to leave the project (context: #341075) if this gets merged as is, just expect less involvement from my side, ... And more work for other contributors.

I'm not sure what you're tying to tell me here. Are you implying that the ability to nitpick PRs to death is somehow critical for your involvement in Nixpkgs?

FWIW I don't desire anyone leaving the project (even people I have trouble with on a personal level sometimes) but that also applies to contributors who do not have merge privileges.  
If the typical contributing experience to Nixpkgs is that a gatekeeper blocks your simple PR because they want to see minor adjustments to the code to better fit their personal preferences in packages they don't even maintain that are unrelated to the core purpose of the PR, that's bad. Extremely bad IMHO.  
This is not directed at you in particular btw, I've been absolutely guilty of this too. It's super easy to fall into this behaviour without realising it. I see the only way to change this unfortunate status quo is to call out this behaviour whenever I notice it happening.
