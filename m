From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Add pandapipbot
Date: Thu, 26 Jun 2025 11:50:42 +0000
Message-ID: <350640.c3008213196@nixpkgs.nixlore.dev>
In-Reply-To: <350640@nixpkgs.nixlore.dev>
References: <350640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350640#issuecomment-3008213196
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consensus in #332098 seems to be to not put bots in the maintainer list.

>     1. So that it can be added to the NixOS org and maintainers group, which has permission to change issue and PR labels. Normal accounts don't even have permission to modify labels on their own issues.

If you have ideas for new automated labels, I'm happy to hear them. Either as issues or even better as PRs towards the revamped labels.yml workflow. Let's not create many different bots for those, but instead centralize the labeling in one spot.

>     2. So that PRs it opens can have the 'by package maintainer' label (as I'll be running update scripts for my packages on a CRON job because r-ryantm takes too long to update for some of my packages).

I think this is actively wrong. Why is a bot that is run by you regularly any different than r-ryantm in terms of being "the maintainer"? This label is meant for stuff where the maintainer has looked at it. This one for creation. The `approved-by: package-maintainer` for the approval. So the right thing here would be to have the bot open the PR, you take a look at it with your maintainer account, approve it - and then have the `approved-by: package-maintainer` label on it.
