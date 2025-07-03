From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Thu, 03 Jul 2025 13:31:55 +0000
Message-ID: <422069.rc2182804457@nixpkgs.nixlore.dev>
In-Reply-To: <422069.patch.7900a1618faf@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev> <422069.patch.7900a1618faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#discussion_r2182804457
X-GitHub-Login: MattSturgeon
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

Is it more accurate to say we only "override" or "change" this label when successful?

I suppose it is very unlikely the label was already present _before_ the first successful eval, so it's a bit of a moot point.
