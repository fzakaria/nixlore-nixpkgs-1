From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 16:23:19 +0000
Message-ID: <419188.rc2162009405@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161963836@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161963836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2162009405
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

I don't think it's dumb. When I tested it, initially I had two issues coming up:
- At first the reservoir is empty and I didn't have the "`/rate_limit` doesn't count against the rate limit" logic. At this stage.. no requests would actually be scheduled, because the reservoir stayed empty and was never updated. The job immediately quit without action.
- Next, I didn't clean up the timer via `clearInterval` - and at the end of the job, the job would just keep running and happily request the limit every minute, but do nothing else anymore. It would never stop.

So I do wonder whether we might hit some odd edge-case where we end up in an infinite loop here.

My thought-process is like this:
- We already have pending promises / requests.
- The reservoir depletes.
- The update request to `/rate_limit` fails.
- The `await Promise.allSettled` never finished.
- Thus the timer is never stopped.

If the update request keeps failing, then that would just wait until the 6 hour time limit. If the rejected promise inside the interval causes the script to terminate, this wouldn't happen.

Now, this doesn't really say which behavior I would favor, but I can't even tell, yet, what would happen ;).

It might actually be favorable to say we *want* this to keep requesting and awaiting and not exit early. Because chances that `/rate_limit` is down for 6 hours, while GitHub Actions is still functional enough that the *runner itself is still alive* are pretty slim, I guess. So once the api endpoint responds again, it would "heal" itself.
