From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:49:16 +0000
Message-ID: <419878.rc2166770477@nixpkgs.nixlore.dev>
In-Reply-To: <419878.rc2166750560@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.rc2166750560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166770477
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -30,7 +30,7 @@ concurrency:
>  # Labels will most likely not exist in forks, yet. For this case,
>  # we add the issues permission only here.
>  permissions:
> -  issues: write # needed to create *new* labels
> +  issues: write

I think @Pandapip1 was reading the comment as "this is what the permission allows",[^1] however it was actually intended as "this is why we need the permission _here_".


Before, when we only touched PRs, needing an `issues` permission required some explanation. Now, it is self-explanatory; no comment required.


[^1]: Unless there's a particularly surprising behaviour, we generally don't describe what something from github's API does; if you want to know that you are better off reading GitHub's docs than our comments :grin:
