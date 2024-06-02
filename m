From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: manual structure should be configured through single source of truth
Date: Sun, 02 Jun 2024 12:57:51 +0000
Message-ID: <316651.c2143843070@nixpkgs.nixlore.dev>
In-Reply-To: <316651@nixpkgs.nixlore.dev>
References: <316651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316651#issuecomment-2143843070
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hsjobeki thanks for the detailed write-up! I largely agree with the problem statement\* but not with the proposal. I actually read two proposals from the top post:
1. Use an existing pattern or implementation to denote the final document structure or transclusion

   This is generally reasonable to address the problem as stated, especially when it comes to learning curve for contributors. You don't mention concrete existing implementations, but I imagine something like YAML headers as a language, or making the source tree structure match the output tree structure.

   There's a balance to strike here though: with Nixpkgs we have a demanding information system, and I could expand at length why I think that no off-the-shelf, well-known static site generator is suitable for filling our existing needs without considerable customisation, to a degree that would question that tool's premises. I'm not convinced there's something even close to a drop-in replacement for our current custom tooling, and I'm not convinced a migration to a more conventional setup would take less then many months, including fixing regressions.

   We'd have to carefully consider where exactly to put the effort for maintaining our custom documentation rendering code, but I don't think the total amount custom code can be significantly reduced without substantially compromising on other considerations (@DanielSidhion's requirements table is fairly complete, and I can also expand at length why these requirements matter). At this point my question is more whether rewriting the custom code into a different shape provides any tangible value as opposed to contributors learning and dealing with the existing shape - and the answer may very well be "yes", but I don't know it yet.

2. Invent a custom configuration language that allows us to express our information system faithfully.

   This seems to contradict the first proposal, but as I elaborated above, something custom is what I think we need anyway. I also don't like that there's currently a custom syntax for doing things, but it will neither get better by using a more widely-known custom syntax for what's still our homegrown tooling, nor by inventing yet another custom syntax.

   Essentially what you're proposing seems like a Greenspun's tenth rule version of what we already have: the Nix language. And I'd be totally in favor of incrementally migrating any transformation of one file system tree into another to Nix, because that's the primary thing Nix is good at. We're already doing that pointwise on nix.dev, somewhat broadly in the Nix manual, and in one instance thanks to @alejandrosame's recent work even in the Nixpkgs manual. I think this can and should be systematised, until there's only Nix and a few output-format-specific tools left between the source and the various renderings.

\*: Exceptions:
1. Multipage rendering is configurable in nix-render-docs.
2. The framing that "we" established "a custom standard" is factually wrong. The current shape of nix-render-docs is an intentionally faithful port of DocBook to markdown, and any peculiar semantics are a symptom of that. If I understand correctly, the reason for @pennae taking that route was to be conservative with changes to the documentation source and rendering result, and thus minimise disruption or the cleanup effort that would result from a disruption. I fully agree with that decision, because it now gives us more time and freedom to think about future incremental improvements. In any case, the result is nothing like a standard, but merely a technical solution tailored to an existing code base, one that carries over serving particular requirements from a historical situation.
