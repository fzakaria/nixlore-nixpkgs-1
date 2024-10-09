From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid rerequesting reviews with the new codeowners mechanism
Date: Wed, 09 Oct 2024 20:52:19 +0000
Message-ID: <347592.rc1794210025@nixpkgs.nixlore.dev>
In-Reply-To: <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
References: <347592@nixpkgs.nixlore.dev> <347592.patch.1ff83b2c9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347592#discussion_r1794210025
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/get-reviewers.sh b/ci/request-reviews/get-reviewers.sh
> @@ -59,10 +61,34 @@ for file in "${touchedFiles[@]}"; do
> [...]
> +            # This is because once somebody from a team reviewed the PR,
> +            # the API doesn't expose that the team was already requested for a review,
> +            # so we wouldn't be able to avoid rerequesting reviews
> +            # without saving some some extra state somewhere
> +
> +            # We could also consider implementing a more advanced heuristic
> +            # in the future that e.g. only pings one team member,
> +            # but escalates to somebody else if that member doesn't respond in time.

The future is a long time. This is definitely a place where we can apply leverage, since this script runs often across the codebase, to make getting reviews and merges more common.
