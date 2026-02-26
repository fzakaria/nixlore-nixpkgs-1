From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Thu, 26 Feb 2026 19:16:10 +0000
Message-ID: <410741.c3968674432@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3968674432
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ease of future reference, here is an intentionally incomplete curated list of LLM policies in major FOSS projects:

- [AFNix](https://docs.afnix.fr/policies/ai.html)
- [Blender](https://devtalk.blender.org/t/ai-contributions-policy/44202)
- [Curl](https://curl.se/dev/contribute.html#on-ai-use-in-curl)
- [Fedora](https://docs.fedoraproject.org/en-US/council/policy/ai-contribution-policy)
- [Firefox](https://firefox-source-docs.mozilla.org/contributing/ai-coding.html)
- [Foregejo](https://codeberg.org/forgejo/governance/src/branch/main/AIAgreement.md)
- [GNOME Extensions](https://gjs.guide/extensions/review-guidelines/review-guidelines.html#extensions-must-not-be-ai-generated)
- [Gentoo](https://wiki.gentoo.org/wiki/Project:Council/AI_policy)
- [Ghostty](https://github.com/ghostty-org/ghostty/blob/main/AI_POLICY.md)
- [LLVM](https://github.com/llvm/llvm-project/blob/main/llvm/docs/AIToolPolicy.md)
- [Linux Foundation](https://www.linuxfoundation.org/legal/generative-ai)
- [Linux Kernel](https://kernel.org/doc/html/next/process/coding-assistants.html)
- [Mesa](https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/docs/submittingpatches.rst)
- [NetBSD](https://www.netbsd.org/developers/commit-guidelines.html)
- [QEMU](https://github.com/qemu/qemu/blob/master/docs/devel/code-provenance.rst#use-of-ai-generated-content)
- [Rust](https://github.com/rust-lang/compiler-team/issues/893)
- [Servo](https://book.servo.org/contributing/getting-started.html#ai-contributions)

I doubt more data points would significantly alter Nixpkgs's LLM policy at this point.

Noteworthy are [Curl's `slop.md`](https://gist.github.com/bagder/07f7581f6e3d78ef37dfbfc81fd1d1cd) and [Ghostty's experimental vouch/denouncement system](https://github.com/ghostty-org/ghostty/pull/10559) to disincentivize disrespectful LLM usage.

---

> > Considering the sheer number of NixOS reviewers
>
> I do think that reviewers are aleady under-numbered and nixpkgs pr backlog is growing by the day.

[I agree.](https://github.com/NixOS/GSoC/pull/32#pullrequestreview-3802296507) I used "the sheer number of NixOS reviewers" as an argument that deciding the LLM policy for all NixOS reviewers should not be taken lightly, as (understandably too subtly) implied with "arbitrarily":

> Considering the sheer number of NixOS reviewers, it seems unreasonable to somewhat arbitrarily decide the LLM policy for the entire NixOS ecosystem.

> Adding an intensive to users to use LLMs and add even more review work seems like may not be a good idea.

AFAICT, the LLM classification discriminates LLM contributions rather than encourage them:

> Considering the inherent LLM discrimination introduced by the `13.llm: n` labels, malicious or dishonest contributors might intentionally miscategorize their contributions towards `13.llm: 0` to potentially avoid being ignored by LLM skeptics.

Whether this discourages LLM contributions or incentivises undisclosed LLM contributions is TBD:

> Unless it becomes obvious that a non-negligible amount of contributions are intentionally miscategorized, I suggest faithfully assuming contributors to be honest, before designing a LLM ban procedure.

---

> If nixpkgs adds a checkbox in the issue/PR templates for using LLMs, we should also have a label auto-added when the box is checked to allow filtering issues and PRs. I don't want to waste time even looking at an LLM-generated PR personally.

As implied in https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3807405985, the binary (`13.llm: no` or `13.llm: yes`) or granular (like `13.llm: 0`, `13.llm: 1`, `13.llm: 2`, or `13.llm: 3`) classification of LLM contributions enables this workflow.

---

- > For an extremely popular project, we get a visible but still relatively small amount of AI slop from my casual observation, which is why I consider this overall a non-issue until demonstrated otherwise. Curl had a different problem because they provided a bounty, obviously that provides some perverse incentives to spam as much as possible, but the NixOS Foundation doesn't offer such a bounty to my knowledge.

- > I think I'd have to agree with you that this isn't as much as of an issue as I though. Moderating spam sucks, but that has always existed on the internet.

From the perspective of an infrequent NixOS reviewer, it might be good to share some insight on whether the LLM situation has worsened in the last year.

Unless LLM contributions are not considered a real problem, awareness of this thread could be raised by addressing this topic in the next election of the steering committee: https://github.com/NixOS/SC-election-2026. If LLM contributions are considered a real problem, further context could be gathered with [my previous LLM-involvement tier label proposal](https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3807405985):

> Unsure whether to include this survey in a yearly Nix Community Survey, restrict it to major NixOS contributors, or do both. Defining "major NixOS contributors" remains TBD.
>
> Aside from the opinion-based survey, the LLM-involvement tier labels allow quantifying real-world LLM impact
