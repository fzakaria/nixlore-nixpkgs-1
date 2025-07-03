From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Thu, 03 Jul 2025 14:10:47 +0000
Message-ID: <422069.rc2182900691@nixpkgs.nixlore.dev>
In-Reply-To: <422069.rc2182804457@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev> <422069.rc2182804457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#discussion_r2182900691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -185,13 +187,27 @@ jobs:
> [...]
>                // Newer PRs might not have run Eval to completion, yet.
>                // Older PRs might not have an eval.yml workflow, yet.
>                // In either case we continue without fetching an artifact on a best-effort basis.
>                log('Last eval run', run_id ?? '<n/a>')
> 
> +              if (conclusion === 'success') {
> +                Object.assign(prLabels, {
> +                  // We only set this label if the latest eval run was successful, because if it was not, it

This is actually what "set" implies for me, because of the octokit api calls. Right now we use `setLabels` which does both adding and removing (it replaced the whole set of labels). Thus "set" can be adding or removing for me. If the eval run was not successful (or still pending) we "don't set", aka we neither add, nor remove.
