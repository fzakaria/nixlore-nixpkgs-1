From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 03:46:06 +0000
Message-ID: <370456.rc1901446599@nixpkgs.nixlore.dev>
In-Reply-To: <370456.patch.077007a65827@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev> <370456.patch.077007a65827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#discussion_r1901446599
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/process-reviewers.sh b/ci/request-reviews/process-reviewers.sh
> @@ -0,0 +1,65 @@
> [...]
> +    unset 'users[${prAuthor,,}]'
> +fi
> +
> +gh api \
> +    -H "Accept: application/vnd.github+json" \
> +    -H "X-GitHub-Api-Version: 2022-11-28" \
> +    "/repos/$baseRepo/pulls/$prNumber/reviews" \
> +    --jq '.[].user.login' > "$tmp/already-reviewed-by"

*thank you* for this! Was always annoying when you'd beat OfBorg to it, just to get another review request anyway.

Although I guess that is far less likely to happen now, huh?
