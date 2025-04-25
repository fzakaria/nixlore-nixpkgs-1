From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 25 Apr 2025 20:26:03 +0000
Message-ID: <401821.c2831368111@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2831368111
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> “Tier 2 contains targets which aren't guranteed to be stable like in tier 1. However, these platforms have somewhat of an effort to be supported.” and “Tier 3 platforms are targets which aren't largely support but a good set of packages can build.” are no more precise than “Well supported, with most packages building successfully in CI.” or “Receives better support than `x86_64-darwin`.”, but gives it a formal numbering and listing that implies there is a strong structure distinguishing the tiers and some degree of guarantee from the project about what users can expect from them.

Isn't that what this does?

> Compare this to RFC 0046, which outlines a list of questions to assess for each tier, gives precise requirements and expectations like “Updates are expected not to break the build on these platforms, problems should be investigated. If no solution is easily found, the problems should be reported to the platform maintainers with a reasonable amount of time provided for fixing the issue.”, “Some ordinary packages are channel blockers on Hydra.”, and “Native bootstrap tools available, cross-build toolchains in the binary cache.”.

This feels like it's pretty much mostly the same thing. The thing with the toolchains is target strings do not define what the toolchain is. They can define architecture, vendor, OS, and ABI. But things like CPU model, compilers, and specific optimizations applied aren't a part of it.

> The tier system in that RFC isn’t perfect – if you sorted our current platform support into those tiers, there would be platforms that feel meaningfully distinct in support that share a tier, and I think some similar platforms might land in different tiers due to technicalities of the definitions. But if we want to define formal support tiers then the ones in the RFC are better than the ones here, and if we want to fix those issues then it makes more sense to refine the tier definitions in the RFC rather than throwing them out and making new ones without clear definitions.

Yeah, that's why I made this PR. It's supposed to be a clearer way of defining things based on the breakdown.

> The vast majority of stuff works perfectly on `aarch64-linux`, whereas Darwin – though much stronger than it used to be – still has patchy support for many things. Of course, that’s because `aarch64-linux` is very similar to `x86_64-linux`. On the other hand, Darwin has probably many more users than `aarch64-linux`, and if we somehow had to make a choice between shipping a release that doesn’t support `aarch64-linux` and a release that doesn’t support Darwin I can imagine it going either way. So you can make a justification for putting them together, but I do feel that `aarch64-linux` has better support despite Darwin being arguably more important in practice. It’s a question of what we want to convey.

Well, how would we tier things to where `aarch64-linux` is almost as supported as `x86_64-linux` but not like Darwin stuff?

> I think step one of defining platform support more precisely is to make sure there’s an accurate assessment of the support of various platforms…

That's why I brought the draft up and suggested people to edit it before I made this PR.

> Rather, the doubles are short for a specific configuration given an architecture and kernel/OS. They’re what we use in Hydra jobs and are used in the flake schema, so any move away from them would require much bigger changes across the ecosystem. We shouldn’t confuse things by diverging from it in documentation here unless necessary, since we are already bound by its constraints.

Yes but it's not granular enough to explain things. We could add a section describing the differences between triples, tuples, and double targets.

> I don’t understand what you mean about FreeBSD triples being a problem.

I thought it was pretty clear. FreeBSD's triple looks like this: `arch-vendor-os` (evaluate `legacyPackages.x86_64-freebsd.targetPlatform.config`). While all the Linux systems use tuples: `arch-vendor-os-abi` (evaluate `legacyPackages.x86_64-linux.targetPlatform.config` & `legacyPackages.aarch64-linux.targetPlatform.config`). This is a difference where things aren't matching. We also have the thing with Darwin using `arm64` but that's a bit unrelated. The thing is, to be clearer with what is supported, we should be dictating every possible combination of things. This means including the architecture, OS, ABI, and vendor.

> What about the current platform support section do you think fails to accurately represent the current state of Nixpkgs?

It doesn't show the ABI and it isn't more up-to-date with the targets we actually support. RFC 0046 is from 2019 and doesn't represent the current state. The breakdown table is something the Zig documentation has as well which shows how clearly supported things are.

>  It lists the four primary systems built on Hydra and accurately but informally describes their general level of support in practice;

This is why we have the "Hydra Support" condition in this PR. If something has a system in Hydra then it means there's a certain level of maintainership towards that platform.

> Some other stuff works to some extent due to the (valuable!) contributions of others, but with no CI and very few users, there is no guarantee that it will keep working and no reasonable expectation that contributions for the supported platforms won’t interfere with their support.

Yeah, that's why we have tiers because it dictates what is officially supported rather than the odd ones that a few people upkeep.

> To accurately convey more nuanced levels of platform support, we need to define expectations for maintainers of those platforms and for maintainers of packages when they run into issues with those platforms. That’s what RFC 0046 does;

That's fine but shouldn't the expectations for maintainers be defined in the contribution guidelines or somewhere other than an RFC?

> the main problem with it was failure to keep an up‐to‐date list of which platform is which tier, with a side order of reality ending up somewhat fuzzier than expected (e.g. `aarch64-darwin` went from an irrelevant curio to clearly on the path to greater importance than `x86_64-darwin` overnight).

Yeah, some of this PR is based on how I interpreted RFC 0046.
