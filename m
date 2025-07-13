From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Sun, 13 Jul 2025 21:11:21 +0000
Message-ID: <424872.rc2203524637@nixpkgs.nixlore.dev>
In-Reply-To: <424872.patch.2192c5b6e86a@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.patch.2192c5b6e86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2203524637
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
> @@ -0,0 +1,61 @@
> [...]
> +  // Pause between mutative requests
> +  const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)
> +  github.hook.wrap('request', async (request, options) => {
> +    // Requests to the /rate_limit endpoint do not count against the rate limit.
> +    if (options.url == '/rate_limit') return request(options)
> +    // Search requests are in a different resource group, which allows 30 requests / minute.
> +    // We do less than a handful each run, so not implementing throttling for now.
> +    if (options.url.startsWith('/search/')) return request(options)

If this is becoming a general use bottlenecking util, we'll probably end up breaking the "only an handful" assumption at some point.

Should we tweak the comment to be a TODO/FIXME style comment with that in mind?


```suggestion
    // Search requests are in a different resource group, which allows 30 requests / minute.
    // So far, none of our workflows do more than a handful each run, so not implementing throttling for now.
    // TODO: consider adding a separate reservoir for search endpoints.
    if (options.url.startsWith('/search/')) return request(options)
```

That said, this could become a slippery slope: if we had a separate reservoir for search, then maybe we'd want another reservoir for graphql, and other ones for anything else with a separate ratelimit...
