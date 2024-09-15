From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sun, 15 Sep 2024 12:49:16 +0000
Message-ID: <341717.c2351579417@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2351579417
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @ElvishJerricco and @K900 here, but I want to respond to a couple specific points:

> Which was in #260570
> 
> After taking a quick look at the module it is immediately clear that the module was in no good shape. There where lots of open TODOs, it didn't have a proper commit in almost 10 years and you cannot just replace service a (like openssh) with service b (lsh).
> 
> I think it is unfair to compare noXlibs to gnu based on that.

I agree that the `gnu` module was in a worse state than `environment.noXlibs`, and that the set of preferences it expressed was even more niche. Still, I think the broad comparison I made is reasonable: that when you truly understand what it’s expressing it’s a fairly niche decision to still want to apply it to your system. There’s another, deeper similarity though: they have basically endless, open‐ended scope, and it’s impossible for them to comprehensively satisfy the preference they try to express. There’s always going to be more GNU software that could theoretically replace non‐GNU software; there is always going to be new software and modules that need graphical support stripping out; neither module can hope to ever be complete even for the subset of reasonable setups people might want to use them for in practice, and neither module could hope to avoid breaking things in confusing and hard‐to‐debug ways for end users in their attempt to satisfy those preferences. (The GNU module probably avoided much of this breakage by way of simply being incredibly ineffective at expressing its preference; `environment.noXlibs` isn’t so lucky.)

> So as a package maintainer I can also block required patches for musl or darwin, I am hearing about that the first time, or where is this going? Those options set by the noXlibs module are usually options which exist upstream and just get properly exposed in the nix package. No custom hacks.
> 
> Or do you want to say musl and darwin are also burden for maintainers?
> 
> I don't think that is what you are trying to say and I must probably misunderstand things.

Of course Darwin and musl support are burdens on package maintainers; frequently quite significant ones. The need to balance the burdens of platform support with the benefits they bring is exactly why we had [an RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) to formalize platform support in explicit tiers that delineate what is expected of maintainers for each platform. It explicitly lays out that for less‐supported platforms, fixes to packages for them can sometimes be validly rejected.

So, yes, as a project we’ve decided that Darwin should block the channels. That’s been a very controversial decision in the past, for understandable reasons, and has caused calls from maintainers to reduce the support due to the burden it places on them. Thankfully I think the maintenance situation is improving there and Randy’s upcoming SDK rework will further reduce the burden Darwin places on maintainers, but it’s clearly part of the calculus. We make this trade‐off, not because Darwin doesn’t pose a maintenance and support burden to the project, but because we have a huge number of users on macOS who benefit from the support, and the project also benefits from that support, as it brings in contributors and acts as a new user funnel for NixOS.

Similarly, musl support benefits users in large part because `pkgsStatic`, which has obvious utility, is based on it due to glibc’s incompatibility with full static linking. It’s more niche than Darwin, though; that’s why it’s a lower tier of platform support and has the attendant fewer expectations on maintainers and contributors. Correspondingly, much of the work to keep musl a viable platform is done by a couple of contributors. I haven’t seen musl pose much of an end‐user support burden, beyond periodically telling people “no, it’s not really viable to run a musl‐only NixOS system purely with in‐tree stuff right now”. (Maybe we should make musl and `pkgsStatic` a higher priority, in which case it would pose a larger burden and we’d probably need more active maintainers for it.)

So, yeah, those things are burdens. But they’re burdens we take on as a project because they bring large benefits, and that we’ve achieved some level of consensus for. Using @ElvishJerricco’s rubric, I think that if we didn’t have Darwin or musl support and they were proposed for Nixpkgs, there would be strong interest in them and they would have a good shot of making it in. There would naturally be concerns about the burden on the project, and that might influence the expected level of support. But the response I expect `environment.noXlibs` would receive, i.e. “this can and should just go in your own config if it matters that much to you, it’s too much of a footgun and impossible to maintain effectively in a way that doesn’t break things if it went in‐tree”, wouldn’t make any sense as a reaction for those. (We can also think about the hardened profile this way: as a general idea, I expect people would be open to it, but I suspect that it might not be added in the current state it is today given its known issues, and I am sure that user support and maintenance burden would come up in any thorough discussion of its benefits and drawbacks.)

I don’t think the fact that `noXlibs` is a maintenance and support burden is reason alone to remove it, but it’s necessary to take into account for any reasonable decision here. In this case, I don’t think I can summarize my personal bottom line on the matter better than I did already:

> Anyway, I don’t think the fact that people can break their systems with this option alone is reason to remove it. I think the fact that people can break their systems, that it expresses a set of preferences that most potential users find they don’t actually have when they run into what those preferences actually are, that the number of people who actually want what it expresses on reflection seems to be small (in the discussion we’ve so far been able to find maybe three enthusiastic users including you?), and that it imposes a burden on maintainers combined mean that it is causing more harm than good, as expressed at length by everyone who joined the discussion other than Sandro.
