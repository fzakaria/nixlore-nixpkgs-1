From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 12:44:28 +0000
Message-ID: <421125.c3389895319@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3389895319
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * What makes this PR hard to judge, I think, is whether the auto-derivation should happen 'in Nix' or in the SBOM generator (or equivalent software).

How do you determine that the following is pip-tools? It is guessing and trying to reverse engineer the URL. This is one of the major reasons that if-then-else coding outside is the wrong approach, the pURL generation should belong where all of the informations are available and where maintainers can add additional meta informations once they see the need. In addition no one in the outside world understands "mirror://" and the format might even change

https://github.com/user-attachments/assets/0df264c1-4ee8-4e97-8c17-c5a780fd5ef6

---

> In a perfect world, the SBOM generator could efficiently scan nixpkgs and perform the auto-derivation: that'd minimize the impact on nixpkgs and maximize the flexibility for those scanners to evolve more advanced ways to auto-derive more pURLs. You mention this PR will make this auto-derivation an order of magnitude more efficient (from double-digits minutes to 'pretty much instant'). It might be good to summarize why that is the case (I see @alyssais is also just asking for it above ;) ).

e.g. `nix derivation show -r` strips off such information. In addition SBOM tools like nixtract are enforced to do recursive attrset analysis of magnitude nested buildInputs. It does not matter much about a single level of a derivation, usually you need to know each leaf of the full dependency tree, because you execute code of the lowest leaf which might be vulnerable. They need to reverse engineer the dependency tree and usually reverse engineering or if-then-else-special-coding is something no one would like to do. Example: please give me the drv.src of all python packages (around 9600) and their runtime dependencies

https://github.com/user-attachments/assets/fa8a9fb9-3128-40b4-bc0c-bc212423d8cf

---

> I _think_ the key/answer here is this PR exposes an interface on the meta of the _fetchers_, which makes it possible for the meta on the _package_ to extract that information from the `src` which is currently not typically accessible at that stage - but likely you can confirm / articulate this better ;) .

it is one of the keys, yes

---

> I think see the value in this PR, but weighing the additional load this puts on nixpkgs to the improved ability to produce software inventories is hard. I haven't looked at the hydra numbers (nor am I confident I could meaningfully interpret them)...
Looks like that i'm not the only one barely understanding the numbers and just using the numbers without context might be misleading.

We are talking about 0,58% (10MB) of additional evaluation memory and 0,2% of additional CPU

Is this the extra load you are talking about?
https://github.com/NixOS/nixpkgs/actions/runs/17894032664?pr=421125

---

> * Perhaps `meta.identifiers.purlParts` should be an array as well? Or could the maintainer put those in `purls`? I was a bit confused by the documentation calling this a 'readonly' attribute, what does that mean here?

you are right, i enhanced the wording. The interface is as simple as possible, in order to address the performance concerns and pURL's schema is simple. Once people would like to extend their drv.meta...purls, they can use a string on their own.

---

> More high-level comment/mini-rant: in a few places you mention 'giving back' to the community by flagging security issues to maintainers. I have no doubt that _you_ are careful to be helpful and separate the false positives from legitimate issues, but in other places "big corpo's flooding open source projects with false positive 'findings' and pressuring them to 'fix' them" is a big problem. Let's please normalize 'giving back' by not just flagging issues, but actually allocating the engineering time to contribute fixes ;) .

Not just flagging, we try to fix them as well. I know about the nightmare being flooded with bogus issues which are rated high for theoretical reasons only, e.g. just take a look at libxml2 where maintainers are going to change licenses to AGPL or similar

But to quote the ffmpeg people, "talk is cheap, send patches", please compile your own opinion: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Ah0nIg+is%3Aclosed+CVE
