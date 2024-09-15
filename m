From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 19:43:22 +0000
Message-ID: <341302.c2351766974@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#issuecomment-2351766974
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When talking about git bisect time you must keep in mind that bisect steps merely grow by log2(n) where n is the number of commits between two bisect points. If we had _twice_ as many commits per time unit, that'd only cause _one_ additional step in a bisect across the same time "distance". A bit of back of the napkin math tells me it'd increase the steps for a bisect between commits one year apart from 17 to 18 to give you an idea of the scale. Again, that's with an assumed _double_ the number of commits/time that we currently have.
> 
> It's actually even less meaningful of a difference in the context of Nix because the case at hand is splitting the same amount of meaningful change into smaller units of change and it's only really the meaningful changes that incur any significant cost during a bisect because unsubstantial changes eval to the same result and are therefore cached.
> 
> And that's also ignoring useful tricks like first-parent bisect which makes git bisect scale with the number of PRs against master; decoupling it from the amount of commits per PR entirely.
> 
> As long as we're not talking about a _quadratic_ increase in PR throughput, we don't need to worry about our ability to bisect any time soon.
> 
> IMO allowing humans to understand changes better is _so_ much more important than keeping some number down that only affects automated tooling in a small way at worst.

Fine, there's no need to go that far to make your point, I know all of this. My concern about minimizing unnecessary commits is less about tooling like `git bisect` and more about keeping the repository as streamlined as possible for both humans and tools. While individual changes may seem trivial, the accumulation of these over time can still impact the overall clarity and maintainability of the repository.

Also, the point here is to have common good sense and where we set the minimum threshold to merge a PR.

I tend to make sure that every least single thing that can be improved needs to be done before merging, while you're advocating for doing it "later"(tm).
 
> Noting nits is fine IMHO (opinions differ on this) but they should not block a meaningful change for no good reason. I agree that it'd be nice to modernise the derivation a bit but that's simply not the goal of this PR. If @cleverca22 is fine with the derivation as it was, I see no reason to _disallow_ it.
> What requires significant human resources are meaningful or significant changes. Tiny refactors such as the ones you suggested don't require much reviewer attention. If I saw a stand-alone PR only consisting of such changes and the CI was green, I'd hit the merge button and close the tab within seconds.

Another point where I disagree is regarding the goal of this PR. Whether it’s introducing a new derivation or reverting an old one, it should be up-to-date and correct in every aspect from the start.

If we don’t address these issues now, they’ll likely need to be fixed "later"(tm) in a new PR, which adds unnecessary commits, consumes resources, and requires more time and attention from reviewers. With the number of PRs already awaiting review, don’t you think it’s better to avoid creating more when it can be handled now?
 
> I'm not sure what you're tying to tell me here. Are you implying that the ability to nitpick PRs to death is somehow critical for your involvement in Nixpkgs?

To be clear, I don’t see these as mere nitpicks. New contributors often look at PRs for guidance, and it’s important that they find good examples to follow.

> FWIW I don't desire anyone leaving the project (even people I have trouble with on a personal level sometimes) but that also applies to contributors who do not have merge privileges. 

I don’t have any personal issues with anyone, inclding you; my focus is solely on improving Nix and contributing to its success. While I respect your perspective, I simply disagree with your assessment and the way my points were dismissed just because you don't agree. And this is the reason why things like this, makes me want to put my free time in another project.

That said, our differing views won’t stop me from grabbing a drink with you if the opportunity ever arises.

> If the typical contributing experience to Nixpkgs is that a gatekeeper blocks your simple PR because they want to see minor adjustments to the code to better fit their personal preferences in packages they don't even maintain that are unrelated to the core purpose of the PR, that's bad. Extremely bad IMHO. 

I don’t see myself as a gatekeeper; my goal is to help contributors improve, which is, in my view, a key role of maintainers. If a contributor feels frustrated by receiving constructive feedback in an open-source project, I understand, but that’s part of the open-source process. We’ve all faced criticism at some point... it’s how we learn and grow as contributors. If someone isn’t open to feedback or improvement, they may struggle in this environment, as it’s an essential part of collaboration in open source.

> This is not directed at you in particular btw, I've been absolutely guilty of this too. It's super easy to fall into this behaviour without realising it. I see the only way to change this unfortunate status quo is to call out this behaviour whenever I notice it happening.

I'm not suggesting that nitpicking is central to my involvement in `nixpkgs`. Rather, my level of involvement correlates with the project's alignment with values like code quality and maintainability. If the general direction leans toward prioritizing speed over these, I might naturally step back a bit. This isn’t a statement about leaving or diminishing anyone else's contributions but rather about maintaining the standards I aim for in my work.

That was my last comment in here, I think I made my point and I don't want to spend more time on this, it's too much already. Feel free to catch me on Matrix if you want to discuss this further.
