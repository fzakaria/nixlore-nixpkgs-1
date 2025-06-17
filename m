From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:21:24 +0000
Message-ID: <417512.rc2152263901@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152260402@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152260402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152263901
X-GitHub-Login: wolfgangwalther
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

Yeah, I read that as well, but the reponse headers I got when it went bad (and also the preliminary testing in my fork on the `/rate_limit` endpoint) all tell me it's 5000.
