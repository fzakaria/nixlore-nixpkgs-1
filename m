From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:40:30 +0000
Message-ID: <419878.rc2166750560@nixpkgs.nixlore.dev>
In-Reply-To: <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166750560
X-GitHub-Login: Pandapip1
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

> I'm not sure what you mean. The nixpkgs-ci app needs the issues privilege, otherwise... it can't operate on issues. Which is the point of this PR - marking issues as stale, too. We currently only do PRs via this action.

I saw the old comment that was removed and misinterpreteted it as also applying to this (but just being cleaned up for readability). How about:

```suggestion
  issues: write # Needed to close issues and add/remove labels from them
```
