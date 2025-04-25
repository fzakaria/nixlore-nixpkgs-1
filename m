From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 25 Apr 2025 22:37:47 +0000
Message-ID: <401821.c2831549132@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2831549132
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't that what this does?

Yes. I’m explaining that it’s a bad thing to have ambiguous descriptions masquerading as formal support tiers with defined criteria and guarantees. The middle ground between the current copy and RFC 0046 is worse than either: it doesn’t offer reasonably precise definitions that make it easy to tell what tier a platform is in or what guarantees a tier offers, but it also doesn’t convey that the current state of things is somewhat vague, and that there are nuances between the platforms that here get listed in the same tier.

> This feels like it's pretty much mostly the same thing. The thing with the toolchains is target strings do not define what the toolchain is. They can define architecture, vendor, OS, and ABI. But things like CPU model, compilers, and specific optimizations applied aren't a part of it.

I assume this was meant as a reply to something else as I don’t see how it relates to the talk about RFC 0046?

> Yeah, that's why I made this PR. It's supposed to be a clearer way of defining things based on the breakdown.

Please explain how this is a response to “But if we want to define formal support tiers then the ones in the RFC are better than the ones here, and if we want to fix those issues then it makes more sense to refine the tier definitions in the RFC rather than throwing them out and making new ones without clear definitions.”

> Well, how would we tier things to where `aarch64-linux` is almost as supported as `x86_64-linux` but not like Darwin stuff?

> That's why I brought the draft up and suggested people to edit it before I made this PR.

I gave pretty extensive feedback on Matrix, including pointing you to the existing documentation we already have at the top of the Nixpkgs manual outlining platform support and the accepted RFC about platform support tiers…

I summarized my feeling of the situation relative to the RFC 0046 tiers as tier 1: `x86_64-linux`; tier 1.5: `aarch64-linux`; tier 2: `aarch64-darwin`; tier 2.5: `x86_64-darwin`. If we ignore “piggy‐backing effects” where platforms benefit from close similarity to others, then it would be tier 1: `x86_64-linux`; tier 2: `aarch64-linux`, `aarch64-darwin`, `x86_64-darwin`. That matches the criteria in RFC 0046 and what’s listed in this PR, but it conveys less nuance than what’s currently in the manual. I did give some suggestion on how we could amend the RFC to provide more of this nuance, such as by adding criteria around use on NixOS infrastructure (which is a major driver of platform upkeep by virtue of the project needing to keep running it) and perhaps adding finer distinctions around channel blockers.

Although implementation of RFC 0046 didn’t fully happen, I don’t think replacing it wholesale with tiers that have had much less time, thought, precision, and community consensus put into them is a good idea. We could define the RFC 0046 tiers for existing platforms and document its expectations and requirements more thoroughly, or try to come up with modifications to its system that encode more nuance, but if we’re going to throw it away it shouldn’t be in favour of descriptions this vague.

> Yes but it's not granular enough to explain things. We could add a section describing the differences between triples, tuples, and double targets.

> I thought it was pretty clear. FreeBSD's triple looks like this: `arch-vendor-os` (evaluate `legacyPackages.x86_64-freebsd.targetPlatform.config`). While all the Linux systems use tuples: `arch-vendor-os-abi` (evaluate `legacyPackages.x86_64-linux.targetPlatform.config` & `legacyPackages.aarch64-linux.targetPlatform.config`). This is a difference where things aren't matching. We also have the thing with Darwin using `arm64` but that's a bit unrelated. The thing is, to be clearer with what is supported, we should be dictating every possible combination of things. This means including the architecture, OS, ABI, and vendor.

> It doesn't show the ABI and it isn't more up-to-date with the targets we actually support. RFC 0046 is from 2019 and doesn't represent the current state. The breakdown table is something the Zig documentation has as well which shows how clearly supported things are.

We don’t support things based on compiler triples either, though. Nixpkgs platform definitions encode more information than those do. The names in `lib/systems/examples.nix` may be ambiguous in a wider context, and some of them are pretty bad names, but they are what’s used in Nixpkgs and all our infrastructure, so they’re what makes sense to document. `x86_64-linux` and `x86_64-freebsd` have unambiguous meanings in a Nixpkgs context and imply a compiler triple and ABI.

> This is why we have the "Hydra Support" condition in this PR. If something has a system in Hydra then it means there's a certain level of maintainership towards that platform.

Yes, my point is that the systems that have Hydra support are vastly more important than the ones that don’t, and that documenting the relative support level of those four systems accurately is the most important thing, which the current documentation does a better job of than this PR.

> Yeah, that's why we have tiers because it dictates what is officially supported rather than the odd ones that a few people upkeep.

Can you explain what level of official support this PR is meant to commit the project to for various platforms and how we are going to uphold those commitments? RFC 0046 was a pretty detailed and considered attempt to do that and this seems like a step backwards from that. Any proposal that commits to an equivalent level of support for all of the listed tier 3 platforms here seems unworkable to me.

> That's fine but shouldn't the expectations for maintainers be defined in the contribution guidelines or somewhere other than an RFC?

RFCs are a decision‐making procedure that were the primary method we had to agree on what expectations for contributors are and what guarantees the project wants to offer. If we think it could use revision for changes in the state of things, then going through decision‐making procedures again seems like an appropriate route. Otherwise, fully implementing the RFC is an option, and more accessible documentation would certainly help that, but there’s a large social component to it too: we need to actually uphold the expectations and guarantees. (FWIW, the RFC came up [during the Steering Committee election questions](https://github.com/NixOS/SC-election-2024/issues/106).)

Right now a lot of the things merged into `staging` break the `stdenv` build on Darwin, so in terms of merge expectations we’re arguably falling behind on even meeting tier 2… (“Updates are expected not to break the build on these platforms, problems should be investigated” – but to be fair `staging` is weird in this regard and Darwin problems get more attention on regular PRs, I’m mostly venting.)

The RFC procedure isn’t that great in practice and if we had an uncontroversial replacement platform tier system that everyone agreed was an improvement it’d be redundant to go through it. But that seems unlikely to me; platform support has been a contentious topic in the past and I don’t think this PR tackles the difficult issues around who should be expected to do what and how we can uphold our guarantees.

> Yeah, some of this PR is based on how I interpreted RFC 0046.

But it directly contradicts RFC 0046…
