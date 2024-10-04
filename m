From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:57:28 +0000
Message-ID: <336261.rc1788399917@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788393659@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788399917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -0,0 +1,76 @@
> [...]
> +baseRepo=$1
> +prNumber=$2
> +ownersFile=$3
> +
> +log "Fetching PR info"
> +prInfo=$(gh api \
> +  -H "Accept: application/vnd.github+json" \
> +  -H "X-GitHub-Api-Version: 2022-11-28" \

This is how the API calls are shown in the docs (e.g. [here](https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#get-a-pull-request)). I guess this might be intentional, because if a new version is introduced, keeping the version for each call allows you to use the new version without having to update all of them at once.

I don't think it's worth abstracting this either way though, since there's [less than three](https://en.wikipedia.org/wiki/Rule_of_three_(computer_programming)).
