From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 20:52:29 +0000
Message-ID: <421201.c3025472534@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3025472534
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: triage and finding issues in general, while I greatly appreciate that Nixpkgs is a place where any contributor is allowed to change whatever part of the stack they need to (given review and consensus), I want to strongly push back on the idea that maintainers of dependencies can reasonably be expected to be responsible for their downstream closures. This scales okay for a package with only a handful of users, but breaks down when there are thousands of downstream packages, especially if any of them happen to poke directly into internals in a way that the upstream maintainer may not even have been aware of.

Of course there is greater responsibility in maintaining a package that is widely used - it is proper that such maintainers are diligent about potential breaking changes and perform some kind of assessment of their likely scope. But there is a reason there are only maybe a dozen regular contributors at most to the `staging` cycle: it is somewhat of a burnout machine where you suddenly find yourself choosing between doing far too much work on a package that is receiving essentially no maintenance from the people listed for it, often ones that you strongly suspect nobody is even using, or risking complaints from users or downstream maintainers. People get *scared* yo make important improvements be use they know they will end up being held responsible for everything it breaks. And the reaction from downstream package maintainers when it's a version bump is often "okay, add the old version back please" - externalizing the maintenance cost on you indefinitely.

This is partly a tooling problem: we need to land `staging-next` cycles regularly because of security updates, we can't ship sufficiently broken ones to the channel, and we have no good way of proactively notifying downstream maintainers when a change breaks their package. But even if we did, many maintainers aren't going to respond quickly enough for it to be possible to avoid one of the same handful of people investigating it themselves yet again, or shipping the regression to the channel and making things worse for users.

I don't have a complete, readymade solution, be t I think every solution will have to involve acknowledging that upstream maintainers have only *limited* responsibilities to downstream packages, that it is reasonable to expect downstream maintainers to take responsibility for resolving those issues in a way they does not add undue burden to the upstream maintainer, and that we can't force every maintainer to maintain a version of their package both before and after a change without very good reason.

Of course, there can be no hard rules here, and in a project as interconnected as ours there is always negotiation both ups and down the stack. But the current situation where maintainers of leaf packages can do pretty much whatever and upstream maintainers just have to deal with it is not good. It's hard enough to maintain those core parts of the stack without it also implying responsibility for the rest of it too. I think less `overrideAttrs` would be a step in the right direction here, and addressing the problem by more thoroughly making them responsible when it breaks would go the other way.
