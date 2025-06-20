From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Fri, 20 Jun 2025 20:54:20 +0000
Message-ID: <418504.rc2159654232@nixpkgs.nixlore.dev>
In-Reply-To: <418504.rc2159601992@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev> <418504.rc2159601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#discussion_r2159654232
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -72,8 +72,8 @@ jobs:
>                maxConcurrent: 1,
>                // Hourly limit is at 5000, but other jobs need some, too!
>                // https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api
> -              reservoir: 1000,
> -              reservoirRefreshAmount: 1000,
> +              reservoir: 500,
> +              reservoirRefreshAmount: 500,

Uh, right. My calculation didn't make sense at all. I summed up the 6 scheduled runs for the total per hour. But a single run would almost never use 200 or so. So for the scheduled runs, we're probably OK to limit it to 250 or even less. But that might slow down manual runs too much. So the question would be more like which number we can afford...

I wonder whether we could use the data we fetch from `/rate_limit` before the job in a sensible way to set the reservoir. Although this would only give a meaningful number for the first iteration, once it waits for the refill, those numbers might not make sense anymore.

No magic, yet.
