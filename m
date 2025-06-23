From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 16:14:19 +0000
Message-ID: <419188.rc2161994121@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161963836@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161963836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161994121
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

I'm not sure I know what I mean either.

I just remember that `setInterval` predates JavaScript's async/await and Promise support, so I wasn't sure if passing an async function to a function that expects a normal function would be problematic.

If this is a dumb question, just ignore and I'll educate myself later 😅
