From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 25 May 2025 16:58:01 +0000
Message-ID: <410741.c2907944026@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-2907944026
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > * Copilot will never be able to actually run `nix-info` on the reporter's system or generate something that is even remotely correct.
> > 
> > 
> > Why not?
> 
> Because, unless you use some agent which is ran locally and allowed to run commands automatically (and assuming that they copy the output exactly in the first place without drawing "conclusions themselves"), it will just make up something.

Yes, it will, as I said it takes some vigilance to notice that e.g. unsupported versions are mentioned and we tell the user and then close such issues. The thing isn't that it's "not remotely correct", it's that it's 90% sensible and therefore appears fine if you're not paying attention. Moreover there are users running absurdly outdated systems that expect them to still work. So `nix-info` is not an effective filter for whether it's a bot issue vs someone ignorant of our release cadence, and if we treat it as such, it ends up being really rude to honest users who just don't know any better.

Hence, IMO we treat them as regular issues (assuming good faith) unless there's something obviously nonsensical about the issue, at which point we close it. If the same user files a massive number of issues or continues to otherwise spam, tag moderation.

> A very quick and easy thing to do is at least prohibit or strongly discourage filing these kinds of issues

We already do.

> Examples of unacceptable behavior by participants include:
> ...
> * Wasting other people’s time with low quality contributions, including but not limited to LLM and bot spam

See https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md#our-standards. If people post AI slop, moderation has the latitude to act accordingly.

For an extremely popular project, we get a visible but still relatively small amount of AI slop from my casual observation, which is why I consider this overall a non-issue until demonstrated otherwise. Curl had a different problem because they provided a bounty, obviously that provides some perverse incentives to spam as much as possible, but the NixOS Foundation doesn't offer such a bounty to my knowledge.
