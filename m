From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: fix merge conflict label
Date: Wed, 25 Jun 2025 11:02:24 +0000
Message-ID: <419836.rc2166440401@nixpkgs.nixlore.dev>
In-Reply-To: <419836.rc2166436019@nixpkgs.nixlore.dev>
References: <419836@nixpkgs.nixlore.dev> <419836.rc2166436019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419836#discussion_r2166440401
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -136,12 +136,9 @@ jobs:
> [...]
> -                // The search result is of a format that works for both issues and pull requests and thus
> -                // does not have all fields of a full pull_request response. Notably, it is missing `head.sha`,
> -                // which we need to fetch the workflow run below. This field is already available non-search sources.
> -                // This API request is also important for the merge-conflict label, because it triggers the
> +                // This API request is important for the merge-conflict label, because it triggers the
>                  // creation of a new test merge commit. This is needed to actually determine the state of a PR.
> -                const pull_request = item.head ? item : (await github.rest.pulls.get({
> +                const pull_request = (await github.rest.pulls.get({

> assuming we have the headroom in our ratelimit (which we do).

Yes, we do. I just checked, and we currently use ~ 6k/hour for labeling. So still another 6k available. Works out nicely with a lot of room for more.
