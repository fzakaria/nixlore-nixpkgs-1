From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:29:10 +0000
Message-ID: <419481.rc2163710084@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163710084
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -101,6 +93,8 @@ jobs:
>              github.hook.wrap('request', async (request, options) => {
>                // Requests to the /rate_limit endpoint do not count against the rate limit.
>                if (options.url == '/rate_limit') return request(options)
> +              // Search requests are in a different resource group. We only do 3 search requests each run.
> +              if (options.url.startsWith('/search/')) return request(options)

This bottleneck rule is added in 28458b3f8dfb58db9cebfa36f50601ae77c4a3eb, however its parent 64b96215ac0abf7b82f64ea4249194db47c059f6 was already making use of the search endpoint.

---

Also the comment should maybe mention that the limit is 30 requests per minute?

Linking to https://docs.github.com/en/rest/search/search#rate-limit is probably unnecessary though?
