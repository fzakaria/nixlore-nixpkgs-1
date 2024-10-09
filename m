From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid rerequesting reviews with the new codeowners mechanism
Date: Wed, 09 Oct 2024 20:57:09 +0000
Message-ID: <347592.rc1794214857@nixpkgs.nixlore.dev>
In-Reply-To: <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
References: <347592@nixpkgs.nixlore.dev> <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347592#discussion_r1794214857
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/get-reviewers.sh b/ci/request-reviews/get-reviewers.sh
> @@ -59,10 +61,34 @@ for file in "${touchedFiles[@]}"; do
> [...]
> +            team=${BASH_REMATCH[2]}
> +
> +            # Instead of requesting a review from the team itself,
> +            # we request reviews from the individual users.
> +            # This is because once somebody from a team reviewed the PR,
> +            # the API doesn't expose that the team was already requested for a review,
> +            # so we wouldn't be able to avoid rerequesting reviews
> +            # without saving some some extra state somewhere

I do think that saving some state (maybe in a label?) would make this substantially more flexible; the way it is now as a stateless idempotent task is quite clever though.
