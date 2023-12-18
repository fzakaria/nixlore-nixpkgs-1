From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Mon, 18 Dec 2023 00:53:56 +0000
Message-ID: <271797.rc1429343173@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1429343173
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

@roberth 

> The text is trying to explain the concept in the domain, not trying to raise questions about implementation details that aren't quite relevant at this early stage of understanding, because I'm pretty sure they've been solved by memoization in pkgs attributes and other package sets in there.

Could you please explain further what you mean by the above, given that this is the result of my current attempt at understanding it:

*  **The text is trying to explain the concept in the domain...**: the text is trying to explain the concept of propagated dependencies

* **...not trying to raise questions about implementation details**: you're referring here to my question about whether it is okay to repeat inclusion of a package as a dependency at multiple levels, rather than rely on propagation? If so, then, a *point of confusion*: the answer to this question depends on implementation details (and therefore provides some hint about those details) but otherwise is a usage question: "can I rely on Nix to do the smart thing, if I skip using propagated dependencies?".  See next point for further details.

* *aren't quite relevant at this early stage of understanding*: How could it not be relevant? Perhaps because you and I are working on different definitions of who is trying to understand this material? I am essentially using myself as the defintion and assuming that I can be (roughly) generalized as "someone who is reading this section in order to directly convert understanding into `which attributes of the attrset needed by a derivation ought I to fill out?`". On the other hand (*point of confusion*) you're referring to someone who is only interested in understanding dependency propagation in total isolation? (Not sure when else it would not be relevant?)
