From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 11:30:34 +0000
Message-ID: <264633.rc1379961640@nixpkgs.nixlore.dev>
In-Reply-To: <264633.patch.7fe2ded06a8b@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev> <264633.patch.7fe2ded06a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#discussion_r1379961640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/label-approved.yml b/.github/workflows/label-approved.yml
> @@ -0,0 +1,18 @@
> +name: Update Pull Request Approval Labels
> +on:
> +  pull_request_review:
> +  pull_request:
> +    types: [synchronize]
> +
> +permissions:
> +  issues: write

I'm surprised this is supposed to work with `issues` instead of `pull-requests`, but that may well be some scoping trick, where a PR is a special issue.

https://docs.github.com/en/actions/using-jobs/assigning-permissions-to-jobs#overview

> Work with pull requests. For example, pull-requests: write permits an action to add a label to a pull request. For more information, see "[Permissions required for GitHub Apps](https://docs.github.com/en/rest/overview/permissions-required-for-github-apps?apiVersion=2022-11-28#repository-permissions-for-pull-requests)."
