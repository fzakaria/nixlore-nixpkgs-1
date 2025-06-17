From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:12:53 +0000
Message-ID: <417512.rc2152108854@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152082760@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152082760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152108854
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -39,20 +39,43 @@ jobs:
> [...]
>  
> +            // Rate-Limiting and Throttling, see for details:
> +            //   https://github.com/octokit/octokit.js/issues/1069#throttling
> +            //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
> +            const allLimits = new Bottleneck({
> +              // Avoid concurrent requests
> +              maxConcurrent: 1,
> +              reservoir: 2500, // Half of the actual limit, because other jobs need some, too!

Can the comment change to "hourly" limit instead of "actual" limit, just to be clearer?

We could even add a link to the relevant API limit docs :rocket: 

> We should go lower, like 1500 imo

The last run was ~25 PRs. If we assume an average of 30, how many requests would that be?

If the numbers are reasonable, we could calibrate the reservoir such that a typical run would not be affected by our internal bottleneck, while still being maximally restrictive to avoid atypical runs impacting on our overall limits.
