From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Tue, 24 Jun 2025 20:00:30 +0000
Message-ID: <419654.rc2164792553@nixpkgs.nixlore.dev>
In-Reply-To: <419654.rc2164742440@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.rc2164742440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2164792553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -362,7 +362,11 @@ jobs:
>                    }
>                  )
>  
> -                const allOptions = {
> +                // The search endpoint only allows fetching the first 1000 records, but
> +                // pull request list endpoint does not support counting the total number
> +                // of results.
> +                // Thus, we use /search for counting and /pulls for reading the response.

Not sure exactly what you mean. Adjusting the other comment to something along the lines of this?

> When triggered via pull_request event this field is already available. This is also the case for `allPulls` reqested from the `/pulls` endpoint.
