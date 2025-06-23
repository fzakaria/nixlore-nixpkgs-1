From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 15:57:16 +0000
Message-ID: <419188.rc2161963836@nixpkgs.nixlore.dev>
In-Reply-To: <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161963836
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -74,22 +89,32 @@ jobs:
> [...]
> +              // They normally use below 100, so 1000 is *plenty* of room to work with.
> +              const reservoir = (await github.rest.rateLimit.get()).data.resources.core.remaining - 1000
> +              core.info(`Updating reservoir to: ${reservoir}`)
> +              allLimits.updateSettings({ reservoir })
> +            }
> +            await updateReservoir()
> +            // Update remaining requests every minute to account for other jobs running in parallel.
> +            const reservoirUpdater = setInterval(updateReservoir, 60 * 1000)

Does `setInterval` handle an async callback correctly?

I can't find this mentioned on MDN and my JS is too rusty to be confident either way.
