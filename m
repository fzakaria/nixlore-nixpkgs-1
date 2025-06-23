From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 15:56:09 +0000
Message-ID: <419188.rc2161961772@nixpkgs.nixlore.dev>
In-Reply-To: <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161961772
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -74,22 +89,32 @@ jobs:
> [...]
>              })
>  
> +            async function updateReservoir() {
> +              // Always keep 1000 spare requests for other jobs to do their regular duty.
> +              // They normally use below 100, so 1000 is *plenty* of room to work with.
> +              const reservoir = (await github.rest.rateLimit.get()).data.resources.core.remaining - 1000
> +              core.info(`Updating reservoir to: ${reservoir}`)
> +              allLimits.updateSettings({ reservoir })

If we're keeping the reservoir in sync with our remaining limit, should we also keep the reset time in sync?

I assume Bottleneck has a way to set _when_ the reservoir resets?

Or is reset time irrelevant when we sync the reservoir this often?

EDIT: I see you've removed the "refresh" properties from the Bottleneck, so I think that answers my question 🤔
