From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 13:27:49 +0000
Message-ID: <415259.c2970396635@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970396635
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using `on: schedule` would certainly simplify the implementation. In practice, we could limit the result to all PRs updated since the last scheduled run and maybe do a pass each hour?

Yes, I was thinking about "1 hour" as well. This workflow could also implement something like a "one hour self-merge cooldown" mentioned in https://github.com/NixOS/org/issues/122#issuecomment-2964087184, which also only works with a scheduled workflow. Plenty of things we can make use of a scheduled workflow for!

> This could also work. Maybe start of with a simple `on: schedule` workflow and consider adding back the `pull_request_review` triggers once it is working well?

Well, we already have the `pull_request_review` stuff running, so I'd just keep it that way for now. No need to back it out again, imho, at least not before we got feedback on whether "first-time contribution *and* new to github" would be an acceptable setting.

I'd still look into setting up a scheduled workflow at the same time.
