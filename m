From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 09:18:34 +0000
Message-ID: <419188.rc2161126024@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161051191@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161051191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161126024
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -64,6 +79,21 @@ jobs:
> [...]
> +            const reservoir = context.eventName == 'workflow_dispatch' ? 10000 : 500
> +
> +            // As a safe-guard, we check the remaining requests. We'll always want to keep a very conservative number of
> +            // 1000 requests free for regular operation of other jobs. Running in the context of a pull request is
> +            // always allowed, we don't expect many requests anyway.
> +            const { remaining } = (await github.rest.rateLimit.get()).data.resources.core
> +            if (!context.payload.pull_request && remaining < reservoir + 1000)
> +              throw new Error(`Not enough API requests remaining to proceed: ${remaining}.`)

Or avoid the loop with something like:
```js
if (remaining < reservoir + 1000) {
     reservoir = remaining - 1000
}

if (reservoir < 5) {
    throw new Error("...")
}
```
