From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 25 Apr 2025 19:58:34 +0000
Message-ID: <401821.c2831323121@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2831323121
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure either but would we ask the SC about this?

Sure, they have the authority to override RFCs… I doubt they’d want to do so on a regular basis, though, even if the RFC system needs work. Usually RFCs are supplanted by new RFCs.

> How is it vague?

> Wdym?

“Tier 2 contains targets which aren't guranteed to be stable like in tier 1. However, these platforms have somewhat of an effort to be supported.” and “Tier 3 platforms are targets which aren't largely support but a good set of packages can build.” are no more precise than “Well supported, with most packages building successfully in CI.” or “Receives better support than `x86_64-darwin`.”, but gives it a formal numbering and listing that implies there is a strong structure distinguishing the tiers and some degree of guarantee from the project about what users can expect from them.

Compare this to RFC 0046, which outlines a list of questions to assess for each tier, gives precise requirements and expectations like “Updates are expected not to break the build on these platforms, problems should be investigated. If no solution is easily found, the problems should be reported to the platform maintainers with a reasonable amount of time provided for fixing the issue.”, “Some ordinary packages are channel blockers on Hydra.”, and “Native bootstrap tools available, cross-build toolchains in the binary cache.”.

The tier system in that RFC isn’t perfect – if you sorted our current platform support into those tiers, there would be platforms that feel meaningfully distinct in support that share a tier, and I think some similar platforms might land in different tiers due to technicalities of the definitions. But if we want to define formal support tiers then the ones in the RFC are better than the ones here, and if we want to fix those issues then it makes more sense to refine the tier definitions in the RFC rather than throwing them out and making new ones without clear definitions.

> Distinguish how?

The vast majority of stuff works perfectly on `aarch64-linux`, whereas Darwin – though much stronger than it used to be – still has patchy support for many things. Of course, that’s because `aarch64-linux` is very similar to `x86_64-linux`. On the other hand, Darwin has probably many more users than `aarch64-linux`, and if we somehow had to make a choice between shipping a release that doesn’t support `aarch64-linux` and a release that doesn’t support Darwin I can imagine it going either way. So you can make a justification for putting them together, but I do feel that `aarch64-linux` has better support despite Darwin being arguably more important in practice. It’s a question of what we want to convey.

> Not sure how we could convey that on a tier system like this.

RFC 0046 gives an example of this in the non‐normative appendix for `i686-linux`, although admittedly it does have to introduce an exception for the purpose. `i686-linux` is kind of an exception in general. My point is that many platforms of wildly varying support are conflated in the list given here.

> Yes but it is at tier 3 support now, even if it is new.

It’s certainly not tier 3 with the definition of tier 3 that the community has agreed on. But even going by the one in this PR, “Tier 3 platforms are targets which aren't largely support but a good set of packages can build” – do a good set of packages build? How can we know that when it couldn’t even bootstrap days ago?

> I made this tier list based on the files I saw present. If there's a platform we have like s390x but hasn't been updated in years, we probably should just remove them.

> But that's fixed now, I updated it to reflect that. I'm not aware of the state of FreeBSD support.

I think step one of defining platform support more precisely is to make sure there’s an accurate assessment of the support of various platforms…

> The problem with doubles is they only convey the architecture and kernel. We support more than that with the ABI. FreeBSD triples will likely make us have another problem since their triples seem to have `arch-vendor-kernel` instead of `arch-kernel-abi`.

Rather, the doubles are short for a specific configuration given an architecture and kernel/OS. They’re what we use in Hydra jobs and are used in the flake schema, so any move away from them would require much bigger changes across the ecosystem. We shouldn’t confuse things by diverging from it in documentation here unless necessary, since we are already bound by its constraints.

I don’t understand what you mean about FreeBSD triples being a problem.

> That's fair but it doesn't reflect the current state of nixpkgs. I made this because I've seen [zig's tier system](https://ziglang.org/download/0.14.0/release-notes.html#Tier-System) and it communicates support very well. I'd like to be able to effectively communicate what is and is not supported in nixpkgs.

What about the current platform support section do you think fails to accurately represent the current state of Nixpkgs? It lists the four primary systems built on Hydra and accurately but informally describes their general level of support in practice; no other system has any kind of reliable support guarantee *from the project* except as downstream of the requirements of those systems (e.g., `x86_64-linux` depending on a subset of `i686-linux` stuff). Some other stuff works to some extent due to the (valuable!) contributions of others, but with no CI and very few users, there is no guarantee that it will keep working and no reasonable expectation that contributions for the supported platforms won’t interfere with their support.

To accurately convey more nuanced levels of platform support, we need to define expectations for maintainers of those platforms and for maintainers of packages when they run into issues with those platforms. That’s what RFC 0046 does; the main problem with it was failure to keep an up‐to‐date list of which platform is which tier, with a side order of reality ending up somewhat fuzzier than expected (e.g. `aarch64-darwin` went from an irrelevant curio to clearly on the path to greater importance than `x86_64-darwin` overnight). But I still think that the current manual section is an accurate description of current platform support, and that if we want to define things more precisely than RFC 0046 is a better starting point than this.
