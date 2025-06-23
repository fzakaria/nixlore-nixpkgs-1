From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 16:33:17 +0000
Message-ID: <419188.rc2162026171@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161963836@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161963836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2162026171
X-GitHub-Login: wolfgangwalther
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

So the rejected promise will result in an `UnhandledPromiseRejection` error, **if** actions/github-script didn't install an event handler for that. This can be caught with `process.on('unhandledRejection', ...)`, which is indeed defined here:

https://github.com/actions/github-script/blob/f28e40c7f34bde8b3046d885e986cb6290c5673b/src/main.ts#L14-L15

This would either immediately exit the script, or at least set the exit code to 1 for sure, thus fail the job eventually.

If we just want to keep retrying the `/rate_limit` request indefinitely, we should wrap it in a `try` block. Good find :)
