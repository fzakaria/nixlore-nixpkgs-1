From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Sat, 28 Jun 2025 12:04:50 +0000
Message-ID: <378214.c3015211040@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3015211040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also assume you don't go looking for merged r-ryantm PRs that often, so the two cases you're talking about are subject to selection bias.

I'm well aware that the merge bot is used quite often already. But yes, it's selection bias - neither of us really has good data to say how many % of eligible maintainers make use of it or approve-instead-of-merge.

One of the examples from yesterday was here: https://github.com/NixOS/nixpkgs/pull/419655#issuecomment-3015189580 - just got feedback that they didn't know about it. It's rather likely that they wouldn't see an extension to the OP, even if it was better written. The OP in those cases is just too long, I guess. They would very likely notice a comment after their approval, though.

But yes, you're right - this might even be less worth the effort to implement given the numbers ;)

> Locating where the notice exists in the nixpkgs-update code proves easy, but I to struggle figure out how to make it conditional. I'm not comfortable enough with haskell to figure out how to list the filenames modified. Anyway instead of recreating the logic in nixpkgs-update we could preferably instead just invoke the merge-bot and have it test the patch.

Yeah, I think anything in nixpkgs-update / r-ryantm is the wrong place, because it will only affect those PRs - and leave out all committer-PRs. Which is exactly the reason you started this. Your first proposal was to add it to the merge bot itself - but that would require big architectural changes to it, because it would suddenly need to start scanning PRs *before* it is invoked via comment.

We already scan all PRs roughly once a day for labeling now. So the infrastructure in GitHub Actions is there, in theory. It's still not easy to reliably add those pieces to the OP. And yes - then we'd still need to duplicate the logic between the merge bot and GHA.
