From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Mon, 14 Jul 2025 08:33:01 +0000
Message-ID: <424872.rc2204213603@nixpkgs.nixlore.dev>
In-Reply-To: <424872.rc2203524637@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.rc2203524637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2204213603
X-GitHub-Login: wolfgangwalther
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

Yeah, I'll leave that open for now, we can revisit once we add other request types. My guess is that we do graphql first, before we hit more search.
