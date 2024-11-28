From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 04:18:26 +0000
Message-ID: <359704.rc1861487050@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1861480073@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1861480073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861487050
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +150,71 @@ jobs:
> [...]
> 
> -      # TODO: Run this workflow also on `push` (on at least the main development branches)
> -      # Then add an extra step here that waits for the base branch (not the merge base, because that could be very different)
> -      # to have completed the eval, then use
> -      # gh api --method GET /repos/NixOS/nixpkgs/actions/workflows/eval.yml/runs -f head_sha=<BASE>
> -      # and follow it to the artifact results, where you can then download the outpaths.json from the base branch
> -      # That can then be used to compare the number of changed paths, get evaluation stats and ping appropriate reviewers
> +          # TODO: Request reviews from maintainers for packages whose files are modified in the PR

This is not relevant here. We use a custom system for CODEOWNERS, and CODEOWNERS does not apply here anyways, as package maintenance is distinct from code ownership -- one is on the attr level, one is on the path level.
