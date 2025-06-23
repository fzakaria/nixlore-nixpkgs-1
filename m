From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 16:16:07 +0000
Message-ID: <419188.rc2161997258@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161970501@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161970501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161997258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -74,22 +89,32 @@ jobs:
> [...]
>                else
>                  return allLimits.schedule(request.bind(null, options))
>              })
>  
> +            async function updateReservoir() {
> +              // Always keep 1000 spare requests for other jobs to do their regular duty.
> +              // They normally use below 100, so 1000 is *plenty* of room to work with.
> +              const reservoir = (await github.rest.rateLimit.get()).data.resources.core.remaining - 1000

I looked through the code a bit. The special value for "no limit" is `null`, so that part should work. I also found a line that says `reservoir === 0 -> depleted`. This isn't exactly the code that we'd hit via update, but it can't hurt to add that `Math.max(..)`, I guess.
