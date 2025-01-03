From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 03:54:58 +0000
Message-ID: <370456.rc1901449000@nixpkgs.nixlore.dev>
In-Reply-To: <370456.rc1901446599@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev> <370456.rc1901446599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#discussion_r1901449000
X-GitHub-Login: infinisil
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

This code was originally introduced in https://github.com/NixOS/nixpkgs/pull/347592, where it was necessary because CI runs for every push (among other events), which would always rerequest reviews from people that already left reviews, so still very necessary :)
