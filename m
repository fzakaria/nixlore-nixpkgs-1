From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:45:20 +0000
Message-ID: <419481.rc2163897933@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163715669@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163715669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163897933
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -270,27 +261,22 @@ jobs:
> [...]
> +                status: 'success',
> +                exclude_pull_requests: true,
> +                per_page: 1
> +              })).data
> +
> +              // Go back as far as the last successful run of this workflow to make sure
> +              // we are not leaving anyone behind on GHA failures.
> +              // Defaults to go back 1 hour on the first run.

> Should this comment mention the edge-case where the results are shifted by a PR opening/closing, leading to potentially missing in-between PRs?

I added a comment about this further down, where the page number is calculated.
