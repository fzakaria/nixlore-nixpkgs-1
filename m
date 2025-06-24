From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:29:04 +0000
Message-ID: <419481.rc2163859678@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163710084@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163710084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163859678
X-GitHub-Login: wolfgangwalther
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

Good catch. I moved it to the right commit and mentioned the 30 req/min, too. Didn't add the link.
