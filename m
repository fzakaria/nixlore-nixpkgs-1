From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 08:15:37 +0000
Message-ID: <421125.c3359785883@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3359785883
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General feedback:
* Thank you for working on this!
* The ability for maintainers to specify pURL identifiers for packages seems good and noncontroversial
* The changes to e.g. `nix-generate-from-cpan.pl` to populate those seems good and noncontroversial
* For the use case of an SBOM/vulnerability/license scanner, it is uncontroversial you'd want to auto-derive pURLs: a software can be known under various pURLs, and the fact that it uses GitHub as a forge does not mean the `github` pURL type is the preferred one, but you want to include it in your search.
* I want to echo @arianvp's comment at https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3302648016 on what a great SBOM could look like, combining specific derivation-specific knowledge with more generic identifiers for wider matching.
* What makes this PR hard to judge, I think, is whether the auto-derivation should happen 'in Nix' or in the SBOM generator (or equivalent software). In a perfect world, the SBOM generator could efficiently scan nixpkgs and perform the auto-derivation: that'd minimize the impact on nixpkgs and maximize the flexibility for those scanners to evolve more advanced ways to auto-derive more pURLs. You mention this PR will make this auto-derivation an order of magnitude more efficient (from double-digits minutes to 'pretty much instant'). It might be good to summarize why that is the case (I see @alyssais is also just asking for it above ;) ). I *think* the key/answer here is this PR exposes an interface on the meta of the _fetchers_, which makes it possible for the meta on the _package_ to extract that information from the `src` which is currently not typically accessible at that stage - but likely you can confirm / articulate this better ;) .

I think see the value in this PR, but weighing the additional load this puts on nixpkgs to the improved ability to produce software inventories is hard. I haven't looked at the hydra numbers (nor am I confident I could meaningfully interpret them)...

More detailed points:
* Perhaps `meta.identifiers.purlParts` should be an array as well? Or could the maintainer put those in `purls`? I was a bit confused by the documentation calling this a 'readonly' attribute, what does that mean here?
* In the documentation for `meta.identifiers.purls` you mention putting vendored dependencies into this attribute. I'm not convinced we should not recommend that - I agree the lack of insight into vendored dependencies is a problem, but this seems like a premature stab at how to solve it.

More high-level comment/mini-rant: in a few places you mention 'giving back' to the community by flagging security issues to maintainers. I have no doubt that _you_ are careful to be helpful and separate the false positives from legitimate issues, but in other places "big corpo's flooding open source projects with false positive 'findings' and pressuring them to 'fix' them" is a big problem. Let's please normalize 'giving back' by not just flagging issues, but actually allocating the engineering time to contribute fixes ;) .
