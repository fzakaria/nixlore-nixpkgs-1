From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 08:42:17 +0000
Message-ID: <419188.rc2161051191@nixpkgs.nixlore.dev>
In-Reply-To: <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.patch.24e7e47c91af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161051191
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

Could we do this in a while loop to potentially recover from being close to our self-imposed limit?
```js
// Psudocode
while (remaining < reservoir + 1000) {
    remaining -= 100
    if (remaining < 5) {
        throw new Error("....")
    }
}
log(`using reservoir ${reservoir} with remaining ${remaining}`)
```
