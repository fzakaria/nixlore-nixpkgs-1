From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 09:59:14 +0000
Message-ID: <417463.c2979732591@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979732591
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after thinking about this a bit more, here's what's happened:
- After merging this PR, I ran a manual dispatch for **24 hours** to fix the PRs that were wrongly labeled since yesterday.
- Soon after we had rate limits hit. Edit: The first errors appeared 10 minutes after the hit rate limit.
- I disabled the scheduled job for now.
- Soon after, jobs started passing again.

I first thought about reverting the schedule change from hourly to once every 10 minutes.. but I think that might not be needed. I think the rate-limits were hit because of me running this with a limit of 24 hours back. My reasoning is: It was working hourly since yesterday without a problem and if anything, increasing the frequency to 10 minutes will only do the *same* number of API requests, but spread out evenly across the full hour. So increased frequency should actually serve as some kind of throttling, at least regarding peak API requests.

Thus, I will try to enable the workflow again and see what happens. It should be fine.

But we need to look into multiple things:
- Do we need to limit the "updated within" setting for manual dispatches?
- Do we need to implement some throttling at some point, also for scheduled workflows? If the scheduled workflow starts failing, it would grow the number of PRs to look at over time and eventually do a lot of work in a single passthrough as well.
- Can we run this labeling with a different token / an App designed for it to avoid this counting against the same rate-limit as all the other PRs? If the labeling job starts failing in an isolated way that's not nearly as bad as... when all other jobs start failing as well, because they can't fetch the merge commits anymore. Edit: While all jobs were failing, the codeowners / request job was still working fine. Thus I think the rate limits don't apply to other App's tokens.

Edit2:

GitHub API rate limiting docs: https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api?apiVersion=2022-11-28

From the response headers:

```
       'x-ratelimit-limit': '5000',
      'x-ratelimit-remaining': '0',
      'x-ratelimit-reset': '1750153125',
      'x-ratelimit-resource': 'core',
      'x-ratelimit-used': '5000',
```

Seems like we hit the primary rate limit of 5000 API req / hour.
