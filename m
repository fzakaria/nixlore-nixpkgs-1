From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:19:54 +0000
Message-ID: <417512.rc2152260402@nixpkgs.nixlore.dev>
In-Reply-To: <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152260402
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -39,20 +39,53 @@ jobs:
> [...]
> +            // Rate-Limiting and Throttling, see for details:
> +            //   https://github.com/octokit/octokit.js/issues/1069#throttling
> +            //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
> +            const allLimits = new Bottleneck({
> +              // Avoid concurrent requests
> +              maxConcurrent: 1,
> +              // Hourly limit is at 5000, but other jobs need some, too!
> +              // https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api

Looking at [Primary rate limit for `GITHUB_TOKEN` in GitHub Actions](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api?apiVersion=2022-11-28#primary-rate-limit-for-github_token-in-github-actions), I'm not sure this is accurate, because in this case we're using a github-actions token instead of an app token or a user token.

> The rate limit for `GITHUB_TOKEN` is 1,000 requests per hour per repository.
