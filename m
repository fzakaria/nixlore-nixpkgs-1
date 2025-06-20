From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Fri, 20 Jun 2025 20:07:15 +0000
Message-ID: <418504.rc2159601992@nixpkgs.nixlore.dev>
In-Reply-To: <418504.patch.d00d3190d6ae@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev> <418504.patch.d00d3190d6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#discussion_r2159601992
X-GitHub-Login: MattSturgeon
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

Just for my own understanding: this is 500 per run (per hour). Right?

So if we ran this job 2 times in an hour, between them they could use up to 1000 requests?

I.e. I'm asking if each run's `Bottleneck` is instantiated with a fresh state, with a "full" reservoir or if it somehow knows about the "actual" ratelimit remainder and/or other instances of `Bottleneck` from other/prior runs.

TL;DR: magic or no magic 🧙‍♂️
